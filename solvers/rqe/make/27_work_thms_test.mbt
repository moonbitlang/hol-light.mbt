// Kernel-safety and interface-verification test for Rqe/work_thms.

///|
test "Rqe/work_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/work_thms")
  @work_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/work_thms"),
    @work_thms.theory_interface,
  )
}
