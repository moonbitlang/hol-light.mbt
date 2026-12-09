// Kernel-safety and interface-verification test for Logic/fol_prop.

///|
test "Logic/fol_prop verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/fol_prop")
  @fol_prop.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/fol_prop"),
    @fol_prop.theory_interface,
  )
}
