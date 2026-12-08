// Kernel-safety and interface-verification test for Multivariate/polytope.

///|
test "Multivariate/polytope verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/polytope")
  @polytope.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/polytope"),
    @polytope.theory_interface,
  )
}
