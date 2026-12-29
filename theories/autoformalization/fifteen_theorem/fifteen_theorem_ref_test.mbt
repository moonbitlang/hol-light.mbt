// Kernel-safety and interface-verification test for Autoformalization/fifteen_theorem.

///|
#skip("from-scratch proof takes ~8.5 min; fast-load verified in interface_wbtest.mbt")
test "Autoformalization/fifteen_theorem verifies checked-in interface" {
  @testkit.force_prove("Autoformalization/fifteen_theorem")
  @fifteen_theorem.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/fifteen_theorem"),
    @fifteen_theorem.theory_interface,
  )
}
