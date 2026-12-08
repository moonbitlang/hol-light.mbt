// Kernel-safety and interface-verification test for Library/primitive.

///|
test "Library/primitive verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/primitive")
  @primitive.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/primitive"),
    @primitive.theory_interface,
  )
}
