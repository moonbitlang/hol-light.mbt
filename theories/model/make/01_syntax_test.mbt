// Kernel-safety and interface-verification test for Model/syntax.

///|
test "Model/syntax verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Model/syntax")
  @syntax.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Model/syntax"),
    @syntax.theory_interface,
  )
}
