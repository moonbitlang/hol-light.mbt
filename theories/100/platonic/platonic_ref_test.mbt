// Kernel-safety and interface-verification test for 100/platonic.

///|
test "100/platonic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/platonic")
  @platonic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/platonic"),
    @platonic.theory_interface,
  )
}
