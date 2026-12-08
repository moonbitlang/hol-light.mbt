// Kernel-safety and interface-verification test for Examples/padics.

///|
test "Examples/padics verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/padics")
  @padics.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/padics"),
    @padics.theory_interface,
  )
}
