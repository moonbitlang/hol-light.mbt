// Load-safety test for Boyer_Moore/support.

///|
test "Boyer_Moore/support loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Boyer_Moore/support", () => @support.load())
}
