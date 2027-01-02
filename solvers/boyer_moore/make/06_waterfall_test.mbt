// Load-safety test for Boyer_Moore/waterfall.

///|
test "Boyer_Moore/waterfall loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/waterfall",
    () => @waterfall.load(),
    deps=() => @clausal_form.load(),
  )
}
