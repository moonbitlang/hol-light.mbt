// Kernel-safety and interface-verification test for Tutorial/Inductive_definitions.

///|
test "Tutorial/Inductive_definitions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Inductive_definitions")
  @Inductive_definitions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Inductive_definitions"),
    @Inductive_definitions.theory_interface,
  )
}
