// Load-safety test for Formal_ineqs/informal/informal_verifier.

///|
test "Formal_ineqs/informal/informal_verifier loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/informal/informal_verifier",
    () => @informal_verifier.load(),
    deps=() => {
      @informal_taylor.load()
      @certificate.load()
      @verifier_options.load()
    },
  )
}
