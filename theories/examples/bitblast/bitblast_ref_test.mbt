// Load-safety test for Examples/bitblast.

///|
test "Examples/bitblast loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Examples/bitblast",
    () => @bitblast.load(),
    deps=() => @words.load(),
  )
}
