// Kernel-safety and interface-verification test for 100/combinations.

///|
test "100/combinations verifies checked-in interface" {
  @testkit.force_prove("100/combinations")
  @combinations.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/combinations"),
    @combinations.theory_interface,
  )
}
