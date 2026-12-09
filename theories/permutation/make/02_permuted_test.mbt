// Kernel-safety and interface-verification test for Permutation/permuted.

///|
test "Permutation/permuted verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Permutation/permuted")
  @permuted.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Permutation/permuted"),
    @permuted.theory_interface,
  )
}
