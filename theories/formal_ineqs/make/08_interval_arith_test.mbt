// Kernel-safety and interface-verification test for Formal_ineqs/arith/interval_arith.

///|
test "Formal_ineqs/arith/interval_arith verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/arith/interval_arith")
  @interval_arith.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/arith/interval_arith"),
    @interval_arith.theory_interface,
  )
}
