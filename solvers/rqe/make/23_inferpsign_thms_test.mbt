// Kernel-safety and interface-verification test for Rqe/inferpsign_thms.

///|
test "Rqe/inferpsign_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/inferpsign_thms")
  @inferpsign_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/inferpsign_thms"),
    @inferpsign_thms.theory_interface,
  )
}
