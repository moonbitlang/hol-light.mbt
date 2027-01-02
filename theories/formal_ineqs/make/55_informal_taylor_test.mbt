// Load-safety test for Formal_ineqs/informal/informal_taylor.

///|
test "Formal_ineqs/informal/informal_taylor loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_taylor",
    () => @informal_taylor.load(),
    deps=() => {
      @informal_eval_interval.load()
      @misc_functions.load()
    },
  )
}
