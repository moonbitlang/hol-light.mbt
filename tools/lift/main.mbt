// ===========================================================================
// CLI & Path Safety (P0-7)
// ===========================================================================

///|
fn split_parent_base(p : String) -> (String, String) {
  let cs = p.to_array()
  let mut last_slash = -1
  for i, ch in cs {
    if ch == '/' {
      last_slash = i
    }
  }
  if last_slash < 0 {
    (".", p)
  } else if last_slash == 0 {
    ("/", String::from_array(cs[1:]))
  } else {
    (
      String::from_array(cs[:last_slash]),
      String::from_array(cs[last_slash + 1:]),
    )
  }
}

///|
async fn canonical_target_path(p : String) -> String {
  if @fs.exists(p) {
    @fs.realpath(p)
  } else {
    let (parent, base) = split_parent_base(p)
    let real_parent = @fs.realpath(parent)
    if real_parent == "/" {
      "/" + base
    } else {
      real_parent + "/" + base
    }
  }
}

///|
/// Check whether two existing paths resolve to the exact same underlying file
/// inode (catching hardlinks as well as symlinks and relative/absolute aliases).
async fn is_same_inode(a : String, b : String) -> Bool {
  let fa = @fs.open(a, mode=ReadOnly)
  defer fa.close()
  if !fa.try_lock(Exclusive) {
    // Another holder already locked it; conservatively treat as collision.
    return true
  }
  let fb = @fs.open(b, mode=ReadOnly)
  defer fb.close()
  !fb.try_lock(Exclusive)
}

///|
/// Atomically write output via a sibling temporary file + `rename(replace=true)`,
/// ensuring input files and hardlinks can never be truncated in place.
async fn write_file_atomic(out_p : String, content : String) -> Unit {
  let (parent, base) = split_parent_base(out_p)
  let stamp = @env.now().to_string()
  let tmp_p = if parent == "/" {
    "/.\{base}.lift.tmp.\{stamp}"
  } else {
    "\{parent}/.\{base}.lift.tmp.\{stamp}"
  }
  @fs.write_text(tmp_p, content, create_mode=CreateNew)
  errdefer @fs.remove(tmp_p, allow_missing=true)
  @fs.rename(tmp_p, out_p, replace=true)
}

///|
fn normalize_source_label(
  passed : String,
  real_path : String,
  source_root_real : String?,
) -> String {
  match source_root_real {
    Some(root) => {
      let prefix = if root == "/" { "/" } else { root + "/" }
      if real_path.has_prefix(prefix) {
        real_path[prefix.length():].to_owned()
      } else {
        passed
      }
    }
    None => passed
  }
}

///|
struct CliArgs {
  files : Array[String]
  selected : Array[String]
  select_all : Bool
  prefix : String
  renames : Map[String, String]
  certimoon_mode : Bool
  is_private : Bool
  check_mode : Bool
  source_root : String?
  out_path : String?
}

///|
fn parse_cli(argv : Array[String]) -> CliArgs {
  let files : Array[String] = []
  let selected : Array[String] = []
  let renames : Map[String, String] = Map([])
  let mut select_all = false
  let mut prefix = "lifted_"
  let mut certimoon_mode = false
  let mut is_private = false
  let mut check_mode = false
  let mut source_root : String? = None
  let mut out_path : String? = None
  let iter = argv.iter().drop(1)
  for arg in iter {
    if arg == "-h" || arg == "--help" {
      println(
        "usage: moon run tools/lift -- [--prefix <p>] [--rename mbt=hol]... [--select <name>... | --all] [--mode standalone|certimoon] [--private] [--source-root <dir>] [--check] [-o <out.mbt>] <file.mbt>...",
      )
      @env.exit(0)
    } else if arg == "--prefix" && iter.next() is Some(p) {
      prefix = p
    } else if arg == "--rename" && iter.next() is Some(pair) {
      match pair.find("=") {
        Some(eq) => {
          let k = pair[:eq].to_owned()
          let v = pair[eq + 1:].to_owned()
          renames[k] = v
        }
        None => {
          println("invalid --rename `\{pair}`: expected `mbt=hol`")
          @env.exit(2)
        }
      }
    } else if arg == "--select" && iter.next() is Some(s) {
      selected.push(s)
    } else if arg == "--all" {
      select_all = true
    } else if arg == "--private" {
      is_private = true
    } else if arg == "--check" {
      check_mode = true
    } else if arg == "--source-root" && iter.next() is Some(r) {
      source_root = Some(r)
    } else if arg == "--mode" && iter.next() is Some(m) {
      if m == "certimoon" {
        certimoon_mode = true
      } else if m == "standalone" {
        certimoon_mode = false
      } else {
        println("invalid --mode `\{m}`: expected `standalone` or `certimoon`")
        @env.exit(2)
      }
    } else if (arg == "-o" || arg == "--out") && iter.next() is Some(o) {
      out_path = Some(o)
    } else if arg.has_prefix("-") {
      println("unknown option: \{arg}")
      @env.exit(2)
    } else {
      files.push(arg)
    }
  }
  if files.is_empty() {
    println("error: at least one input .mbt file is required")
    @env.exit(2)
  }
  if select_all && !selected.is_empty() {
    println("error: `--all` and `--select` are mutually exclusive")
    @env.exit(2)
  }
  if check_mode && out_path is None {
    println("error: `--check` requires `-o <out.mbt>`")
    @env.exit(2)
  }
  {
    files,
    selected,
    select_all,
    prefix,
    renames,
    certimoon_mode,
    is_private,
    check_mode,
    source_root,
    out_path,
  }
}

///|
async fn main {
  let args = parse_cli(@env.args())
  let source_root_real : String? = match args.source_root {
    Some(r) => Some(@fs.realpath(r))
    None => None
  }
  let in_reals : Array[(String, String, String)] = []
  for in_p in args.files {
    let real_p = @fs.realpath(in_p)
    let label = normalize_source_label(in_p, real_p, source_root_real)
    in_reals.push((in_p, real_p, label))
  }
  if args.out_path is Some(out_p) {
    let out_real = canonical_target_path(out_p)
    let out_exists = @fs.exists(out_p)
    for triple in in_reals {
      let (in_p, in_real, _) = triple
      if out_real == in_real || (out_exists && is_same_inode(out_p, in_p)) {
        println(
          "lift error: output path `\{out_p}` collides with input file `\{in_p}`",
        )
        @env.exit(1)
      }
    }
  }
  let inputs : Array[(String, String)] = []
  let sibling_inputs : Array[(String, String)] = []
  let file_imports : Map[String, Map[String, String]] = Map([])
  let seen_real_paths : Map[String, Bool] = Map([])
  let out_real_opt : String? = match args.out_path {
    Some(out_p) => Some(canonical_target_path(out_p))
    None => None
  }
  // R5 P0-2: Enforce single-package boundary and reject target-conditioned files/configs!
  let mut pkg_dir : String? = None
  let mut wbtest_count = 0
  let mut non_wbtest_count = 0
  for triple in in_reals {
    let (f, real_f, label) = triple
    let (dir, base) = split_parent_base(real_f)
    if is_target_specific_mbt(base) {
      println(
        "lift error: target-specific file `\{f}` is not supported in v1 HOL lifting",
      )
      @env.exit(1)
    }
    if base.has_suffix("_test.mbt") {
      println(
        "lift error: black-box test file `\{f}` (`*_test.mbt`) is not supported as a lifter input",
      )
      @env.exit(1)
    }
    if base.has_suffix("_wbtest.mbt") {
      wbtest_count += 1
    } else {
      non_wbtest_count += 1
    }
    match pkg_dir {
      Some(prev) =>
        if prev != dir {
          println(
            "lift error: all input files must belong to the same MoonBit package directory (`\{prev}` vs `\{dir}`)",
          )
          @env.exit(1)
        }
      None => pkg_dir = Some(dir)
    }
    seen_real_paths[real_f] = true
    inputs.push((label, @fs.read_text(f)))
  }
  if wbtest_count > 0 && non_wbtest_count > 0 {
    println(
      "lift error: cannot mix `*_wbtest.mbt` and non-wbtest input files in one invocation",
    )
    @env.exit(1)
  }
  let is_wbtest_mode = wbtest_count > 0
  if pkg_dir is Some(dir) {
    let moon_pkg = if dir == "/" { "/moon.pkg" } else { "\{dir}/moon.pkg" }
    let moon_pkg_json = if dir == "/" {
      "/moon.pkg.json"
    } else {
      "\{dir}/moon.pkg.json"
    }
    let has_moon_pkg = @fs.exists(moon_pkg)
    let has_moon_pkg_json = @fs.exists(moon_pkg_json)
    let dir_imports : Map[String, String] = if has_moon_pkg {
      let pkg_src = @fs.read_text(moon_pkg)
      parse_and_validate_moon_pkg(
        pkg_src,
        moon_pkg,
        include_wbtest=is_wbtest_mode,
      ) catch {
        LiftError(msg) => {
          println("lift error: \{msg}")
          @env.exit(1)
          Map([])
        }
      }
    } else if has_moon_pkg_json {
      let pkg_src = @fs.read_text(moon_pkg_json)
      parse_and_validate_moon_pkg_json(
        pkg_src,
        moon_pkg_json,
        include_wbtest=is_wbtest_mode,
      ) catch {
        LiftError(msg) => {
          println("lift error: \{msg}")
          @env.exit(1)
          Map([])
        }
      }
    } else {
      Map([])
    }
    for triple in in_reals {
      file_imports[triple.2] = dir_imports
    }
    // Scan sibling `.mbt` files ONLY inside a real MoonBit package directory!
    if has_moon_pkg || has_moon_pkg_json {
      let entries = @fs.readdir(dir, sort=true)
      for name in entries {
        if !name.has_suffix(".mbt") || name.has_suffix("_test.mbt") {
          continue
        }
        if !is_wbtest_mode && name.has_suffix("_wbtest.mbt") {
          continue
        }
        if is_target_specific_mbt(name) {
          println(
            "lift error: target-specific sibling file `\{name}` in package `\{dir}` is not supported in v1",
          )
          @env.exit(1)
        }
        let sib_p = if dir == "/" { "/\{name}" } else { "\{dir}/\{name}" }
        let sib_real = @fs.realpath(sib_p)
        if seen_real_paths.contains(sib_real) || out_real_opt == Some(sib_real) {
          continue
        }
        let sib_label = normalize_source_label(
          sib_p, sib_real, source_root_real,
        )
        seen_real_paths[sib_real] = true
        sibling_inputs.push((sib_label, @fs.read_text(sib_p)))
        file_imports[sib_label] = dir_imports
      }
    }
  }
  let selection : SelectionMode = if args.select_all {
    All
  } else if !args.selected.is_empty() {
    Named(args.selected)
  } else {
    SpecRoots
  }
  let lifted = lift_inputs(
    inputs,
    args.prefix,
    selection,
    args.renames,
    file_imports~,
    sibling_inputs~,
  ) catch {
    LiftError(msg) => {
      println("lift error: \{msg}")
      @env.exit(1)
      abort("")
    }
  }
  let code = emit_moonbit(
    lifted,
    args.certimoon_mode,
    is_private=args.is_private,
  ) catch {
    LiftError(msg) => {
      println("lift error: \{msg}")
      @env.exit(1)
      abort("")
    }
  }
  match args.out_path {
    Some(p) =>
      if args.check_mode {
        if !@fs.exists(p) || @fs.read_text(p) != code {
          println(
            "lift check failed: `\{p}` is out of date; regenerate it with `tools/lift`",
          )
          @env.exit(1)
        }
      } else {
        write_file_atomic(p, code)
      }
    None => println(code)
  }
}
