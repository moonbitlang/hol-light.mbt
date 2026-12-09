// Kernel-safety and interface-verification test for Formal_ineqs/lib/ssrfun.

///|
test "Formal_ineqs/lib/ssrfun verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/lib/ssrfun")
  @ssrfun.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/lib/ssrfun"),
    @ssrfun.theory_interface,
  )
}
