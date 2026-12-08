// Kernel-safety and interface-verification test for Examples/vitali.

///|
test "Examples/vitali verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/vitali")
  @vitali.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/vitali"),
    @vitali.theory_interface,
  )
}
