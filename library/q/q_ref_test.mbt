// Load-safety test for Library/q.

///|
test "Library/q loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Library/q", () => @q.load())
}
