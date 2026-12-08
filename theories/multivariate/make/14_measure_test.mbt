// Kernel-safety and interface-verification test for Multivariate/measure.

///|
test "Multivariate/measure verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/measure")
  @measure.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/measure"),
    @measure.theory_interface,
  )
}
