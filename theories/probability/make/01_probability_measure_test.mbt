// Kernel-safety and interface-verification test for Probability/measure.

///|
test "Probability/measure verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/measure")
  @probability_measure.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/measure"),
    @probability_measure.theory_interface,
  )
}
