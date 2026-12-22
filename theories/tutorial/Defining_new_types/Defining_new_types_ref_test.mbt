// Kernel-safety and interface-verification test for Tutorial/Defining_new_types.

///|
test "Tutorial/Defining_new_types verifies checked-in interface" {
  @testkit.force_prove("Tutorial/Defining_new_types")
  @Defining_new_types.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Defining_new_types"),
    @Defining_new_types.theory_interface,
  )
}
