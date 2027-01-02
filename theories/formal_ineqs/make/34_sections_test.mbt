// Load-safety test for Formal_ineqs/lib/ssreflect/sections.

///|
test "Formal_ineqs/lib/ssreflect/sections loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/lib/ssreflect/sections",
    () => @sections.load(),
    deps=() => @ssreflect.load(),
  )
}
