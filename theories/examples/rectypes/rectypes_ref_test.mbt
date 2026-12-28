// Kernel-safety and interface-verification test for Examples/rectypes.

///|
test "Examples/rectypes verifies checked-in interface" {
  @testkit.force_prove("Examples/rectypes")
  @rectypes.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/rectypes"),
    @rectypes.theory_interface,
  )
}
