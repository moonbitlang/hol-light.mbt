// Kernel-safety and interface-verification test for Logic/support.

///|
test "Logic/support verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Logic/support")
  @support.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Logic/support"),
    @support.theory_interface,
  )
}
