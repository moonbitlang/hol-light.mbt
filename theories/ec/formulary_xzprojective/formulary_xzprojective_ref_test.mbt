// Kernel-safety and interface-verification test for EC/formulary_xzprojective.

///|
test "EC/formulary_xzprojective verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/formulary_xzprojective")
  @formulary_xzprojective.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/formulary_xzprojective"),
    @formulary_xzprojective.theory_interface,
  )
}
