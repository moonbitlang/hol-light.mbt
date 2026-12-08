// Kernel-safety and interface-verification test for Multivariate/flyspeck.

///|
test "Multivariate/flyspeck verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/flyspeck")
  @flyspeck.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/flyspeck"),
    @flyspeck.theory_interface,
  )
}
