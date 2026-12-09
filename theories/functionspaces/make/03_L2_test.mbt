// Kernel-safety and interface-verification test for Functionspaces/L2.

///|
test "Functionspaces/L2 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Functionspaces/L2")
  @L2.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Functionspaces/L2"),
    @L2.theory_interface,
  )
}
