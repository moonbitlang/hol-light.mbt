// Kernel-safety and interface-verification test for WZ/wz.

///|
test "WZ/wz verifies checked-in interface" {
  @testkit.force_prove("WZ/wz")
  @wz.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("WZ/wz"),
    @wz.theory_interface,
  )
}
