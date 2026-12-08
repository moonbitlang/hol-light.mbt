// Kernel-safety and interface-verification test for Multivariate/determinants.

///|
test "Multivariate/determinants verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/determinants")
  @determinants.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/determinants"),
    @determinants.theory_interface,
  )
}
