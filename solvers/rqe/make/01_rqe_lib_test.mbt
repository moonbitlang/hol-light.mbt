// Load-safety test for Rqe/rqe_lib.

///|
test "Rqe/rqe_lib loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/rqe_lib",
    () => @rqe_lib.load(),
    deps=() => {
      @analysis.load()
      @poly.load()
    },
  )
}
