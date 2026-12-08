// Kernel-safety and interface-verification test for Library/iter.

///|
test "Library/iter verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/iter")
  @iter.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/iter"),
    @iter.theory_interface,
  )
}
