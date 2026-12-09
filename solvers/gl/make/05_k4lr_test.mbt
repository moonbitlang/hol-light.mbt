// Kernel-safety and interface-verification test for GL/k4lr.

///|
test "GL/k4lr verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("GL/k4lr")
  @k4lr.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("GL/k4lr"),
    @k4lr.theory_interface,
  )
}
