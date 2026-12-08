// Kernel-safety and interface-verification test for Library/permutations.

///|
test "Library/permutations verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/permutations")
  @permutations.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/permutations"),
    @permutations.theory_interface,
  )
}
