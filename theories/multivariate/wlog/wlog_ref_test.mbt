// Kernel-safety and interface-verification test for Multivariate/wlog.

///|
test "Multivariate/wlog verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/wlog")
  @wlog.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/wlog"),
    @wlog.theory_interface,
  )
}
