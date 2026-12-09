// Kernel-safety and interface-verification test for Logic/canon.

///|
test "Logic/canon verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/canon")
  @logic_canon.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/canon"),
    @logic_canon.theory_interface,
  )
}
