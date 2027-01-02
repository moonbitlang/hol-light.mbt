// Load-safety test for Rqe/simplify.

///|
test "Rqe/simplify loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Rqe/simplify",
    () => @simplify.load(),
    deps=() => @poly_ext.load(),
  )
}
