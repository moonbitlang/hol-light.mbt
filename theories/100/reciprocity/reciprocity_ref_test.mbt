// Kernel-safety and interface-verification test for 100/reciprocity.

///|
test "100/reciprocity verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/reciprocity")
  @reciprocity.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/reciprocity"),
    @reciprocity.theory_interface,
  )
}
