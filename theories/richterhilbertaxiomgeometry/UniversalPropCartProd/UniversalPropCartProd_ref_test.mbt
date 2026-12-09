// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/UniversalPropCartProd.

///|
test "RichterHilbertAxiomGeometry/UniversalPropCartProd verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/UniversalPropCartProd")
  @UniversalPropCartProd.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/UniversalPropCartProd"),
    @UniversalPropCartProd.theory_interface,
  )
}
