// Kernel-safety and interface-verification test for Library/multiplicative.

///|
test "Library/multiplicative verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/multiplicative")
  @multiplicative.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/multiplicative"),
    @multiplicative.theory_interface,
  )
}
