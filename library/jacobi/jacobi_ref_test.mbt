// Kernel-safety and interface-verification test for Library/jacobi.

///|
test "Library/jacobi verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/jacobi")
  @jacobi.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/jacobi"),
    @jacobi.theory_interface,
  )
}
