// Kernel-safety and interface-verification test for Library/calc_real.

///|
test "Library/calc_real verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/calc_real")
  @calc_real.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/calc_real"),
    @calc_real.theory_interface,
  )
}
