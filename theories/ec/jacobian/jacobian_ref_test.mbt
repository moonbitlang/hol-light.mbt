// Kernel-safety and interface-verification test for EC/jacobian.

///|
test "EC/jacobian verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/jacobian")
  @jacobian.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/jacobian"),
    @jacobian.theory_interface,
  )
}
