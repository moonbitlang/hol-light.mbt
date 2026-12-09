// Kernel-safety and interface-verification test for IEEE/ieee_thms.

///|
test "IEEE/ieee_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/ieee_thms")
  @ieee_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/ieee_thms"),
    @ieee_thms.theory_interface,
  )
}
