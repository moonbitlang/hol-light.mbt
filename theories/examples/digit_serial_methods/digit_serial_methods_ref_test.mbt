// Kernel-safety and interface-verification test for Examples/digit_serial_methods.

///|
test "Examples/digit_serial_methods verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/digit_serial_methods")
  @digit_serial_methods.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/digit_serial_methods"),
    @digit_serial_methods.theory_interface,
  )
}
