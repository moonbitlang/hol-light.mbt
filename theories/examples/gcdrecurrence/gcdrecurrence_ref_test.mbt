// Kernel-safety and interface-verification test for Examples/gcdrecurrence.

///|
test "Examples/gcdrecurrence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/gcdrecurrence")
  @gcdrecurrence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/gcdrecurrence"),
    @gcdrecurrence.theory_interface,
  )
}
