// Kernel-safety and interface-verification test for 100/konigsberg.

///|
test "100/konigsberg verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/konigsberg")
  @konigsberg.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/konigsberg"),
    @konigsberg.theory_interface,
  )
}
