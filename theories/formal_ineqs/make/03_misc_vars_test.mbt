// Load-safety test for Formal_ineqs/misc/misc_vars.

///|
test "Formal_ineqs/misc/misc_vars loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/misc/misc_vars",
    () => @misc_vars.load(),
    deps=() => @misc_functions.load(),
  )
}
