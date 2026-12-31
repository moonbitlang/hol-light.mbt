// ===========================================================================
// Directory Input & Path Normalization Tests
// ===========================================================================

///|
async test "expand_input_paths expands sorted non-test .mbt files in a directory and skips -o" {
  let root = "/tmp/hol_light_lift_dir_test_\{@env.now()}"
  @fs.mkdir(root, permission=0o755)
  defer @fs.remove(root, recursive=true)
  @fs.write_text("\{root}/b.mbt", "#hol.spec\npub fn b() -> Bool { true }\n")
  @fs.write_text(
    "\{root}/aa_long.mbt",
    "#hol.spec\npub fn a() -> Bool { false }\n",
  )
  @fs.write_text("\{root}/a_test.mbt", "test \"skip\" {}\n")
  @fs.write_text("\{root}/a_wbtest.mbt", "test \"skip_wb\" {}\n")
  @fs.write_text("\{root}/lifted.mbt", "// generated\n")
  @fs.write_text("\{root}/README.md", "ignored\n")

  let root_real = @fs.realpath(root)
  let expanded = expand_input_paths(
    ["\{root}/"],
    Some("\{root}/lifted.mbt"),
    Some(root_real),
  ) catch {
    LiftError(msg) => fail(msg)
  }
  assert_eq(expanded.length(), 2)
  // Lexicographical order (`aa_long.mbt` before `b.mbt`), not shortlex
  assert_eq(expanded[0].2, "aa_long.mbt")
  assert_eq(expanded[1].2, "b.mbt")

  // Explicit file colliding with -o still fails loudly
  let collide_err = try {
    ignore(
      expand_input_paths(
        ["\{root}/lifted.mbt"],
        Some("\{root}/lifted.mbt"),
        Some(root_real),
      ),
    )
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(
    collide_err is Some(msg) && msg.contains("collides with input file"),
  )

  // Target-specific file inside an input directory is rejected
  @fs.write_text("\{root}/extra.wasm.mbt", "pub fn c() -> Bool { true }\n")
  let target_err = try {
    ignore(expand_input_paths([root], None, Some(root_real)))
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(target_err is Some(msg) && msg.contains("target-specific file"))
}

///|
async test "expand_input_paths rejects a directory with no non-test .mbt files" {
  let root = "/tmp/hol_light_lift_empty_dir_test_\{@env.now()}"
  @fs.mkdir(root, permission=0o755)
  defer @fs.remove(root, recursive=true)
  @fs.write_text("\{root}/only_test.mbt", "test \"skip\" {}\n")
  let err = try {
    ignore(expand_input_paths([root], None, None))
    None
  } catch {
    LiftError(msg) => Some(msg)
  }
  assert_true(err is Some(msg) && msg.contains("no non-test `.mbt` files"))
}
