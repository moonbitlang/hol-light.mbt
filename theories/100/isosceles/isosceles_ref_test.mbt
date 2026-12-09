// Kernel-safety and interface-verification test for 100/isosceles.

///|
test "100/isosceles verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/isosceles")
  @isosceles.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/isosceles"),
    @isosceles.theory_interface,
  )
}
