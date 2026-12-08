// Kernel-safety and interface-verification test for Multivariate/integration.

///|
test "Multivariate/integration verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/integration")
  @integration.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/integration"),
    @integration.theory_interface,
  )
}
