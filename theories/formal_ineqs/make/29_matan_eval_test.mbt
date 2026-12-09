// Kernel-safety and interface-verification test for Formal_ineqs/trig/matan_eval.

///|
test "Formal_ineqs/trig/matan_eval verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/matan_eval")
  @matan_eval.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/matan_eval"),
    @matan_eval.theory_interface,
  )
}
