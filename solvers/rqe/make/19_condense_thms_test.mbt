// Kernel-safety and interface-verification test for Rqe/condense_thms.

///|
test "Rqe/condense_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/condense_thms")
  @condense_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/condense_thms"),
    @condense_thms.theory_interface,
  )
}
