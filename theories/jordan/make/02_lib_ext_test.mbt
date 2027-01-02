// Load-safety test for Jordan/lib_ext.

///|
test "Jordan/lib_ext loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Jordan/lib_ext",
    () => @lib_ext.load(),
    deps=() => @tactics_refine.load(),
  )
}
