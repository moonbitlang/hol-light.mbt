// Kernel-safety and interface-verification test for IEEE/fixed_thms.

///|
test "IEEE/fixed_thms verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("IEEE/fixed_thms")
  @fixed_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/fixed_thms"),
    @fixed_thms.theory_interface,
  )
}
