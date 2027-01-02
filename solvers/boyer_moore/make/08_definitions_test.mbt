// Load-safety test for Boyer_Moore/definitions.

///|
test "Boyer_Moore/definitions loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Boyer_Moore/definitions",
    () => @definitions.load(),
    deps=() => @rewrite_rules.load(),
  )
}
