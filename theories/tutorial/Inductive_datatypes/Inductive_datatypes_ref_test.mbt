// Kernel-safety and interface-verification test for Tutorial/Inductive_datatypes.

///|
test "Tutorial/Inductive_datatypes verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Inductive_datatypes")
  @Inductive_datatypes.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Inductive_datatypes"),
    @Inductive_datatypes.theory_interface,
  )
}
