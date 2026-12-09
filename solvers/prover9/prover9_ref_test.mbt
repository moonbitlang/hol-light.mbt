// Kernel-safety and interface-verification test for Examples/prover9.

///|
test "Examples/prover9 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/prover9")
  @prover9.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/prover9"),
    @prover9.theory_interface,
  )
}
