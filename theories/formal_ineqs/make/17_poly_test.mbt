// Kernel-safety and interface-verification test for Formal_ineqs/trig/poly.

///|
test "Formal_ineqs/trig/poly verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/poly")
  @poly.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/poly"),
    @poly.theory_interface,
  )
}
