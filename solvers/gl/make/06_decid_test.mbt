// Kernel-safety and interface-verification test for GL/decid.

///|
test "GL/decid verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("GL/decid")
  @decid.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/decid"),
    @decid.theory_interface,
  )
}
