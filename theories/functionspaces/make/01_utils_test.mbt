// Kernel-safety and interface-verification test for Functionspaces/utils.

///|
test "Functionspaces/utils verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Functionspaces/utils")
  @utils.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Functionspaces/utils"),
    @utils.theory_interface,
  )
}
