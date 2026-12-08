// Kernel-safety and interface-verification test for Multivariate/cvectors.

///|
test "Multivariate/cvectors verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/cvectors")
  @cvectors.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/cvectors"),
    @cvectors.theory_interface,
  )
}
