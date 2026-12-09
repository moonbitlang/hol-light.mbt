// Kernel-safety and interface-verification test for EC/nistp192.

///|
test "EC/nistp192 verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("EC/nistp192")
  @nistp192.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("EC/nistp192"),
    @nistp192.theory_interface,
  )
}
