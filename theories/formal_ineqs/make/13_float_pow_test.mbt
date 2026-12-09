// Kernel-safety and interface-verification test for Formal_ineqs/arith/float_pow.

///|
test "Formal_ineqs/arith/float_pow verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/arith/float_pow")
  @float_pow.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/arith/float_pow"),
    @float_pow.theory_interface,
  )
}
