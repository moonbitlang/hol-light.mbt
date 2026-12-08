// Kernel-safety and interface-verification test for Multivariate/realanalysis.

///|
test "Multivariate/realanalysis verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/realanalysis")
  @realanalysis.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/realanalysis"),
    @realanalysis.theory_interface,
  )
}
