// Kernel-safety and interface-verification test for Examples/machin.

///|
test "Examples/machin verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/machin")
  @machin.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/machin"),
    @machin.theory_interface,
  )
}
