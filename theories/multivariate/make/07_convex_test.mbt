// Kernel-safety and interface-verification test for Multivariate/convex.

///|
test "Multivariate/convex verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/convex")
  @convex.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/convex"),
    @convex.theory_interface,
  )
}
