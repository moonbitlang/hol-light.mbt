// Kernel-safety and interface-verification test for 100/thales.

///|
test "100/thales verifies checked-in interface" {
  @testkit.force_prove("100/thales")
  @thales.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/thales"),
    @thales.theory_interface,
  )
}
