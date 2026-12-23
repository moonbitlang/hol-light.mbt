// Kernel-safety and interface-verification test for Autoformalization/three_squares.

///|
test "Autoformalization/three_squares verifies checked-in interface" {
  @testkit.force_prove("Autoformalization/three_squares")
  @three_squares.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/three_squares"),
    @three_squares.theory_interface,
  )
}
