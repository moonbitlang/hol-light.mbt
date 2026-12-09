// Kernel-safety and interface-verification test for EC/x25519.

///|
test "EC/x25519 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/x25519")
  @x25519.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/x25519"),
    @x25519.theory_interface,
  )
}
