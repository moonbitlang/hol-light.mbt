// Kernel-safety and interface-verification test for 100/four_squares.

///|
test "100/four_squares verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/four_squares")
  @four_squares.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/four_squares"),
    @four_squares.theory_interface,
  )
}
