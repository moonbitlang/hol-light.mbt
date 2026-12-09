// Kernel-safety and interface-verification test for Tutorial/Wellfounded_induction.

///|
test "Tutorial/Wellfounded_induction verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Wellfounded_induction")
  @Wellfounded_induction.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Wellfounded_induction"),
    @Wellfounded_induction.theory_interface,
  )
}
