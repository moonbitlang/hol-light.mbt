// Kernel-safety and interface-verification test for Permutation/qsort.

///|
test "Permutation/qsort verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Permutation/qsort")
  @qsort.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Permutation/qsort"),
    @qsort.theory_interface,
  )
}
