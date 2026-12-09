// Kernel-safety and interface-verification test for Formal_ineqs/arith/float_theory.

///|
test "Formal_ineqs/arith/float_theory verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/arith/float_theory")
  @float_theory.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/arith/float_theory"),
    @float_theory.theory_interface,
  )
}
