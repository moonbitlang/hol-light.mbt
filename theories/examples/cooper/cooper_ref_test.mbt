// Kernel-safety and interface-verification test for Examples/cooper.

///|
test "Examples/cooper verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/cooper")
  @cooper.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/cooper"),
    @cooper.theory_interface,
  )
}
