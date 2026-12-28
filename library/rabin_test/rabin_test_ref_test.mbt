// Kernel-safety and interface-verification test for Library/rabin_test.

///|
test "Library/rabin_test verifies checked-in interface" {
  @testkit.force_prove("Library/rabin_test")
  @rabin_test.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/rabin_test"),
    @rabin_test.theory_interface,
  )
}
