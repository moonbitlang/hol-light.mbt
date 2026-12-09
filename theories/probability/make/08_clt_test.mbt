// Kernel-safety and interface-verification test for Probability/clt.

///|
test "Probability/clt verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Probability/clt")
  @clt.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Probability/clt"),
    @clt.theory_interface,
  )
}
