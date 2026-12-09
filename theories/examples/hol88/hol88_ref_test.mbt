// Kernel-safety and interface-verification test for Examples/hol88.

///|
test "Examples/hol88 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/hol88")
  @hol88.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/hol88"),
    @hol88.theory_interface,
  )
}
