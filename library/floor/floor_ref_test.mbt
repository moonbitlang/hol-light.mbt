// Kernel-safety and interface-verification test for Library/floor.

///|
test "Library/floor verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/floor")
  @floor.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/floor"),
    @floor.theory_interface,
  )
}
