// Kernel-safety and interface-verification test for Rqe/testform_thms.

///|
test "Rqe/testform_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/testform_thms")
  @testform_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/testform_thms"),
    @testform_thms.theory_interface,
  )
}
