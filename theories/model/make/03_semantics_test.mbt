// Kernel-safety and interface-verification test for Model/semantics.

///|
test "Model/semantics verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Model/semantics")
  @semantics.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Model/semantics"),
    @semantics.theory_interface,
  )
}
