// Kernel-safety and interface-verification test for Library/isum.

///|
test "Library/isum verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/isum")
  @isum.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/isum"),
    @isum.theory_interface,
  )
}
