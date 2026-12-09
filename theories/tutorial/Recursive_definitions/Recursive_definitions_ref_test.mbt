// Kernel-safety and interface-verification test for Tutorial/Recursive_definitions.

///|
test "Tutorial/Recursive_definitions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Recursive_definitions")
  @Recursive_definitions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Recursive_definitions"),
    @Recursive_definitions.theory_interface,
  )
}
