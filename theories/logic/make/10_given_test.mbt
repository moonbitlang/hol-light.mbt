// Kernel-safety and interface-verification test for Logic/given.

///|
test "Logic/given verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/given")
  @given.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/given"),
    @given.theory_interface,
  )
}
