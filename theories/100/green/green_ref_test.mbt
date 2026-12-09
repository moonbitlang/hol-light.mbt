// Kernel-safety and interface-verification test for 100/green.

///|
test "100/green verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/green")
  @green.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/green"),
    @green.theory_interface,
  )
}
