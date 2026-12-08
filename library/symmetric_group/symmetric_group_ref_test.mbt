// Kernel-safety and interface-verification test for Library/symmetric_group.

///|
test "Library/symmetric_group verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/symmetric_group")
  @symmetric_group.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/symmetric_group"),
    @symmetric_group.theory_interface,
  )
}
