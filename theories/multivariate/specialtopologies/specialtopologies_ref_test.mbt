// Kernel-safety and interface-verification test for Multivariate/specialtopologies.

///|
test "Multivariate/specialtopologies verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/specialtopologies")
  @specialtopologies.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/specialtopologies"),
    @specialtopologies.theory_interface,
  )
}
