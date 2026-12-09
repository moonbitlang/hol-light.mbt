// Kernel-safety and interface-verification test for Permutation/permutation.

///|
test "Permutation/permutation verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Permutation/permutation")
  @permutation.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Permutation/permutation"),
    @permutation.theory_interface,
  )
}
