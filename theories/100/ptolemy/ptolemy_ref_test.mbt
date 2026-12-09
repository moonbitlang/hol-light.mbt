// Kernel-safety and interface-verification test for 100/ptolemy.

///|
test "100/ptolemy verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/ptolemy")
  @ptolemy.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/ptolemy"),
    @ptolemy.theory_interface,
  )
}
