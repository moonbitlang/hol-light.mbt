// Load-safety test for Rqe/dedmatrix.

///|
test "Rqe/dedmatrix loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/dedmatrix",
    () => @dedmatrix.load(),
    deps=() => @inferpsign.load(),
  )
}
