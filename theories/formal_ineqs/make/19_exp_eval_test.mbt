// Kernel-safety and interface-verification test for Formal_ineqs/trig/exp_eval.

///|
test "Formal_ineqs/trig/exp_eval verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/exp_eval")
  @exp_eval.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/exp_eval"),
    @exp_eval.theory_interface,
  )
}
