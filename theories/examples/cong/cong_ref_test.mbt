// Kernel-safety and interface-verification test for Examples/cong.

///|
test "Examples/cong verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/cong")
  @cong.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/cong"),
    @cong.theory_interface,
  )
}
