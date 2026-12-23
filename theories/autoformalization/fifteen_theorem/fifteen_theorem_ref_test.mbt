// Kernel-safety and interface-verification test for Autoformalization/fifteen_theorem.

///|
test "Autoformalization/fifteen_theorem verifies checked-in interface" {
  @testkit.force_prove("Autoformalization/fifteen_theorem")
  @fifteen_theorem.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/fifteen_theorem"),
    @fifteen_theorem.theory_interface,
  )
}
