// Kernel-safety and interface-verification test for 100/circle.

///|
test "100/circle verifies checked-in interface" {
  @testkit.force_prove("100/circle")
  @circle.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/circle"),
    @circle.theory_interface,
  )
}
