// Kernel-safety and interface-verification test for Rqe/rqe_num.

///|
test "Rqe/rqe_num verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/rqe_num")
  @rqe_num.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/rqe_num"),
    @rqe_num.theory_interface,
  )
}
