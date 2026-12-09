// Kernel-safety and interface-verification test for EC/wei25519.

///|
test "EC/wei25519 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/wei25519")
  @wei25519.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/wei25519"),
    @wei25519.theory_interface,
  )
}
