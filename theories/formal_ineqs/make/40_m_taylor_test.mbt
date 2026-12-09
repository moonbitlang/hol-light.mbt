// Kernel-safety and interface-verification test for Formal_ineqs/taylor/m_taylor.

///|
test "Formal_ineqs/taylor/m_taylor verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/taylor/m_taylor")
  @m_taylor.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/taylor/m_taylor"),
    @m_taylor.theory_interface,
  )
}
