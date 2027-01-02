// Load-safety test for Formal_ineqs/informal/informal_matan.

///|
test "Formal_ineqs/informal/informal_matan loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_matan",
    () => @informal_matan.load(),
    deps=() => {
      @informal_sin_cos.load()
      @informal_atn.load()
    },
  )
}
