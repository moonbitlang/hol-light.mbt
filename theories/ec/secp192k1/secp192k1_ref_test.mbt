// Kernel-safety and interface-verification test for EC/secp192k1.

///|
test "EC/secp192k1 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/secp192k1")
  @secp192k1.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/secp192k1"),
    @secp192k1.theory_interface,
  )
}
