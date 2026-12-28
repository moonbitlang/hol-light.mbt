// Kernel-safety and interface-verification test for IEEE/float_thms.

///|
test "IEEE/float_thms verifies checked-in interface" {
  @testkit.force_prove("IEEE/float_thms")
  @float_thms.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("IEEE/float_thms"),
    @float_thms.theory_interface,
  )
}
