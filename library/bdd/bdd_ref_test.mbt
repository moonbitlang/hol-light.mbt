// Load-safety test for Library/bdd.

///|
test "Library/bdd loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Library/bdd", () => @bdd.load())
}
