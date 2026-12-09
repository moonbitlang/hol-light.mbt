// Kernel-safety and interface-verification test for IEEE/float.

///|
test "IEEE/float verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/float")
  @float.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/float"),
    @float.theory_interface,
  )
}
