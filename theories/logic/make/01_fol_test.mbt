// Kernel-safety and interface-verification test for Logic/fol.

///|
test "Logic/fol verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/fol")
  @fol.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/fol"),
    @fol.theory_interface,
  )
}
