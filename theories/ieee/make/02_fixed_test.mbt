// Kernel-safety and interface-verification test for IEEE/fixed.

///|
test "IEEE/fixed verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/fixed")
  @fixed.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/fixed"),
    @fixed.theory_interface,
  )
}
