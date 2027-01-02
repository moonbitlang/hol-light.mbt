// Load-safety test for Rqe/rewrites.

///|
test "Rqe/rewrites loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/rewrites",
    () => @rewrites.load(),
    deps=() => @util.load(),
  )
}
