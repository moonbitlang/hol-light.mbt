// Kernel-safety and interface-verification test for Multivariate/derivatives.

///|
test "Multivariate/derivatives verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/derivatives")
  @derivatives.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/derivatives"),
    @derivatives.theory_interface,
  )
}
