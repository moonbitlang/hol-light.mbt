// Load-safety test for Formal_ineqs/misc/report.

///|
test "Formal_ineqs/misc/report loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/misc/report",
    () => @report.load(),
    deps=() => @m_taylor.load(),
  )
}
