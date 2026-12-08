// Kernel-safety and interface-verification test for Multivariate/clifford.

///|
test "Multivariate/clifford verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/clifford")
  @clifford.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/clifford"),
    @clifford.theory_interface,
  )
}
