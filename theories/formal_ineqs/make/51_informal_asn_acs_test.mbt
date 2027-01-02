// Load-safety test for Formal_ineqs/informal/informal_asn_acs.

///|
test "Formal_ineqs/informal/informal_asn_acs loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_asn_acs",
    () => @informal_asn_acs.load(),
    deps=() => @informal_atn.load(),
  )
}
