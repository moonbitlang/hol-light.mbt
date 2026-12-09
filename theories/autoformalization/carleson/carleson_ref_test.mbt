// Kernel-safety and interface-verification test for Autoformalization/carleson.

///|
test "Autoformalization/carleson verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Autoformalization/carleson")
  @carleson.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/carleson"),
    @carleson.theory_interface,
  )
}
