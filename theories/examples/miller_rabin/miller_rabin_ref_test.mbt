// Kernel-safety and interface-verification test for Examples/miller_rabin.

///|
test "Examples/miller_rabin verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/miller_rabin")
  @miller_rabin.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/miller_rabin"),
    @miller_rabin.theory_interface,
  )
}
