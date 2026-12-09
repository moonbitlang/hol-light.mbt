// Kernel-safety and interface-verification test for Rqe/poly_ext.

///|
test "Rqe/poly_ext verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Rqe/poly_ext")
  @poly_ext.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Rqe/poly_ext"),
    @poly_ext.theory_interface,
  )
}
