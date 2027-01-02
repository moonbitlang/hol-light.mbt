// Load-safety test for Jordan/tactics_fix.

///|
test "Jordan/tactics_fix loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Jordan/tactics_fix",
    () => @tactics_fix.load(),
    deps=() => @lib_ext.load(),
  )
}
