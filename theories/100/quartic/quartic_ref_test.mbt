// Kernel-safety and interface-verification test for 100/quartic.

///|
test "100/quartic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/quartic")
  @quartic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/quartic"),
    @quartic.theory_interface,
  )
}
