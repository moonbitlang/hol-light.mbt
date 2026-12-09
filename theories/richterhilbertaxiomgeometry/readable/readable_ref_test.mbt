// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/readable.

///|
test "RichterHilbertAxiomGeometry/readable verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/readable")
  @readable.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/readable"),
    @readable.theory_interface,
  )
}
