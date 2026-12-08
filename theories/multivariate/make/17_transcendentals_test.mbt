// Kernel-safety and interface-verification test for Multivariate/transcendentals.

///|
test "Multivariate/transcendentals verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/transcendentals")
  @transcendentals.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/transcendentals"),
    @transcendentals.theory_interface,
  )
}
