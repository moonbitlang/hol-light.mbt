// Kernel-safety and interface-verification test for Rqe/rqe_real.

///|
test "Rqe/rqe_real verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/rqe_real")
  @rqe_real.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/rqe_real"),
    @rqe_real.theory_interface,
  )
}
