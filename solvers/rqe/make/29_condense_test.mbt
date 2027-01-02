// Load-safety test for Rqe/condense.

///|
test "Rqe/condense loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/condense",
    () => @condense.load(),
    deps=() => @testform.load(),
  )
}
