// Kernel-safety and interface-verification test for Formal_ineqs/trig/exp_log.

///|
test "Formal_ineqs/trig/exp_log verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/exp_log")
  @exp_log.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/exp_log"),
    @exp_log.theory_interface,
  )
}
