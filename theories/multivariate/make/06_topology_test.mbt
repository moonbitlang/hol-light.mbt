// Kernel-safety and interface-verification test for Multivariate/topology.

///|
test "Multivariate/topology verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/topology")
  @topology.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/topology"),
    @topology.theory_interface,
  )
}
