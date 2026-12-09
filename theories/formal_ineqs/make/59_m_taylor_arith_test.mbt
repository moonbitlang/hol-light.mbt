// Kernel-safety and interface-verification test for Formal_ineqs/taylor/m_taylor_arith.

///|
test "Formal_ineqs/taylor/m_taylor_arith verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/taylor/m_taylor_arith")
  @m_taylor_arith.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/taylor/m_taylor_arith"),
    @m_taylor_arith.theory_interface,
  )
}
