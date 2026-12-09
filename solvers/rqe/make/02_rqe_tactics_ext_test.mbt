// Kernel-safety and interface-verification test for Rqe/rqe_tactics_ext.

///|
test "Rqe/rqe_tactics_ext verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/rqe_tactics_ext")
  @rqe_tactics_ext.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/rqe_tactics_ext"),
    @rqe_tactics_ext.theory_interface,
  )
}
