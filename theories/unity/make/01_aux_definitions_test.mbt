// Kernel-safety and interface-verification test for Unity/aux_definitions.

///|
test "Unity/aux_definitions verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/aux_definitions")
  @aux_definitions.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/aux_definitions"),
    @aux_definitions.theory_interface,
  )
}
