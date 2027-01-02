// Load-safety test for Boyer_Moore/counterexample.

///|
test "Boyer_Moore/counterexample loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/counterexample",
    () => @counterexample.load(),
    deps=() => @induction.load(),
  )
}
