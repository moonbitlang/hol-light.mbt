// Kernel-safety and interface-verification test for Examples/sylvester_gallai.

///|
test "Examples/sylvester_gallai verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/sylvester_gallai")
  @sylvester_gallai.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/sylvester_gallai"),
    @sylvester_gallai.theory_interface,
  )
}
