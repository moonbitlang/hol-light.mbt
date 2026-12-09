// Kernel-safety and interface-verification test for Logic/skolem.

///|
test "Logic/skolem verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/skolem")
  @skolem.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/skolem"),
    @skolem.theory_interface,
  )
}
