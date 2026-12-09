// Kernel-safety and interface-verification test for Model/modelset.

///|
test "Model/modelset verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Model/modelset")
  @modelset.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Model/modelset"),
    @modelset.theory_interface,
  )
}
