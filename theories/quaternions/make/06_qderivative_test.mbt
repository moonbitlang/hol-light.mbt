// Kernel-safety and interface-verification test for Quaternions/qderivative.

///|
test "Quaternions/qderivative verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/qderivative")
  @qderivative.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/qderivative"),
    @qderivative.theory_interface,
  )
}
