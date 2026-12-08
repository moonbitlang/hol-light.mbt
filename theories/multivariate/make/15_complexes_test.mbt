// Kernel-safety and interface-verification test for Multivariate/complexes.

///|
test "Multivariate/complexes verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/complexes")
  @complexes.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/complexes"),
    @complexes.theory_interface,
  )
}
