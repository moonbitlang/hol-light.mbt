// Kernel-safety and interface-verification test for EC/nistp521.

///|
test "EC/nistp521 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/nistp521")
  @nistp521.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/nistp521"),
    @nistp521.theory_interface,
  )
}
