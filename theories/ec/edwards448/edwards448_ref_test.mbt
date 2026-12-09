// Kernel-safety and interface-verification test for EC/edwards448.

///|
test "EC/edwards448 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/edwards448")
  @edwards448.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/edwards448"),
    @edwards448.theory_interface,
  )
}
