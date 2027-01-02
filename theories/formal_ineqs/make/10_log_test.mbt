// Load-safety test for Formal_ineqs/tests/log.

///|
test "Formal_ineqs/tests/log loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/tests/log",
    () => @log.load(),
    deps=() => @float_theory.load(),
  )
}
