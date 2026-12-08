// Kernel-safety and interface-verification test for Multivariate/wlog_examples.

///|
test "Multivariate/wlog_examples verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/wlog_examples")
  @wlog_examples.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/wlog_examples"),
    @wlog_examples.theory_interface,
  )
}
