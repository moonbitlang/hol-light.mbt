// Load-safety test for Examples/bdd_examples.

///|
test "Examples/bdd_examples loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Examples/bdd_examples",
    () => @bdd_examples.load(),
    deps=() => @bdd.load(),
  )
}
