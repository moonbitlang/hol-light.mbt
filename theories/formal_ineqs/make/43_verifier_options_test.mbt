// Load-safety test for Formal_ineqs/verifier_options.

///|
test "Formal_ineqs/verifier_options loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/verifier_options",
    () => @verifier_options.load(),
    deps=() => @certificate.load(),
  )
}
