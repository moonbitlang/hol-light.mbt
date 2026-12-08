// Kernel-safety and interface-verification test for Multivariate/tarski.

///|
test "Multivariate/tarski verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/tarski")
  @tarski.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/tarski"),
    @tarski.theory_interface,
  )
}
