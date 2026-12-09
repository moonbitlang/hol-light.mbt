// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read.

///|
test "RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read")
  @TarskiAxiomGeometry_read.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read"),
    @TarskiAxiomGeometry_read.theory_interface,
  )
}
