// Kernel-safety and interface-verification test for 100/pascal.

///|
test "100/pascal verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/pascal")
  @pascal.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/pascal"),
    @pascal.theory_interface,
  )
}
