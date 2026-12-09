// Kernel-safety and interface-verification test for 100/friendship.

///|
test "100/friendship verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/friendship")
  @friendship.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/friendship"),
    @friendship.theory_interface,
  )
}
