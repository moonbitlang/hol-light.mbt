// Kernel-safety and interface-verification test for Rqe/dedmatrix_thms.

///|
test "Rqe/dedmatrix_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/dedmatrix_thms")
  @dedmatrix_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/dedmatrix_thms"),
    @dedmatrix_thms.theory_interface,
  )
}
