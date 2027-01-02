// Load-safety test for Formal_ineqs/informal/informal_search.

///|
test "Formal_ineqs/informal/informal_search loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_search",
    () => @informal_search.load(),
    deps=() => {
      @m_taylor_arith2.load()
      @informal_taylor.load()
      @certificate.load()
      @verifier_options.load()
    },
  )
}
