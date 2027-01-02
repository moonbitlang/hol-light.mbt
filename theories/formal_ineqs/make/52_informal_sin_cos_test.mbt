// Load-safety test for Formal_ineqs/informal/informal_sin_cos.

///|
test "Formal_ineqs/informal/informal_sin_cos loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_sin_cos",
    () => @informal_sin_cos.load(),
    deps=() => {
      @informal_asn_acs.load()
      @informal_poly.load()
      @informal_atn.load()
    },
  )
}
