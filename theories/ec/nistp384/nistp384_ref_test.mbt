// Kernel-safety and interface-verification test for EC/nistp384.

///|
test "EC/nistp384 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/nistp384")
  @nistp384.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/nistp384"),
    @nistp384.theory_interface,
  )
}
