// Kernel-safety and interface-verification test for Divstep/idivstep.

///|
test "Divstep/idivstep verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Divstep/idivstep")
  @idivstep.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Divstep/idivstep"),
    @idivstep.theory_interface,
  )
}
