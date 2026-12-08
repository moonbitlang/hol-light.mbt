// Kernel-safety and interface-verification test for Multivariate/moretop.

///|
test "Multivariate/moretop verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/moretop")
  @moretop.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/moretop"),
    @moretop.theory_interface,
  )
}
