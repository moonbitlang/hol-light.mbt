// Kernel-safety and interface-verification test for GL/modal.

///|
test "GL/modal verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("GL/modal")
  @modal.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/modal"),
    @modal.theory_interface,
  )
}
