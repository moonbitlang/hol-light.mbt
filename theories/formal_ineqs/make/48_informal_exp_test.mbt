// Load-safety test for Formal_ineqs/informal/informal_exp.

///|
test "Formal_ineqs/informal/informal_exp loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_exp",
    () => @informal_exp.load(),
    deps=() => {
      @informal_poly.load()
      @informal_interval.load()
    },
  )
}
