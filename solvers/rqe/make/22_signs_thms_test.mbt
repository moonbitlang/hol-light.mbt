// Kernel-safety and interface-verification test for Rqe/signs_thms.

///|
test "Rqe/signs_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/signs_thms")
  @signs_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/signs_thms"),
    @signs_thms.theory_interface,
  )
}
