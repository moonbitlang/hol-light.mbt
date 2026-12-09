// Kernel-safety and interface-verification test for 100/piseries.

///|
test "100/piseries verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/piseries")
  @piseries.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/piseries"),
    @piseries.theory_interface,
  )
}
