// Kernel-safety and interface-verification test for 100/transcendence.

///|
test "100/transcendence verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/transcendence")
  @transcendence.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/transcendence"),
    @transcendence.theory_interface,
  )
}
