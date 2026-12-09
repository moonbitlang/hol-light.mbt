// Kernel-safety and interface-verification test for EC/formulary_jacobian.

///|
test "EC/formulary_jacobian verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/formulary_jacobian")
  @formulary_jacobian.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/formulary_jacobian"),
    @formulary_jacobian.theory_interface,
  )
}
