// Kernel-safety and interface-verification test for EC/ccsm2.

///|
test "EC/ccsm2 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/ccsm2")
  @ccsm2.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/ccsm2"),
    @ccsm2.theory_interface,
  )
}
