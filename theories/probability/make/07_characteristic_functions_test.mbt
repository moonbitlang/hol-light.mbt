// Kernel-safety and interface-verification test for Probability/characteristic_functions.

///|
test "Probability/characteristic_functions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/characteristic_functions")
  @characteristic_functions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/characteristic_functions"),
    @characteristic_functions.theory_interface,
  )
}
