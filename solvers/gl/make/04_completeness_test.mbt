// Kernel-safety and interface-verification test for GL/completeness.

///|
test "GL/completeness verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("GL/completeness")
  @completeness.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/completeness"),
    @completeness.theory_interface,
  )
}
