// Kernel-safety and interface-verification test for Divstep/hull_light.

///|
test "Divstep/hull_light verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Divstep/hull_light")
  @hull_light.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Divstep/hull_light"),
    @hull_light.theory_interface,
  )
}
