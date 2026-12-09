// Kernel-safety and interface-verification test for 100/arithmetic_geometric_mean.

///|
test "100/arithmetic_geometric_mean verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/arithmetic_geometric_mean")
  @arithmetic_geometric_mean.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/arithmetic_geometric_mean"),
    @arithmetic_geometric_mean.theory_interface,
  )
}
