// Kernel-safety and interface-verification test for 100/feuerbach.

///|
test "100/feuerbach verifies checked-in interface" {
  @testkit.force_prove("100/feuerbach")
  @feuerbach.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/feuerbach"),
    @feuerbach.theory_interface,
  )
}
