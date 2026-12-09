// Kernel-safety and interface-verification test for Tutorial/Real_analysis.

///|
test "Tutorial/Real_analysis verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Tutorial/Real_analysis")
  @Real_analysis.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Tutorial/Real_analysis"),
    @Real_analysis.theory_interface,
  )
}
