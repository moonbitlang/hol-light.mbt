// Kernel-safety and interface-verification test for EC/montwe.

///|
test "EC/montwe verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/montwe")
  @montwe.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/montwe"),
    @montwe.theory_interface,
  )
}
