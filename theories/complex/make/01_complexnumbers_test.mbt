// Kernel-safety and interface-verification test for Complex/complexnumbers.

///|
test "Complex/complexnumbers verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Complex/complexnumbers")
  @complexnumbers.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Complex/complexnumbers"),
    @complexnumbers.theory_interface,
  )
}
