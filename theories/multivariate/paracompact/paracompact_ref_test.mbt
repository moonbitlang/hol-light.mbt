// Kernel-safety and interface-verification test for Multivariate/paracompact.

///|
test "Multivariate/paracompact verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/paracompact")
  @paracompact.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/paracompact"),
    @paracompact.theory_interface,
  )
}
