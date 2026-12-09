// Kernel-safety and interface-verification test for 100/cayley_hamilton.

///|
test "100/cayley_hamilton verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/cayley_hamilton")
  @cayley_hamilton.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/cayley_hamilton"),
    @cayley_hamilton.theory_interface,
  )
}
