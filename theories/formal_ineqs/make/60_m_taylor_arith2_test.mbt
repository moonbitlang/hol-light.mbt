// Load-safety test for Formal_ineqs/taylor/m_taylor_arith2.

///|
test "Formal_ineqs/taylor/m_taylor_arith2 loads safely with no new declarations" {
  @testkit.assert_load_no_decls(
    "Formal_ineqs/taylor/m_taylor_arith2",
    () => @m_taylor_arith2.load(),
    deps=() => @m_taylor_arith.load(),
  )
}
