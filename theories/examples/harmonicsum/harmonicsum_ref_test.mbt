// Kernel-safety and interface-verification test for Examples/harmonicsum.

///|
test "Examples/harmonicsum verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/harmonicsum")
  @harmonicsum.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/harmonicsum"),
    @harmonicsum.theory_interface,
  )
}
