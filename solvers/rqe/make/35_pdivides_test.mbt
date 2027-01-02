// Load-safety test for Rqe/pdivides.

///|
test "Rqe/pdivides loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/pdivides",
    () => @pdivides.load(),
    deps=() => @dedmatrix.load(),
  )
}
