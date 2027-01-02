// Load-safety test for Rqe/rqe_main.

///|
test "Rqe/rqe_main loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/rqe_main",
    () => @rqe_main.load(),
    deps=() => @pdivides.load(),
  )
}
