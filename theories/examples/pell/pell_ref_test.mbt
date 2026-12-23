// Kernel-safety and interface-verification test for Examples/pell.

///|
test "Examples/pell verifies checked-in interface" {
  @testkit.force_prove("Examples/pell")
  @pell.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/pell"),
    @pell.theory_interface,
  )
}
