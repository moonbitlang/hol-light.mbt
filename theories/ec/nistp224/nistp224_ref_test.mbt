// Kernel-safety and interface-verification test for EC/nistp224.

///|
test "EC/nistp224 verifies checked-in interface" {
  @testkit.force_prove("EC/nistp224")
  @nistp224.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/nistp224"),
    @nistp224.theory_interface,
  )
}
