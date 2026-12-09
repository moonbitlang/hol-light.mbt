// Kernel-safety and interface-verification test for Examples/schnirelmann.

///|
test "Examples/schnirelmann verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/schnirelmann")
  @schnirelmann.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/schnirelmann"),
    @schnirelmann.theory_interface,
  )
}
