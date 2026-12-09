// Kernel-safety and interface-verification test for Unity/mk_leadsto.

///|
test "Unity/mk_leadsto verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Unity/mk_leadsto")
  @mk_leadsto.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Unity/mk_leadsto"),
    @mk_leadsto.theory_interface,
  )
}
