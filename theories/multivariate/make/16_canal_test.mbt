// Kernel-safety and interface-verification test for Multivariate/canal.

///|
test "Multivariate/canal verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Multivariate/canal")
  @canal.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Multivariate/canal"),
    @canal.theory_interface,
  )
}
