// Load-safety test for Formal_ineqs/informal/informal_poly.

///|
test "Formal_ineqs/informal/informal_poly loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_poly",
    () => @informal_poly.load(),
    deps=() => @informal_interval.load(),
  )
}
