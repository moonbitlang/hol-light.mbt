// Kernel-safety and interface-verification test for Examples/bondy.

///|
test "Examples/bondy verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/bondy")
  @bondy.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/bondy"),
    @bondy.theory_interface,
  )
}
