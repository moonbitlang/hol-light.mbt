// Kernel-safety and interface-verification test for Examples/mccarthy.

///|
test "Examples/mccarthy verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/mccarthy")
  @mccarthy.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/mccarthy"),
    @mccarthy.theory_interface,
  )
}
