// Kernel-safety and interface-verification test for 100/pnt.

///|
test "100/pnt verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/pnt")
  @pnt.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/pnt"),
    @pnt.theory_interface,
  )
}
