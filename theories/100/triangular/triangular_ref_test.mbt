// Kernel-safety and interface-verification test for 100/triangular.

///|
test "100/triangular verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/triangular")
  @triangular.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/triangular"),
    @triangular.theory_interface,
  )
}
