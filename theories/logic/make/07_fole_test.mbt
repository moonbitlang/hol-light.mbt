// Kernel-safety and interface-verification test for Logic/fole.

///|
test "Logic/fole verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/fole")
  @fole.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/fole"),
    @fole.theory_interface,
  )
}
