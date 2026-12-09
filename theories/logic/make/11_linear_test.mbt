// Kernel-safety and interface-verification test for Logic/linear.

///|
test "Logic/linear verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/linear")
  @linear.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/linear"),
    @linear.theory_interface,
  )
}
