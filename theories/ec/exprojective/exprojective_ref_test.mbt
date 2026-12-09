// Kernel-safety and interface-verification test for EC/exprojective.

///|
test "EC/exprojective verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/exprojective")
  @exprojective.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/exprojective"),
    @exprojective.theory_interface,
  )
}
