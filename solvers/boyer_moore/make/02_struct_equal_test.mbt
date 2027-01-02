// Load-safety test for Boyer_Moore/struct_equal.

///|
test "Boyer_Moore/struct_equal loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/struct_equal",
    () => @struct_equal.load(),
    deps=() => @support.load(),
  )
}
