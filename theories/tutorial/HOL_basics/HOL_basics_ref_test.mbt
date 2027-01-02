// Load-safety test for Tutorial/HOL_basics.

///|
test "Tutorial/HOL_basics loads safely with no new declarations" {
  @testkit.assert_load_no_decls("Tutorial/HOL_basics", () => @HOL_basics.load())
}
