// Kernel-safety and interface-verification test for 100/lhopital.

///|
test "100/lhopital verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/lhopital")
  @lhopital.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/lhopital"),
    @lhopital.theory_interface,
  )
}
