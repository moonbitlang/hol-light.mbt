// Kernel-safety and interface-verification test for Library/pratt.

///|
test "Library/pratt verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/pratt")
  @pratt.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/pratt"),
    @pratt.theory_interface,
  )
}
