// Kernel-safety and interface-verification test for Quaternions/qnormalizer.

///|
test "Quaternions/qnormalizer verifies checked-in interface" {
  @testkit.force_prove("Quaternions/qnormalizer")
  @qnormalizer.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/qnormalizer"),
    @qnormalizer.theory_interface,
  )
}
