// Kernel-safety and interface-verification test for Library/agm.

///|
test "Library/agm verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/agm")
  @agm.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/agm"),
    @agm.theory_interface,
  )
}
