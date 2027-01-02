// Load-safety test for Boyer_Moore/main.

///|
test "Boyer_Moore/main loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/main",
    () => @main.load(),
    deps=() => @irrelevance.load(),
  )
}
