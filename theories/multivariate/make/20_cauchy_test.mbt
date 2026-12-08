// Kernel-safety and interface-verification test for Multivariate/cauchy.

///|
test "Multivariate/cauchy verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/cauchy")
  @cauchy.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/cauchy"),
    @cauchy.theory_interface,
  )
}
