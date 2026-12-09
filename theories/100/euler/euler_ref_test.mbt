// Kernel-safety and interface-verification test for 100/euler.

///|
test "100/euler verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/euler")
  @euler.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/euler"),
    @euler.theory_interface,
  )
}
