// Kernel-safety and interface-verification test for Formal_ineqs/arith/more_float.

///|
test "Formal_ineqs/arith/more_float verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/arith/more_float")
  @more_float.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/arith/more_float"),
    @more_float.theory_interface,
  )
}
