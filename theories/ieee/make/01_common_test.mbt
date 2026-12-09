// Kernel-safety and interface-verification test for IEEE/common.

///|
test "IEEE/common verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/common")
  @common.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/common"),
    @common.theory_interface,
  )
}
