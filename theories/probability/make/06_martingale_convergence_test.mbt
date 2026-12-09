// Kernel-safety and interface-verification test for Probability/martingale_convergence.

///|
test "Probability/martingale_convergence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/martingale_convergence")
  @martingale_convergence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/martingale_convergence"),
    @martingale_convergence.theory_interface,
  )
}
