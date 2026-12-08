// Kernel-safety and interface-verification test for Autoformalization/sarkovskii.

///|
test "Autoformalization/sarkovskii verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Autoformalization/sarkovskii")
  @sarkovskii.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/sarkovskii"),
    @sarkovskii.theory_interface,
  )
}
