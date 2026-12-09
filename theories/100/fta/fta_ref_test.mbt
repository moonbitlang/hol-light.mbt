// Kernel-safety and interface-verification test for 100/fta.

///|
test "100/fta verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/fta")
  @fta.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/fta"),
    @fta.theory_interface,
  )
}
