// Kernel-safety and interface-verification test for 100/primerecip.

///|
test "100/primerecip verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/primerecip")
  @primerecip.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/primerecip"),
    @primerecip.theory_interface,
  )
}
