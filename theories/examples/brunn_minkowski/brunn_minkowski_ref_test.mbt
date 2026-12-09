// Kernel-safety and interface-verification test for Examples/brunn_minkowski.

///|
test "Examples/brunn_minkowski verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/brunn_minkowski")
  @brunn_minkowski.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/brunn_minkowski"),
    @brunn_minkowski.theory_interface,
  )
}
