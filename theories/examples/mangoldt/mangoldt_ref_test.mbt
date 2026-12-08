// Kernel-safety and interface-verification test for Examples/mangoldt.

///|
test "Examples/mangoldt verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/mangoldt")
  @mangoldt.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/mangoldt"),
    @mangoldt.theory_interface,
  )
}
