// Kernel-safety and interface-verification test for Probability/distributions.

///|
test "Probability/distributions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/distributions")
  @distributions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/distributions"),
    @distributions.theory_interface,
  )
}
