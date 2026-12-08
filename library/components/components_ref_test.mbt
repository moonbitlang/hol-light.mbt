// Kernel-safety and interface-verification test for Library/components.

///|
test "Library/components verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/components")
  @components.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/components"),
    @components.theory_interface,
  )
}
