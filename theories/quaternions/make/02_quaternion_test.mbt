// Kernel-safety and interface-verification test for Quaternions/quaternion.

///|
test "Quaternions/quaternion verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/quaternion")
  @quaternion.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/quaternion"),
    @quaternion.theory_interface,
  )
}
