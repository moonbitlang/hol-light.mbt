// Kernel-safety and interface-verification test for 100/lagrange.

///|
test "100/lagrange verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/lagrange")
  @lagrange.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/lagrange"),
    @lagrange.theory_interface,
  )
}
