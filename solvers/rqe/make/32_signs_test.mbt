// Load-safety test for Rqe/signs.

///|
test "Rqe/signs loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/signs",
    () => @signs.load(),
    deps=() => @matinsert.load(),
  )
}
