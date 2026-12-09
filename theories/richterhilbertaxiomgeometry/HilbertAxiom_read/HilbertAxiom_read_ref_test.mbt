// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/HilbertAxiom_read.

///|
test "RichterHilbertAxiomGeometry/HilbertAxiom_read verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/HilbertAxiom_read")
  @HilbertAxiom_read.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/HilbertAxiom_read"),
    @HilbertAxiom_read.theory_interface,
  )
}
