// Kernel-safety and interface-verification test for 100/stirling.

///|
test "100/stirling verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/stirling")
  @stirling.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/stirling"),
    @stirling.theory_interface,
  )
}
