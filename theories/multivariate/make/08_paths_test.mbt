// Kernel-safety and interface-verification test for Multivariate/paths.

///|
test "Multivariate/paths verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/paths")
  @paths.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/paths"),
    @paths.theory_interface,
  )
}
