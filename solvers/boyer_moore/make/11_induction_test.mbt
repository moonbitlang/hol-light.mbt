// Load-safety test for Boyer_Moore/induction.

///|
test "Boyer_Moore/induction loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/induction",
    () => @induction.load(),
    deps=() => @equalities.load(),
  )
}
