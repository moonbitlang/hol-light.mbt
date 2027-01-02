// Load-safety test for Formal_ineqs/informal/informal_nat.

///|
test "Formal_ineqs/informal/informal_nat loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_nat",
    () => @informal_nat.load(),
    deps=() => {
      @verifier_options.load()
      @misc_functions.load()
      @misc_vars.load()
      @arith_options.load()
    },
  )
}
