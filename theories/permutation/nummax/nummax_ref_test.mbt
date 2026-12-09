// Kernel-safety and interface-verification test for Permutation/nummax.

///|
test "Permutation/nummax verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Permutation/nummax")
  @nummax.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Permutation/nummax"),
    @nummax.theory_interface,
  )
}
