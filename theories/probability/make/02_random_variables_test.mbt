// Kernel-safety and interface-verification test for Probability/random_variables.

///|
test "Probability/random_variables verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/random_variables")
  @random_variables.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/random_variables"),
    @random_variables.theory_interface,
  )
}
