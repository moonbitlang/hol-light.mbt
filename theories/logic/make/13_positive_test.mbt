// Kernel-safety and interface-verification test for Logic/positive.

///|
test "Logic/positive verifies checked-in interface" {
  @testkit.force_prove("Logic/positive")
  @positive.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/positive"),
    @positive.theory_interface,
  )
}
