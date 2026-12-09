// Kernel-safety and interface-verification test for Examples/multiwf.

///|
test "Examples/multiwf verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/multiwf")
  @multiwf.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/multiwf"),
    @multiwf.theory_interface,
  )
}
