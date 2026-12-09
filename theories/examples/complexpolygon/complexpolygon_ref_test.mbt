// Kernel-safety and interface-verification test for Examples/complexpolygon.

///|
test "Examples/complexpolygon verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/complexpolygon")
  @complexpolygon.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/complexpolygon"),
    @complexpolygon.theory_interface,
  )
}
