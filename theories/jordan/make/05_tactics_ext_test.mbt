// Load-safety test for Jordan/tactics_ext.

///|
test "Jordan/tactics_ext loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Jordan/tactics_ext",
    () => @tactics_ext.load(),
    deps=() => @parse_ext_override_interface.load(),
  )
}
