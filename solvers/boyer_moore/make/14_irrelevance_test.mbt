// Load-safety test for Boyer_Moore/irrelevance.

///|
test "Boyer_Moore/irrelevance loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/irrelevance",
    () => @irrelevance.load(),
    deps=() => @generalize.load(),
  )
}
