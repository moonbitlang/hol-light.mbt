// Kernel-safety and interface-verification test for Tutorial/Sets_and_functions.

///|
test "Tutorial/Sets_and_functions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Sets_and_functions")
  @Sets_and_functions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Sets_and_functions"),
    @Sets_and_functions.theory_interface,
  )
}
