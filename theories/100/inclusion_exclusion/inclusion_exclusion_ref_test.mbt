// Kernel-safety and interface-verification test for 100/inclusion_exclusion.

///|
test "100/inclusion_exclusion verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/inclusion_exclusion")
  @inclusion_exclusion.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/inclusion_exclusion"),
    @inclusion_exclusion.theory_interface,
  )
}
