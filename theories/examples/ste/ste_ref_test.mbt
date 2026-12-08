// Kernel-safety and interface-verification test for Examples/ste.

///|
test "Examples/ste verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/ste")
  @ste.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/ste"),
    @ste.theory_interface,
  )
}
