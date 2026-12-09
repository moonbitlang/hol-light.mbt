// Kernel-safety and interface-verification test for Geometric_Algebra/quaternions.

///|
test "Geometric_Algebra/quaternions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Geometric_Algebra/quaternions")
  @quaternions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Geometric_Algebra/quaternions"),
    @quaternions.theory_interface,
  )
}
