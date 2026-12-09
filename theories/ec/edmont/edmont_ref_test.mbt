// Kernel-safety and interface-verification test for EC/edmont.

///|
test "EC/edmont verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/edmont")
  @edmont.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/edmont"),
    @edmont.theory_interface,
  )
}
