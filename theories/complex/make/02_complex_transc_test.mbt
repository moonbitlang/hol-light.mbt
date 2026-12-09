// Kernel-safety and interface-verification test for Complex/complex_transc.

///|
test "Complex/complex_transc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/complex_transc")
  @complex_transc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/complex_transc"),
    @complex_transc.theory_interface,
  )
}
