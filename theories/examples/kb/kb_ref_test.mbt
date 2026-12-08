// Kernel-safety and interface-verification test for Examples/kb.

///|
test "Examples/kb verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/kb")
  @kb.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/kb"),
    @kb.theory_interface,
  )
}
