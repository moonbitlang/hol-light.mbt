// Kernel-safety and interface-verification test for Quaternions/qcalc.

///|
test "Quaternions/qcalc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/qcalc")
  @qcalc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/qcalc"),
    @qcalc.theory_interface,
  )
}
