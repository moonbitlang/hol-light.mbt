// Kernel-safety and interface-verification test for Multivariate/gamma.

///|
test "Multivariate/gamma verifies checked-in interface" {
  @testkit.force_prove("Multivariate/gamma")
  @gamma.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/gamma"),
    @gamma.theory_interface,
  )
}
