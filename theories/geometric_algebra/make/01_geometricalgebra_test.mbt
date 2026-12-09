// Kernel-safety and interface-verification test for Geometric_Algebra/geometricalgebra.

///|
test "Geometric_Algebra/geometricalgebra verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Geometric_Algebra/geometricalgebra")
  @geometricalgebra.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Geometric_Algebra/geometricalgebra"),
    @geometricalgebra.theory_interface,
  )
}
