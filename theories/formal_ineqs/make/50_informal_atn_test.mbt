// Load-safety test for Formal_ineqs/informal/informal_atn.

///|
test "Formal_ineqs/informal/informal_atn loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_atn",
    () => @informal_atn.load(),
    deps=() => {
      @informal_log.load()
      @informal_interval.load()
      @informal_poly.load()
    },
  )
}
