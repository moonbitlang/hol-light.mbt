// Kernel-safety and interface-verification test for 100/two_squares.

///|
test "100/two_squares verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/two_squares")
  @two_squares.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/two_squares"),
    @two_squares.theory_interface,
  )
}
