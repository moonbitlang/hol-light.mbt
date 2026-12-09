// Kernel-safety and interface-verification test for Unity/mk_comp_unity.

///|
test "Unity/mk_comp_unity verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_comp_unity")
  @mk_comp_unity.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_comp_unity"),
    @mk_comp_unity.theory_interface,
  )
}
