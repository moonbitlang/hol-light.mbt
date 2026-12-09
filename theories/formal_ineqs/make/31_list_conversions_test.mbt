// Kernel-safety and interface-verification test for Formal_ineqs/list/list_conversions.

///|
test "Formal_ineqs/list/list_conversions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/list/list_conversions")
  @list_conversions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/list/list_conversions"),
    @list_conversions.theory_interface,
  )
}
