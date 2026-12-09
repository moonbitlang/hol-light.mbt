// Kernel-safety and interface-verification test for Complex/fundamental.

///|
test "Complex/fundamental verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/fundamental")
  @fundamental.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/fundamental"),
    @fundamental.theory_interface,
  )
}
