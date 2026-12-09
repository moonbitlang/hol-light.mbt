// Kernel-safety and interface-verification test for Logic/lpo.

///|
test "Logic/lpo verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/lpo")
  @lpo.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/lpo"),
    @lpo.theory_interface,
  )
}
