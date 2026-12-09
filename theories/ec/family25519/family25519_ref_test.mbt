// Kernel-safety and interface-verification test for EC/family25519.

///|
test "EC/family25519 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/family25519")
  @family25519.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/family25519"),
    @family25519.theory_interface,
  )
}
