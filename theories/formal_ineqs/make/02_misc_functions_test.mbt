// Load-safety test for Formal_ineqs/misc/misc_functions.

///|
test "Formal_ineqs/misc/misc_functions loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/misc/misc_functions",
    () => @misc_functions.load(),
    deps=() => @arith_options.load(),
  )
}
