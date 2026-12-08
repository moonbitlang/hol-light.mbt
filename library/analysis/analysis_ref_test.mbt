// Kernel-safety and interface-verification test for Library/analysis.

///|
test "Library/analysis verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/analysis")
  @analysis.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/analysis"),
    @analysis.theory_interface,
  )
}
