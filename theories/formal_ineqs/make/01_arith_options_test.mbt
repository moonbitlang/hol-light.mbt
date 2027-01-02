// Load-safety test for Formal_ineqs/arith_options.

///|
test "Formal_ineqs/arith_options loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/arith_options",
    () => @arith_options.load(),
    deps=() => @realanalysis.load(),
  )
}
