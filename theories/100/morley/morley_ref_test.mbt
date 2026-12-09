// Kernel-safety and interface-verification test for 100/morley.

///|
test "100/morley verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/morley")
  @morley.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/morley"),
    @morley.theory_interface,
  )
}
