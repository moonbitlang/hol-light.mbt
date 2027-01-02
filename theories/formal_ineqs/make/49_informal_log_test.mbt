// Load-safety test for Formal_ineqs/informal/informal_log.

///|
test "Formal_ineqs/informal/informal_log loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_log",
    () => @informal_log.load(),
    deps=() => {
      @informal_exp.load()
      @informal_interval.load()
    },
  )
}
