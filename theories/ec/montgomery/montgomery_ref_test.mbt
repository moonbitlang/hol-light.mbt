// Kernel-safety and interface-verification test for EC/montgomery.

///|
test "EC/montgomery verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/montgomery")
  @montgomery.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/montgomery"),
    @montgomery.theory_interface,
  )
}
