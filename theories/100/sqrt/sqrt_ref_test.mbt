// Kernel-safety and interface-verification test for 100/sqrt.

///|
test "100/sqrt verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/sqrt")
  @sqrt.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/sqrt"),
    @sqrt.theory_interface,
  )
}
