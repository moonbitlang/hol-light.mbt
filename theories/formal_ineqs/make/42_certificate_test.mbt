// Load-safety test for Formal_ineqs/verifier/certificate.

///|
test "Formal_ineqs/verifier/certificate loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/verifier/certificate",
    () => @certificate.load(),
    deps=() => @report.load(),
  )
}
