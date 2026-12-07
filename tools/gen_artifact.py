#!/usr/bin/env python3
"""Manage Option A pre-proved binary `.holthm` theory artifacts in `_build/hol_cache/`.

Zero binary artifacts and zero per-package `artifact.mbt` files are checked into git:
  - `--wire <pkg>...`: wire `@theory.fast_load` + `load_hooks()` into `<pkg>/init.mbt`
    (backed by the package's existing `@theory.Store`, with transparent fallback to
    proving on a cache miss).
  - `--build <pkg>...`: prove each package and save raw binary
    `_build/hol_cache/<Theory_name>.holthm` (skips already-cached unless `--force`).
  - `--embed`: materialize gitignored `core/theory/cache_embed.generated.mbt`
    from `_build/hol_cache/*.holthm` so `wasm` / `wasm-gc` builds pick up the cache.
  - `--clean-embed`: remove `core/theory/cache_embed.generated.mbt`.
"""
import argparse
import base64
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent.parent
CACHE_DIR = ROOT / "_build" / "hol_cache"
EMBED_FILE = ROOT / "core" / "theory" / "cache_embed.generated.mbt"

HOOK_RE = re.compile(
    r"@(?:preterm|printer|simp|realax|int|lists|ind_types)\."
    r"(?:overload_interface|make_overloadable|parse_as_\w+|new_type_abbrev|"
    r"extend_basic_\w+|override_interface|reduce_interface|prioritize_\w+|unparse_as_\w+)"
)


def cache_path(theory_name: str) -> Path:
    return CACHE_DIR / (theory_name.replace("/", "_") + ".holthm")


def parse_package(pkg_dir: Path):
    pkg_name = pkg_dir.name
    src_file = pkg_dir / f"{pkg_name}.mbt"
    init_file = pkg_dir / "init.mbt"
    txt = src_file.read_text()
    init_txt = init_file.read_text()

    m_th = re.search(r'@theory\.begin_theory\("([^"]+)"\)', init_txt)
    if not m_th:
        raise ValueError(f"Could not find theory name in {init_file}")
    theory_name = m_th.group(1)

    steps = re.findall(r"fn (step_\d+)\(\) -> Unit raise \{(.*?)\n\}", txt, re.S)
    non_thm_steps = []
    for sname, body in steps:
        has_thm_set = "thm_store.set(" in body or "thm_store.set_list(" in body
        has_other_set = bool(re.search(r"(?<!thm_store)\.set\(", body))
        has_hook = bool(HOOK_RE.search(body))
        if not has_thm_set or has_other_set or has_hook:
            non_thm_steps.append(sname)

    return theory_name, non_thm_steps


def patch_init_mbt(pkg_dir: Path, theory_name: str, non_thm_steps: list[str]):
    init_file = pkg_dir / "init.mbt"
    txt = init_file.read_text()

    # Strip any previous fast-load block / load_hooks helper for idempotency.
    txt = re.sub(
        r"  if @theory\.fast_load\.val \{.*?  thm_store\.mark_proof_start\(\)\n",
        "",
        txt,
        flags=re.S,
    )
    txt = re.sub(r"\n*///\|\nfn load_hooks\(\) -> Unit raise \{.*?\n\}\n*", "\n", txt, flags=re.S)

    fast_block = (
        "  if @theory.fast_load.val {\n"
        "    let hit = thm_store.try_fast_load(load_hooks) catch {\n"
        "      e =>\n"
        "        abort(\n"
        f'          "HOL Light: fast-loading {theory_name} failed: " + e.to_string(),\n'
        "        )\n"
        "    }\n"
        "    if hit {\n"
        "      return\n"
        "    }\n"
        "  }\n"
        "  thm_store.mark_proof_start()\n"
    )
    target = f'  @theory.begin_theory("{theory_name}")\n'
    assert target in txt, f"Target not found in {init_file}"
    txt = txt.replace(target, fast_block + target, 1)

    hook_lines = ["///|", "fn load_hooks() -> Unit raise {"]
    if non_thm_steps:
        for s in non_thm_steps:
            hook_lines.append(f"  {s}()")
    else:
        hook_lines.append("  ()")
    hook_lines.append("}")
    txt = txt.rstrip() + "\n\n" + "\n".join(hook_lines) + "\n"
    init_file.write_text(txt)


def run_export(pkg: str, pkg_dir: Path) -> tuple[bytes, float]:
    tmp_test = pkg_dir / "_artifact_export_wbtest.mbt"
    tmp_test.write_text(
        '///|\n'
        'test "export artifact" {\n'
        '  load()\n'
        '  let bytes = thm_store.export_artifact()\n'
        '  let b64 = @theory.encode_base64(bytes)\n'
        '  println("ARTIFACT_B64_BEGIN")\n'
        '  println(b64)\n'
        '  println("ARTIFACT_B64_END")\n'
        '}\n'
    )
    try:
        subprocess.run(
            ["moon", "test", "--target", "wasm-gc", "--build-only", "-j", "4", pkg],
            cwd=ROOT,
            check=True,
        )
        sys.path.insert(0, str(ROOT / "tools"))
        import test as t
        members = t.workspace_members()
        out_dir = Path(
            t.artifact_dir(str(ROOT / "_build" / "wasm-gc" / "debug" / "test"), pkg, members)
        )
        wasms = list(out_dir.glob("*.whitebox_test.wasm"))
        assert len(wasms) == 1, f"Expected 1 whitebox_test.wasm in {out_dir}, got {wasms}"
        t0 = time.monotonic()
        r = subprocess.run(
            [
                "sh",
                "-c",
                'ulimit -s 65532 2>/dev/null; exec moonrun --stack-size 60000 --test-args "_artifact_export_wbtest.mbt:0-1" "$1" --',
                "sh",
                str(wasms[0]),
            ],
            cwd=ROOT,
            capture_output=True,
            text=True,
            check=True,
        )
        dt = time.monotonic() - t0
        out = r.stdout + "\n" + r.stderr
        m_b64 = re.search(r"ARTIFACT_B64_BEGIN\n(.*?)\nARTIFACT_B64_END", out, re.S)
        assert m_b64, f"Missing markers in output:\n{out[:1000]}"
        raw = base64.b64decode(m_b64.group(1))
        assert raw[:4] == b"HLTH", f"Bad HLTH header for {pkg}"
        return raw, dt
    finally:
        if tmp_test.exists():
            tmp_test.unlink()


def read_theory_name_from_holthm(raw: bytes) -> str:
    """Parse theory name from HLTH v1 binary header."""
    assert raw[:5] == b"HLTH\x01", "Invalid HLTH v1 artifact"
    pos = 5

    def read_varint():
        nonlocal pos
        res, shift = 0, 0
        while True:
            b = raw[pos]
            pos += 1
            res |= (b & 0x7F) << shift
            if not (b & 0x80):
                return res
            shift += 7

    name_id = read_varint()
    str_count = read_varint()
    strings = []
    for _ in range(str_count):
        slen = read_varint()
        strings.append(raw[pos : pos + slen].decode("utf-8"))
        pos += slen
    return strings[name_id]


def cmd_embed():
    files = sorted(CACHE_DIR.glob("*.holthm")) if CACHE_DIR.exists() else []
    if not files:
        if EMBED_FILE.exists():
            EMBED_FILE.unlink()
        print("No .holthm files in _build/hol_cache; removed cache_embed.generated.mbt")
        return
    lines = [
        "// Auto-generated (gitignored) from _build/hol_cache/*.holthm by tools/gen_artifact.py --embed.",
        "",
        "///|",
        "fn init {",
    ]
    total_bytes = 0
    for f in files:
        raw = f.read_bytes()
        total_bytes += len(raw)
        th_name = read_theory_name_from_holthm(raw)
        b64 = base64.b64encode(raw).decode("ascii")
        lines.append(f'  register_artifact("{th_name}", fn() {{')
        lines.append("    decode_base64(")
        for i in range(0, len(b64), 76):
            lines.append(f"      #|{b64[i:i+76]}")
        lines.append("    )")
        lines.append("  })")
    lines.append("}")
    EMBED_FILE.write_text("\n".join(lines) + "\n")
    print(f"Embedded {len(files)} .holthm artifacts ({total_bytes:,} raw bytes) into {EMBED_FILE.relative_to(ROOT)}")


def main():
    ap = argparse.ArgumentParser(description="Build and cache .holthm theory artifacts in _build/hol_cache/")
    ap.add_argument("pkgs", nargs="*", help="Package paths (e.g. library/prime)")
    ap.add_argument("--wire", action="store_true", help="Wire @theory.fast_load + load_hooks into <pkg>/init.mbt")
    ap.add_argument("--build", action="store_true", help="Export raw binary .holthm files to _build/hol_cache/")
    ap.add_argument("--force", action="store_true", help="Rebuild .holthm even if already present in _build/hol_cache/")
    ap.add_argument("--embed", action="store_true", help="Generate gitignored core/theory/cache_embed.generated.mbt for wasm targets")
    ap.add_argument("--clean-embed", action="store_true", help="Delete core/theory/cache_embed.generated.mbt")
    args = ap.parse_args()

    if args.clean_embed:
        if EMBED_FILE.exists():
            EMBED_FILE.unlink()
            print(f"Removed {EMBED_FILE.relative_to(ROOT)}")
        return

    if not (args.wire or args.build or args.embed):
        args.wire = True
        args.build = True

    if args.wire or args.build:
        CACHE_DIR.mkdir(parents=True, exist_ok=True)
        for pkg in args.pkgs:
            pkg_dir = ROOT / pkg
            theory_name, non_thm_steps = parse_package(pkg_dir)
            if args.wire:
                patch_init_mbt(pkg_dir, theory_name, non_thm_steps)
                print(f"Wired {pkg} ({theory_name}): {len(non_thm_steps)} non-Thm steps")
            if args.build:
                out_file = cache_path(theory_name)
                if out_file.exists() and not args.force:
                    print(f"Cached {out_file.relative_to(ROOT)} ({out_file.stat().st_size:,} bytes) — skipped")
                    continue
                print(f"Building {out_file.relative_to(ROOT)} ...")
                raw, dt = run_export(pkg, pkg_dir)
                out_file.write_bytes(raw)
                print(f"  Wrote {out_file.relative_to(ROOT)} ({len(raw):,} bytes) in {dt:.2f}s")

    if args.embed:
        cmd_embed()


if __name__ == "__main__":
    main()
