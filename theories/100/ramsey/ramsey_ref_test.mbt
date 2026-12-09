// Kernel-safety and interface-verification test for 100/ramsey.

///|
test "100/ramsey verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/ramsey")
  @ramsey.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/ramsey"),
    @ramsey.theory_interface,
  )
}
