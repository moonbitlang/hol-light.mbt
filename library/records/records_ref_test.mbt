// Load-safety test for Library/records.

///|
test "Library/records loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Library/records",
    () => @records.load(),
    deps=() => @components.load(),
  )
}
