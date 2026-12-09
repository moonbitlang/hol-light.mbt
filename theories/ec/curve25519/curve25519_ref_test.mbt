// Kernel-safety and interface-verification test for EC/curve25519.

///|
test "EC/curve25519 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/curve25519")
  @curve25519.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/curve25519"),
    @curve25519.theory_interface,
  )
}
