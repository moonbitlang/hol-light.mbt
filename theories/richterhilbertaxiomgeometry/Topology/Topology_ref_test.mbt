// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/Topology.

///|
test "RichterHilbertAxiomGeometry/Topology verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/Topology")
  @Topology.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/Topology"),
    @Topology.theory_interface,
  )
}
