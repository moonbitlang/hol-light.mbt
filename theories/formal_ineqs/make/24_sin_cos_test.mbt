// Kernel-safety and interface-verification test for Formal_ineqs/trig/sin_cos.

///|
test "Formal_ineqs/trig/sin_cos verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/sin_cos")
  @sin_cos.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/sin_cos"),
    @sin_cos.theory_interface,
  )
}
