// Kernel-safety and interface-verification test for EC/edwards448.

///|
#skip("from-scratch proof takes ~16 min; fast-load verified in interface_wbtest.mbt")
test "EC/edwards448 verifies checked-in interface" {
  @testkit.force_prove("EC/edwards448")
  @edwards448.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/edwards448"),
    @edwards448.theory_interface,
  )
}
