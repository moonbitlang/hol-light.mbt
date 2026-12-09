// Kernel-safety and interface-verification test for Formal_ineqs/taylor/theory/multivariate_taylor-compiled.

///|
test "Formal_ineqs/taylor/theory/multivariate_taylor-compiled verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/taylor/theory/multivariate_taylor-compiled")
  @multivariate_taylor_compiled.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/taylor/theory/multivariate_taylor-compiled"),
    @multivariate_taylor_compiled.theory_interface,
  )
}
