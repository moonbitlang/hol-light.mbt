// Kernel-safety and interface-verification test for Probability/martingales.

///|
test "Probability/martingales verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/martingales")
  @martingales.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/martingales"),
    @martingales.theory_interface,
  )
}
