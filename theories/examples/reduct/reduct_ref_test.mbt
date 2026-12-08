// Kernel-safety and interface-verification test for Examples/reduct.

///|
test "Examples/reduct verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/reduct")
  @reduct.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/reduct"),
    @reduct.theory_interface,
  )
}
