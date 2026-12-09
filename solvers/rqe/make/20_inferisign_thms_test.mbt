// Kernel-safety and interface-verification test for Rqe/inferisign_thms.

///|
test "Rqe/inferisign_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/inferisign_thms")
  @inferisign_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/inferisign_thms"),
    @inferisign_thms.theory_interface,
  )
}
