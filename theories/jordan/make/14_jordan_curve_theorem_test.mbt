// Kernel-safety and interface-verification test for Jordan/jordan_curve_theorem.

///|
test "Jordan/jordan_curve_theorem verifies checked-in interface" {
  @testkit.force_prove("Jordan/jordan_curve_theorem")
  @jordan_curve_theorem.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/jordan_curve_theorem"),
    @jordan_curve_theorem.theory_interface,
  )
}
