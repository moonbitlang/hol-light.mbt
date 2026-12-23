// Kernel-safety and interface-verification test for Probability/ergodic.

///|
test "Probability/ergodic verifies checked-in interface" {
  @testkit.force_prove("Probability/ergodic")
  @ergodic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/ergodic"),
    @ergodic.theory_interface,
  )
}
