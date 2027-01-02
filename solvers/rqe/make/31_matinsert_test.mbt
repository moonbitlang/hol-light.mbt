// Load-safety test for Rqe/matinsert.

///|
test "Rqe/matinsert loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/matinsert",
    () => @matinsert.load(),
    deps=() => @inferisign.load(),
  )
}
