// Kernel-safety and interface-verification test for EC/edwards25519.

///|
test "EC/edwards25519 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/edwards25519")
  @edwards25519.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/edwards25519"),
    @edwards25519.theory_interface,
  )
}
