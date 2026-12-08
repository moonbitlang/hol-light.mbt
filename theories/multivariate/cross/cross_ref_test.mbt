// Kernel-safety and interface-verification test for Multivariate/cross.

///|
test "Multivariate/cross verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/cross")
  @cross.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/cross"),
    @cross.theory_interface,
  )
}
