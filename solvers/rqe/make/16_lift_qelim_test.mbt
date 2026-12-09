// Kernel-safety and interface-verification test for Rqe/lift_qelim.

///|
test "Rqe/lift_qelim verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/lift_qelim")
  @lift_qelim.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/lift_qelim"),
    @lift_qelim.theory_interface,
  )
}
