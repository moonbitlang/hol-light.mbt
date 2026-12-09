// Kernel-safety and interface-verification test for 100/subsequence.

///|
test "100/subsequence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/subsequence")
  @subsequence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/subsequence"),
    @subsequence.theory_interface,
  )
}
