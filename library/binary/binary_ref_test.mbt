// Kernel-safety and interface-verification test for Library/binary.

///|
test "Library/binary verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/binary")
  @binary.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/binary"),
    @binary.theory_interface,
  )
}
