// Load-safety test for Boyer_Moore/generalize.

///|
test "Boyer_Moore/generalize loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/generalize",
    () => @generalize.load(),
    deps=() => @counterexample.load(),
  )
}
