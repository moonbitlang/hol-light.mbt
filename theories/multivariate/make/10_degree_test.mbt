// Kernel-safety and interface-verification test for Multivariate/degree.

///|
test "Multivariate/degree verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/degree")
  @degree.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/degree"),
    @degree.theory_interface,
  )
}
