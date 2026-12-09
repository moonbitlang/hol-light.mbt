// Kernel-safety and interface-verification test for Divstep/divstep.

///|
test "Divstep/divstep verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Divstep/divstep")
  @divstep.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Divstep/divstep"),
    @divstep.theory_interface,
  )
}
