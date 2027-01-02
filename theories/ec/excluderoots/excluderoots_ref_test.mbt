// Load-safety test for EC/excluderoots.

///|
test "EC/excluderoots loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "EC/excluderoots",
    () => @excluderoots.load(),
    deps=() => @pocklington.load(),
  )
}
