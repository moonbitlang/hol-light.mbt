// Kernel-safety and interface-verification test for EC/nistp256.

///|
test "EC/nistp256 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/nistp256")
  @nistp256.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/nistp256"),
    @nistp256.theory_interface,
  )
}
