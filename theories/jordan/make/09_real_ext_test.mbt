// Kernel-safety and interface-verification test for Jordan/real_ext.

///|
test "Jordan/real_ext verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Jordan/real_ext")
  @real_ext.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Jordan/real_ext"),
    @real_ext.theory_interface,
  )
}
