// Kernel-safety and interface-verification test for Jordan/float.

///|
test "Jordan/float verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/float")
  @float.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/float"),
    @float.theory_interface,
  )
}
