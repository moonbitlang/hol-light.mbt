// Kernel-safety and interface-verification test for Divstep/divstep_bounds.

///|
test "Divstep/divstep_bounds verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Divstep/divstep_bounds")
  @divstep_bounds.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Divstep/divstep_bounds"),
    @divstep_bounds.theory_interface,
  )
}
