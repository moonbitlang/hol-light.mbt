// Kernel-safety and interface-verification test for Functionspaces/cfunspace.

///|
test "Functionspaces/cfunspace verifies checked-in interface" {
  @testkit.force_prove("Functionspaces/cfunspace")
  @cfunspace.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Functionspaces/cfunspace"),
    @cfunspace.theory_interface,
  )
}
