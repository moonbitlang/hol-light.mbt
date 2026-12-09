// Kernel-safety and interface-verification test for EC/weierstrass.

///|
test "EC/weierstrass verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/weierstrass")
  @weierstrass.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/weierstrass"),
    @weierstrass.theory_interface,
  )
}
