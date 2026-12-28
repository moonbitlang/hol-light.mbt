// Kernel-safety and interface-verification test for Multivariate/lpspaces.

///|
test "Multivariate/lpspaces verifies checked-in interface" {
  @testkit.force_prove("Multivariate/lpspaces")
  @lpspaces.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/lpspaces"),
    @lpspaces.theory_interface,
  )
}
