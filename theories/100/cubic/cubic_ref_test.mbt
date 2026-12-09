// Kernel-safety and interface-verification test for 100/cubic.

///|
test "100/cubic verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/cubic")
  @cubic.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/cubic"),
    @cubic.theory_interface,
  )
}
