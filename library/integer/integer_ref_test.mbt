// Kernel-safety and interface-verification test for Library/integer.

///|
test "Library/integer verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/integer")
  @integer.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/integer"),
    @integer.theory_interface,
  )
}
