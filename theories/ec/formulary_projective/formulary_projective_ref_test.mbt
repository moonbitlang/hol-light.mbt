// Kernel-safety and interface-verification test for EC/formulary_projective.

///|
test "EC/formulary_projective verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/formulary_projective")
  @formulary_projective.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/formulary_projective"),
    @formulary_projective.theory_interface,
  )
}
