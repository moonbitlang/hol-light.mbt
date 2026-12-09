// Kernel-safety and interface-verification test for Formal_ineqs/arith/arith_num.

///|
test "Formal_ineqs/arith/arith_num verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/arith/arith_num")
  @arith_num.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/arith/arith_num"),
    @arith_num.theory_interface,
  )
}
