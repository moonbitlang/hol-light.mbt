// Kernel-safety and interface-verification test for 100/derangements.

///|
test "100/derangements verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/derangements")
  @derangements.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/derangements"),
    @derangements.theory_interface,
  )
}
