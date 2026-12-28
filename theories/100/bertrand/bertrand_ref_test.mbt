// Kernel-safety and interface-verification test for 100/bertrand.

///|
test "100/bertrand verifies checked-in interface" {
  @testkit.force_prove("100/bertrand")
  @bertrand.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/bertrand"),
    @bertrand.theory_interface,
  )
}
