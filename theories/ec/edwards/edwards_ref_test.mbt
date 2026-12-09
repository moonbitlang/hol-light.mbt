// Kernel-safety and interface-verification test for EC/edwards.

///|
test "EC/edwards verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/edwards")
  @edwards.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/edwards"),
    @edwards.theory_interface,
  )
}
