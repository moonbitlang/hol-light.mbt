// Kernel-safety and interface-verification test for Rqe/matinsert_thms.

///|
test "Rqe/matinsert_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/matinsert_thms")
  @matinsert_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/matinsert_thms"),
    @matinsert_thms.theory_interface,
  )
}
