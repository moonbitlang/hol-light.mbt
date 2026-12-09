// Kernel-safety and interface-verification test for 100/heron.

///|
test "100/heron verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/heron")
  @heron.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/heron"),
    @heron.theory_interface,
  )
}
