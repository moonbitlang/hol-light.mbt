// Kernel-safety and interface-verification test for Autoformalization/planar_graph.

///|
test "Autoformalization/planar_graph verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Autoformalization/planar_graph")
  @planar_graph.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/planar_graph"),
    @planar_graph.theory_interface,
  )
}
