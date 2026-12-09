// Kernel-safety and interface-verification test for 100/minkowski.

///|
test "100/minkowski verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/minkowski")
  @minkowski.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/minkowski"),
    @minkowski.theory_interface,
  )
}
