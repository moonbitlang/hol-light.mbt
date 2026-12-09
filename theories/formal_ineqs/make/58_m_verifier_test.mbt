// Kernel-safety and interface-verification test for Formal_ineqs/verifier/m_verifier.

///|
test "Formal_ineqs/verifier/m_verifier verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/verifier/m_verifier")
  @m_verifier.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/verifier/m_verifier"),
    @m_verifier.theory_interface,
  )
}
