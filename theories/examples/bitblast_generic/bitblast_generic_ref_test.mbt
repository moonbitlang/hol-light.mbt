// Load-safety test for Examples/bitblast_generic.

///|
test "Examples/bitblast_generic loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Examples/bitblast_generic",
    () => @bitblast_generic.load(),
    deps=() => @word_automata.load(),
  )
}
