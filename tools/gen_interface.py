#!/usr/bin/env python3
"""Generate checked-in human-readable `<pkg>/interface.mbt` theory interfaces
and migrate non-core `*_ref_test.mbt` files off S-expression snapshots.

Usage:
  python3 tools/gen_interface.py library/iter
  python3 tools/gen_interface.py --chain library/ringtheory
  python3 tools/gen_interface.py --migrate-ref library/iter library/ringtheory
"""
import argparse
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parent.parent
BEGIN_THEORY_RE = re.compile(r'@theory\.begin_theory\(\s*"([^"]+)"\s*,?\s*\)')


def find_moon() -> str:
    home_moon = Path.home() / ".moon" / "bin" / "moon"
    if home_moon.exists():
        return str(home_moon)
    found = shutil.which("moon")
    if found:
        return found
    raise RuntimeError("Could not locate `moon` executable")


def theory_to_pkg_map() -> dict[str, Path]:
    mapping = {}
    for init_p in sorted(ROOT.glob("**/init.mbt")):
        rel = init_p.relative_to(ROOT)
        if rel.parts[0] in ("_build", "tools", ".claude"):
            continue
        m = BEGIN_THEORY_RE.search(init_p.read_text())
        if m:
            mapping[m.group(1)] = init_p.parent
    return mapping


def theory_name_of(pkg_dir: Path) -> str:
    init_file = pkg_dir / "init.mbt"
    m = BEGIN_THEORY_RE.search(init_file.read_text())
    if not m:
        raise ValueError(f"Could not find @theory.begin_theory in {init_file}")
    return m.group(1)


def write_interface_mbt(pkg_dir: Path, theory_name: str, text: str) -> Path:
    rel_pkg = pkg_dir.relative_to(ROOT)
    lines = [
        f"// Checked-in human-readable theory interface for {theory_name}.",
        f"// Verified by `moon test`; regenerate with `python3 tools/gen_interface.py {rel_pkg}`.",
        "",
        "///|",
        "pub let theory_interface : String =",
    ]
    for line in text.split("\n"):
        lines.append(f"  #|{line}")
    lines += [
        "",
        "///|",
        "fn init {",
        f'  @theory.register_interface("{theory_name}", theory_interface)',
        "}",
        "",
    ]
    out_file = pkg_dir / "interface.mbt"
    out_file.write_text("\n".join(lines))
    return out_file


def run_export(
    pkg: str,
    pkg_dir: Path,
    target: str,
    chain: bool,
    fast_deps: bool,
) -> tuple[dict[str, str], float]:
    theory_name = theory_name_of(pkg_dir)
    tmp_test = pkg_dir / "_interface_export_wbtest.mbt"
    if chain:
        tmp_test.write_text(
            '///|\n'
            'test "export holi interface chain" {\n'
            f'  @theory.fast_load.val = {"true" if fast_deps else "false"}\n'
            '  @theory.export_on_load.val = true\n'
            '  @theory.on_export.val = fn(name, text) {\n'
            '    println("HOLI_EXPORT_BEGIN:" + name)\n'
            '    println(text)\n'
            '    println("HOLI_EXPORT_END")\n'
            '  }\n'
            '  load()\n'
            '}\n'
        )
    else:
        tmp_test.write_text(
            '///|\n'
            'test "export holi interface" {\n'
            f'  @theory.fast_load.val = {"true" if fast_deps else "false"}\n'
            f'  @theory.force_prove("{theory_name}")\n'
            '  load()\n'
            '  let text = thm_store.export_interface()\n'
            '  println("HOLI_EXPORT_BEGIN:" + thm_store.theory())\n'
            '  println(text)\n'
            '  println("HOLI_EXPORT_END")\n'
            '}\n'
        )
    moon = find_moon()
    moon_bin = str(Path(moon).parent)
    env = os.environ.copy()
    env["PATH"] = moon_bin + ":" + env.get("PATH", "")
    try:
        t0 = time.monotonic()
        if target in ("wasm", "wasm-gc"):
            subprocess.run(
                [moon, "test", "--target", target, "--build-only", "-j", "1", pkg],
                cwd=ROOT,
                env=env,
                check=True,
            )
            sys.path.insert(0, str(ROOT / "tools"))
            import test as t

            members = t.workspace_members()
            out_dir = Path(
                t.artifact_dir(
                    str(ROOT / "_build" / target / "debug" / "test"), pkg, members
                )
            )
            wasms = list(out_dir.glob("*.whitebox_test.wasm"))
            assert len(wasms) == 1, f"Expected 1 whitebox_test.wasm in {out_dir}, got {wasms}"
            stack_kb = t.stack_limit_kb(60000)
            r = subprocess.run(
                [
                    "sh",
                    "-c",
                    f'ulimit -s {stack_kb} 2>/dev/null; exec moonrun --stack-size 60000 --test-args "_interface_export_wbtest.mbt:0-1" "$1" --',
                    "sh",
                    str(wasms[0]),
                ],
                cwd=ROOT,
                env=env,
                capture_output=True,
                text=True,
            )
        else:
            r = subprocess.run(
                [
                    moon,
                    "test",
                    "--target",
                    "native",
                    "-j",
                    "4",
                    str(tmp_test.relative_to(ROOT)),
                ],
                cwd=ROOT,
                env=env,
                capture_output=True,
                text=True,
            )
        dt = time.monotonic() - t0
        out = r.stdout + "\n" + r.stderr
        if r.returncode != 0:
            raise RuntimeError(
                f"Export test failed for {pkg} (exit {r.returncode}):\n{out[-4000:]}"
            )
        exported: dict[str, str] = {}
        for m in re.finditer(
            r"HOLI_EXPORT_BEGIN:([^\n]+)\n(.*?)\nHOLI_EXPORT_END",
            out,
            re.S,
        ):
            name = m.group(1).strip()
            exported[name] = m.group(2)
        if not exported:
            raise RuntimeError(
                f"No HOLI_EXPORT_BEGIN marker captured for {pkg}.\nOutput tail:\n{out[-2000:]}"
            )
        return exported, dt
    finally:
        if tmp_test.exists():
            tmp_test.unlink()


def migrate_ref_test(pkg_dir: Path) -> tuple[Path, bool]:
    pkg_name = pkg_dir.name
    theory_name = theory_name_of(pkg_dir)
    ref_file = pkg_dir / f"{pkg_name}_ref_test.mbt"
    if not ref_file.exists():
        return ref_file, False
    old_txt = ref_file.read_text()
    m = re.search(r"// BEGIN EXTRA\n(.*?)// END EXTRA", old_txt, re.S)
    if m and m.group(1).strip():
        return ref_file, False
    lines = [
        f"// Kernel-safety and interface-verification test for {theory_name}.",
        "",
        "///|",
        f'test "{theory_name} verifies checked-in interface" {{',
        "  @theory.fast_load.val = true",
        f'  @testkit.force_prove("{theory_name}")',
        f"  @{pkg_name}.load()",
        "  @testkit.check_axioms()",
        "  assert_eq(",
        f'    @theory.export_theory_interface("{theory_name}"),',
        f"    @{pkg_name}.theory_interface,",
        "  )",
        "}",
        "",
    ]
    ref_file.write_text("\n".join(lines))
    return ref_file, True


def main():
    ap = argparse.ArgumentParser(
        description="Generate checked-in <pkg>/interface.mbt theory interfaces"
    )
    ap.add_argument("pkgs", nargs="+", help="Package directories (e.g. library/iter)")
    ap.add_argument(
        "--target",
        default="native",
        choices=["native", "wasm", "wasm-gc"],
        help="Target used to run the proof export (default: native)",
    )
    ap.add_argument(
        "--chain",
        action="store_true",
        help="Export every proved theory in the package's dependency chain",
    )
    ap.add_argument(
        "--no-fast-deps",
        action="store_true",
        help="Prove upstream dependencies from scratch instead of fast-loading their interfaces",
    )
    ap.add_argument(
        "--force",
        action="store_true",
        help="Overwrite existing interface.mbt files",
    )
    ap.add_argument(
        "--migrate-ref",
        action="store_true",
        help="Migrate <pkg>/<pkg>_ref_test.mbt from S-expression snapshot to interface verification",
    )
    args = ap.parse_args()

    t2p = theory_to_pkg_map()
    for pkg in args.pkgs:
        pkg_dir = ROOT / pkg
        print(f"Exporting interface for {pkg} (target={args.target}, chain={args.chain}) ...")
        exported, dt = run_export(
            pkg,
            pkg_dir,
            target=args.target,
            chain=args.chain,
            fast_deps=not args.no_fast_deps,
        )
        written_dirs: list[Path] = []
        for th_name, text in exported.items():
            target_dir = t2p.get(th_name)
            if target_dir is None:
                print(f"  Warning: unknown package for theory {th_name!r}, skipping")
                continue
            out_file = target_dir / "interface.mbt"
            if out_file.exists() and not args.force and target_dir != pkg_dir:
                continue
            write_interface_mbt(target_dir, th_name, text)
            written_dirs.append(target_dir)
            print(
                f"  Wrote {out_file.relative_to(ROOT)} "
                f"({len(text):,} bytes, {text.count(chr(10)) + 1} lines)"
            )
        print(f"  Done in {dt:.2f}s ({len(exported)} theory/theories exported)")
        if args.migrate_ref:
            for d in written_dirs:
                ref_file, migrated = migrate_ref_test(d)
                if migrated:
                    print(f"  Migrated {ref_file.relative_to(ROOT)}")
                else:
                    print(
                        f"  Skipped migrating {ref_file.relative_to(ROOT)} "
                        "(has custom // BEGIN EXTRA checks — convert manually)"
                    )


if __name__ == "__main__":
    main()
