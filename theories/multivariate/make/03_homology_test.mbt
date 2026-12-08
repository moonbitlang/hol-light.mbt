// Kernel-safety and interface-verification test for Multivariate/homology.

///|
test "Multivariate/homology verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/homology")
  @homology.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/homology"),
    @homology.theory_interface,
  )
}
