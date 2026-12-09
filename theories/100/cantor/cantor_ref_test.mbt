// Kernel-safety and interface-verification test for 100/cantor.

///|
test "100/cantor verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/cantor")
  @cantor.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/cantor"),
    @cantor.theory_interface,
  )
}
