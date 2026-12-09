// Kernel-safety and interface-verification test for 100/isoperimetric.

///|
test "100/isoperimetric verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/isoperimetric")
  @isoperimetric.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/isoperimetric"),
    @isoperimetric.theory_interface,
  )
}
