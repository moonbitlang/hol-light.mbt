// Kernel-safety and interface-verification test for 100/liouville.

///|
test "100/liouville verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/liouville")
  @liouville.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/liouville"),
    @liouville.theory_interface,
  )
}
