// Kernel-safety and interface-verification test for Formal_ineqs/trig/atn.

///|
test "Formal_ineqs/trig/atn verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/atn")
  @atn.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/atn"),
    @atn.theory_interface,
  )
}
