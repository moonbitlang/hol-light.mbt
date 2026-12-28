// Kernel-safety and interface-verification test for GL/misc.

///|
test "GL/misc verifies checked-in interface" {
  @testkit.force_prove("GL/misc")
  @misc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/misc"),
    @misc.theory_interface,
  )
}
