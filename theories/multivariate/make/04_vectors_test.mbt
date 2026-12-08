// Kernel-safety and interface-verification test for Multivariate/vectors.

///|
test "Multivariate/vectors verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/vectors")
  @vectors.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/vectors"),
    @vectors.theory_interface,
  )
}
