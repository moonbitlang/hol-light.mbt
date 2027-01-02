// Load-safety test for Rqe/inferpsign.

///|
test "Rqe/inferpsign loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/inferpsign",
    () => @inferpsign.load(),
    deps=() => @signs.load(),
  )
}
