// Kernel-safety and interface-verification test for Multivariate/metric.

///|
test "Multivariate/metric verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/metric")
  @metric.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/metric"),
    @metric.theory_interface,
  )
}
