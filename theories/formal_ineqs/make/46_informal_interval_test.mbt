// Load-safety test for Formal_ineqs/informal/informal_interval.

///|
test "Formal_ineqs/informal/informal_interval loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_interval",
    () => @informal_interval.load(),
    deps=() => @informal_float.load(),
  )
}
