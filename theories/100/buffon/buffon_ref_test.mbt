// Kernel-safety and interface-verification test for 100/buffon.

///|
test "100/buffon verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/buffon")
  @buffon.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/buffon"),
    @buffon.theory_interface,
  )
}
