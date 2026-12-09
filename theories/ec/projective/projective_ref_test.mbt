// Kernel-safety and interface-verification test for EC/projective.

///|
test "EC/projective verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/projective")
  @projective.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/projective"),
    @projective.theory_interface,
  )
}
