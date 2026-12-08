// Kernel-safety and interface-verification test for Multivariate/misc.

///|
test "Multivariate/misc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/misc")
  @misc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/misc"),
    @misc.theory_interface,
  )
}
