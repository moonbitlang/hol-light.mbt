// Kernel-safety and interface-verification test for Jordan/metric_spaces.

///|
test "Jordan/metric_spaces verifies checked-in interface" {
  @testkit.force_prove("Jordan/metric_spaces")
  @metric_spaces.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/metric_spaces"),
    @metric_spaces.theory_interface,
  )
}
