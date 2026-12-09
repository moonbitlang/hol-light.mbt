// Kernel-safety and interface-verification test for Examples/combin.

///|
test "Examples/combin verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/combin")
  @combin.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/combin"),
    @combin.theory_interface,
  )
}
