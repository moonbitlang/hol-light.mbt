// Kernel-safety and interface-verification test for Complex/cpoly.

///|
test "Complex/cpoly verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/cpoly")
  @cpoly.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/cpoly"),
    @cpoly.theory_interface,
  )
}
