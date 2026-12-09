// Kernel-safety and interface-verification test for 100/perfect.

///|
test "100/perfect verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/perfect")
  @perfect.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/perfect"),
    @perfect.theory_interface,
  )
}
