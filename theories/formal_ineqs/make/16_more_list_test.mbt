// Kernel-safety and interface-verification test for Formal_ineqs/list/more_list.

///|
test "Formal_ineqs/list/more_list verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/list/more_list")
  @more_list.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/list/more_list"),
    @more_list.theory_interface,
  )
}
