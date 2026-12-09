// Kernel-safety and interface-verification test for Jordan/real_ext_geom_series.

///|
test "Jordan/real_ext_geom_series verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/real_ext_geom_series")
  @real_ext_geom_series.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/real_ext_geom_series"),
    @real_ext_geom_series.theory_interface,
  )
}
