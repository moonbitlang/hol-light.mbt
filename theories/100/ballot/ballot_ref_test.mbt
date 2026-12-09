// Kernel-safety and interface-verification test for 100/ballot.

///|
test "100/ballot verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/ballot")
  @ballot.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/ballot"),
    @ballot.theory_interface,
  )
}
