// Kernel-safety and interface-verification test for EC/misc.

///|
test "EC/misc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/misc")
  @misc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/misc"),
    @misc.theory_interface,
  )
}
