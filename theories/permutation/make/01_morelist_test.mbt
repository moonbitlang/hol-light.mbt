// Kernel-safety and interface-verification test for Permutation/morelist.

///|
test "Permutation/morelist verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Permutation/morelist")
  @morelist.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Permutation/morelist"),
    @morelist.theory_interface,
  )
}
