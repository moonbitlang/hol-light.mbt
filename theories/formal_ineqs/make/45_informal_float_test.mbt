// Load-safety test for Formal_ineqs/informal/informal_float.

///|
test "Formal_ineqs/informal/informal_float loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_float",
    () => @informal_float.load(),
    deps=() => @informal_nat.load(),
  )
}
