// Kernel-safety and interface-verification test for 100/constructible.

///|
test "100/constructible verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/constructible")
  @constructible.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/constructible"),
    @constructible.theory_interface,
  )
}
