// Kernel-safety and interface-verification test for Probability/independence.

///|
test "Probability/independence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/independence")
  @independence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/independence"),
    @independence.theory_interface,
  )
}
