// Kernel-safety and interface-verification test for Rqe/rqe_list.

///|
test "Rqe/rqe_list verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/rqe_list")
  @rqe_list.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/rqe_list"),
    @rqe_list.theory_interface,
  )
}
