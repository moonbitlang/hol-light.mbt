// Load-safety test for Jordan/parse_ext_override_interface.

///|
test "Jordan/parse_ext_override_interface loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Jordan/parse_ext_override_interface",
    () => @parse_ext_override_interface.load(),
    deps=() => @tactics_fix.load(),
  )
}
