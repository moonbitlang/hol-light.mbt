// Load-safety test for Boyer_Moore/shells.

///|
test "Boyer_Moore/shells loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/shells",
    () => @shells.load(),
    deps=() => @struct_equal.load(),
  )
}
