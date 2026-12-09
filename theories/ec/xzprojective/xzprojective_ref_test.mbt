// Kernel-safety and interface-verification test for EC/xzprojective.

///|
test "EC/xzprojective verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/xzprojective")
  @xzprojective.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/xzprojective"),
    @xzprojective.theory_interface,
  )
}
