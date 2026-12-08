// Kernel-safety and interface-verification test for Examples/apery.

///|
test "Examples/apery verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/apery")
  @apery.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/apery"),
    @apery.theory_interface,
  )
}
