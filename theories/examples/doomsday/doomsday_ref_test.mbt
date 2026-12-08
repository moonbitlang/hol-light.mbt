// Kernel-safety and interface-verification test for Examples/doomsday.

///|
test "Examples/doomsday verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/doomsday")
  @doomsday.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/doomsday"),
    @doomsday.theory_interface,
  )
}
