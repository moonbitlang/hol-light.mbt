// Kernel-safety and interface-verification test for GL/gl.

///|
test "GL/gl verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("GL/gl")
  @gl.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/gl"),
    @gl.theory_interface,
  )
}
