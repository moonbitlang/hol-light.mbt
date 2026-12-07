#!/usr/bin/env python3
"""Manage Option A pre-proved binary `.holthm` theory artifacts in `_build/hol_cache/`.

Zero binary artifacts and zero per-package `artifact.mbt` files are checked into git:
  - `--wire <pkg>...` / `--wire-all`: wire `@theory.fast_load` + `load_hooks()`
    + `thm_store.mark_proof_end()` into `<pkg>/init.mbt`.
  - `--build <pkg>...`: prove each package and save `_build/hol_cache/<Theory>.holthm`.
  - `--build-chain <pkg>...`: load each tip package once with `export_on_load = true`,
    exporting every newly proved theory in its entire dependency chain in ONE run.
  - `--embed`: materialize gitignored per-package `cache_embed.generated.mbt` files
    (so each `wasm`/`wasm-gc` test links ONLY the cached dependencies it imports)
    plus `core/theory/cache_embed.generated.mbt` enabling `fast_load.val = true`.
  - `--clean-embed`: delete all `**/cache_embed.generated.mbt` files.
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
CORE_EMBED_FILE = ROOT / "core" / "theory" / "cache_embed.generated.mbt"

HOOK_RE = re.compile(
    r"@(?:preterm|printer|simp|realax|int|lists|ind_types)\."
    r"(?:overload_interface|make_overloadable|parse_as_\w+|new_type_abbrev|"
    r"extend_basic_\w+|override_interface|reduce_interface|prioritize_\w+|unparse_as_\w+)"
    r"|@misc_vars\.add_op_num"
)

DEF_RE = re.compile(
    r"\b(?:new_definition|new_basic_definition|new_type_definition|"
    r"new_basic_type_definition|define_type|new_inductive_definition|"
    r"new_specification|new_recursive_definition|define_finite_type|define_)\b"
)


def cache_path(theory_name: str) -> Path:
    return CACHE_DIR / (theory_name.replace("/", "_") + ".holthm")


def discover_wireable_packages() -> list[str]:
    out = []
    for init_p in sorted(ROOT.glob("**/init.mbt")):
        rel = init_p.relative_to(ROOT)
        if rel.parts[0] in ("_build", "core", "kernel", "tools"):
            continue
        itxt = init_p.read_text()
        if "pub fn load()" not in itxt or "@theory.begin_theory(" not in itxt:
            continue
        pkg_dir = init_p.parent
        src_p = pkg_dir / f"{pkg_dir.name}.mbt"
        if src_p.exists() and "let thm_store : @theory.Store" in src_p.read_text():
            out.append(str(pkg_dir.relative_to(ROOT)))
    return out


BEGIN_THEORY_RE = re.compile(r'@theory\.begin_theory\(\s*"([^"]+)"\s*,?\s*\)')


def theory_to_pkg_map() -> dict[str, Path]:
    mapping = {}
    for init_p in sorted(ROOT.glob("**/init.mbt")):
        rel = init_p.relative_to(ROOT)
        if rel.parts[0] in ("_build", "tools"):
            continue
        m = BEGIN_THEORY_RE.search(init_p.read_text())
        if m:
            mapping[m.group(1)] = init_p.parent
    return mapping


def parse_package(pkg_dir: Path):
    pkg_name = pkg_dir.name
    src_file = pkg_dir / f"{pkg_name}.mbt"
    init_file = pkg_dir / "init.mbt"
    txt = src_file.read_text()
    init_txt = init_file.read_text()

    m_th = BEGIN_THEORY_RE.search(init_txt)
    if not m_th:
        raise ValueError(f"Could not find theory name in {init_file}")
    theory_name = m_th.group(1)

    steps = re.findall(r"fn (step_\d+)\(\) -> Unit( raise)? \{(.*?)\n\}", txt, re.S)
    non_thm_steps = []
    hooks_raise = False
    for sname, raises, body in steps:
        has_thm_set = "thm_store.set(" in body or "thm_store.set_list(" in body
        has_other_set = bool(re.search(r"(?<!thm_store)\.set\(", body))
        has_hook = bool(HOOK_RE.search(body))
        has_def = bool(DEF_RE.search(body))
        if has_other_set or has_hook or (not has_thm_set and not has_def):
            non_thm_steps.append(sname)
            if raises:
                hooks_raise = True

    return theory_name, non_thm_steps, hooks_raise


def patch_init_mbt(
    pkg_dir: Path,
    theory_name: str,
    non_thm_steps: list[str],
    hooks_raise: bool = True,
):
    init_file = pkg_dir / "init.mbt"
    txt = init_file.read_text()

    # Strip any previous fast-load blocks / mark_proof_end / load_hooks helper for idempotency.
    txt = re.sub(
        r"  if @theory\.fast_load\.val \{.*?  thm_store\.mark_proof_start\(\)\n",
        "",
        txt,
        flags=re.S,
    )
    txt = txt.replace("  thm_store.mark_proof_end()\n", "")
    txt = re.sub(
        r"\n*///\|\nfn load_hooks\(\) -> Unit(?: raise)? \{.*?\n\}\n*",
        "\n",
        txt,
        flags=re.S,
    )

    hook_arg = "load_hooks" if non_thm_steps else "() => ()"
    fast_block = (
        "  if @theory.fast_load.val {\n"
        f"    let hit = thm_store.try_fast_load({hook_arg}) catch {{\n"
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
    begin_line_re = re.compile(r'  @theory\.begin_theory\(\s*"' + re.escape(theory_name) + r'"\s*,?\s*\)\n')
    txt, n_b = begin_line_re.subn(lambda m: fast_block + m.group(0), txt)
    assert n_b >= 1, f"Target not found in {init_file}"

    end_target = "  @theory.end_theory()\n"
    assert end_target in txt, f"end_theory not found in {init_file}"
    txt = txt.replace(end_target, end_target + "  thm_store.mark_proof_end()\n")

    if non_thm_steps:
        sig = "fn load_hooks() -> Unit raise {" if hooks_raise else "fn load_hooks() -> Unit {"
        hook_lines = ["///|", sig]
        for s in non_thm_steps:
            hook_lines.append(f"  {s}()")
        hook_lines.append("}")
        txt = txt.rstrip() + "\n\n" + "\n".join(hook_lines) + "\n"
    else:
        txt = txt.rstrip() + "\n"
    init_file.write_text(txt)


def run_export(pkg: str, pkg_dir: Path, chain: bool = False) -> tuple[dict[str, bytes], float]:
    tmp_test = pkg_dir / "_artifact_export_wbtest.mbt"
    if chain:
        # Enable fast_load so already-cached deps skip re-proving, while every
        # uncached theory proved during load() emits its exact .holthm delta!
        tmp_test.write_text(
            '///|\n'
            'test "export artifact chain" {\n'
            '  @theory.fast_load.val = true\n'
            '  @theory.export_on_load.val = true\n'
            '  @theory.on_export.val = fn(name, bytes) {\n'
            '    let b64 = @theory.encode_base64(bytes)\n'
            '    println("ARTIFACT_B64_BEGIN:" + name)\n'
            '    println(b64)\n'
            '    println("ARTIFACT_B64_END")\n'
            '  }\n'
            '  load()\n'
            '}\n'
        )
    else:
        tmp_test.write_text(
            '///|\n'
            'test "export artifact" {\n'
            '  load()\n'
            '  let bytes = thm_store.export_artifact()\n'
            '  let b64 = @theory.encode_base64(bytes)\n'
            '  println("ARTIFACT_B64_BEGIN:" + thm_store.theory())\n'
            '  println(b64)\n'
            '  println("ARTIFACT_B64_END")\n'
            '}\n'
        )
    try:
        subprocess.run(
            ["moon", "test", "--target", "wasm-gc", "--build-only", "-j", "1", pkg],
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
        exported = {}
        for m in re.finditer(
            r"ARTIFACT_B64_BEGIN:([^\n]+)\n(.*?)\nARTIFACT_B64_END", out, re.S
        ):
            name = m.group(1).strip()
            raw = base64.b64decode(m.group(2))
            assert raw[:4] == b"HLTH", f"Bad HLTH header for {name}"
            exported[name] = raw
        return exported, dt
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


def cmd_clean_embed():
    removed = 0
    for f in sorted(ROOT.glob("**/cache_embed.generated.mbt")):
        if "_build" in f.parts:
            continue
        f.unlink()
        removed += 1
    print(f"Removed {removed} cache_embed.generated.mbt files")


def cmd_embed(enable_fast_load: bool = True):
    cmd_clean_embed()
    files = sorted(CACHE_DIR.glob("*.holthm")) if CACHE_DIR.exists() else []
    if not files:
        print("No .holthm files in _build/hol_cache; nothing embedded")
        return
    t2p = theory_to_pkg_map()
    total_bytes = 0
    embedded = 0
    for f in files:
        raw = f.read_bytes()
        th_name = read_theory_name_from_holthm(raw)
        pkg_dir = t2p.get(th_name)
        if pkg_dir is None:
            print(f"Warning: no package found for theory {th_name!r}, skipping")
            continue
        b64 = base64.b64encode(raw).decode("ascii")
        lines = [
            f"// Auto-generated (gitignored) from _build/hol_cache/{f.name} by tools/gen_artifact.py --embed.",
            "",
            "///|",
            "fn init {",
            f'  @theory.register_artifact("{th_name}", () => {{',
            "    let b64 = (",
        ]
        for i in range(0, len(b64), 76):
            lines.append(f"      #|{b64[i:i+76]}")
        lines += [
            "    )",
            "    @theory.decode_base64(b64)",
            "  })",
            "}",
        ]
        (pkg_dir / "cache_embed.generated.mbt").write_text("\n".join(lines) + "\n")
        total_bytes += len(raw)
        embedded += 1

    if enable_fast_load and embedded > 0:
        CORE_EMBED_FILE.write_text(
            "// Auto-generated (gitignored) by tools/gen_artifact.py --embed.\n"
            "\n"
            "///|\n"
            "fn init {\n"
            "  fast_load.val = true\n"
            "}\n"
        )
    print(
        f"Embedded {embedded} .holthm artifacts ({total_bytes:,} raw bytes) "
        f"into per-package cache_embed.generated.mbt files"
    )


def main():
    ap = argparse.ArgumentParser(description="Build and cache .holthm theory artifacts in _build/hol_cache/")
    ap.add_argument("pkgs", nargs="*", help="Package paths (e.g. library/prime)")
    ap.add_argument("--wire", action="store_true", help="Wire @theory.fast_load + load_hooks into <pkg>/init.mbt")
    ap.add_argument("--wire-all", action="store_true", help="Wire all lazy theory packages with thm_store")
    ap.add_argument("--build", action="store_true", help="Export raw binary .holthm files for each listed package")
    ap.add_argument("--build-chain", action="store_true", help="Load each listed package once and export all newly proved theories in its chain")
    ap.add_argument("--force", action="store_true", help="Rebuild .holthm even if already present in _build/hol_cache/")
    ap.add_argument("--embed", action="store_true", help="Generate gitignored per-package cache_embed.generated.mbt for wasm targets")
    ap.add_argument("--no-auto-fast-load", action="store_true", help="With --embed, do not auto-set @theory.fast_load.val = true")
    ap.add_argument("--clean-embed", action="store_true", help="Delete all **/cache_embed.generated.mbt files")
    args = ap.parse_args()

    if args.clean_embed:
        cmd_clean_embed()
        return

    if args.wire_all:
        pkgs = discover_wireable_packages()
        for pkg in pkgs:
            pkg_dir = ROOT / pkg
            theory_name, non_thm_steps, hooks_raise = parse_package(pkg_dir)
            patch_init_mbt(pkg_dir, theory_name, non_thm_steps, hooks_raise)
        print(f"Wired {len(pkgs)} lazy theory packages")
        return

    if not (args.wire or args.build or args.build_chain or args.embed):
        args.wire = True
        args.build = True

    if args.wire or args.build or args.build_chain:
        CACHE_DIR.mkdir(parents=True, exist_ok=True)
        for pkg in args.pkgs:
            pkg_dir = ROOT / pkg
            if args.wire:
                theory_name, non_thm_steps, hooks_raise = parse_package(pkg_dir)
                patch_init_mbt(pkg_dir, theory_name, non_thm_steps, hooks_raise)
                print(f"Wired {pkg} ({theory_name}): {len(non_thm_steps)} non-Thm steps")
            if args.build:
                theory_name, _, _ = parse_package(pkg_dir)
                out_file = cache_path(theory_name)
                if out_file.exists() and not args.force:
                    print(f"Cached {out_file.relative_to(ROOT)} ({out_file.stat().st_size:,} bytes) — skipped")
                    continue
                print(f"Building {out_file.relative_to(ROOT)} ...")
                exported, dt = run_export(pkg, pkg_dir, chain=False)
                raw = exported[theory_name]
                out_file.write_bytes(raw)
                print(f"  Wrote {out_file.relative_to(ROOT)} ({len(raw):,} bytes) in {dt:.2f}s")
            if args.build_chain:
                theory_name, _, _ = parse_package(pkg_dir)
                tip_file = cache_path(theory_name)
                if tip_file.exists() and not args.force:
                    print(
                        f"Cached chain tip {tip_file.relative_to(ROOT)} "
                        f"({tip_file.stat().st_size:,} bytes) — skipped"
                    )
                    continue
                # Embed any already-cached .holthm files so this chain fast-loads
                # previously exported upstream theories instead of re-proving them.
                cmd_embed(enable_fast_load=False)
                print(f"Building chain from {pkg} ...")
                exported, dt = run_export(pkg, pkg_dir, chain=True)
                total_b = 0
                for th_name, raw in exported.items():
                    out_file = cache_path(th_name)
                    if out_file.exists() and not args.force:
                        continue
                    out_file.write_bytes(raw)
                    total_b += len(raw)
                print(
                    f"  Exported {len(exported)} theories ({total_b:,} new bytes) "
                    f"from {pkg} in {dt:.2f}s"
                )
        if args.build_chain and not args.embed:
            cmd_clean_embed()

    if args.embed:
        cmd_embed(enable_fast_load=not args.no_auto_fast_load)


if __name__ == "__main__":
    main()
