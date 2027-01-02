// Load-safety test for Rqe/inferisign.

///|
test "Rqe/inferisign loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/inferisign",
    () => @inferisign.load(),
    deps=() => @condense.load(),
  )
}
