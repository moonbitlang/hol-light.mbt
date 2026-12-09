// Kernel-safety and interface-verification test for Formal_ineqs/trig/series.

///|
test "Formal_ineqs/trig/series verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Formal_ineqs/trig/series")
  @series.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Formal_ineqs/trig/series"),
    @series.theory_interface,
  )
}
