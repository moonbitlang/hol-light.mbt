// Kernel-safety and interface-verification test for Formal_ineqs/lib/ssrnat.

///|
test "Formal_ineqs/lib/ssrnat verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/lib/ssrnat")
  @ssrnat.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/lib/ssrnat"),
    @ssrnat.theory_interface,
  )
}
