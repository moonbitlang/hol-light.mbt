// Kernel-safety and interface-verification test for Probability/expectation.

///|
test "Probability/expectation verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/expectation")
  @expectation.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/expectation"),
    @expectation.theory_interface,
  )
}
