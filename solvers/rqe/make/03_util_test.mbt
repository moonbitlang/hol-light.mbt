// Load-safety test for Rqe/util.

///|
test "Rqe/util loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/util",
    () => @util.load(),
    deps=() => @rqe_tactics_ext.load(),
  )
}
