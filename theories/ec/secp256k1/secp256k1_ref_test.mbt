// Kernel-safety and interface-verification test for EC/secp256k1.

///|
test "EC/secp256k1 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/secp256k1")
  @secp256k1.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/secp256k1"),
    @secp256k1.theory_interface,
  )
}
