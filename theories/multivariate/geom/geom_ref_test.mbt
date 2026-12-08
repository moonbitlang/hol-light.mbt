// Kernel-safety and interface-verification test for Multivariate/geom.

///|
test "Multivariate/geom verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/geom")
  @geom.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/geom"),
    @geom.theory_interface,
  )
}
