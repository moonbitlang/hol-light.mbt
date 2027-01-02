// Load-safety test for Rqe/testform.

///|
test "Rqe/testform loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/testform",
    () => @testform.load(),
    deps=() => @work_thms.load(),
  )
}
