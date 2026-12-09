// Kernel-safety and interface-verification test for Tutorial/Number_theory.

///|
test "Tutorial/Number_theory verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Number_theory")
  @Number_theory.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Number_theory"),
    @Number_theory.theory_interface,
  )
}
