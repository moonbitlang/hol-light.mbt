// Kernel-safety and interface-verification test for Autoformalization/fourier_transform.

///|
test "Autoformalization/fourier_transform verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Autoformalization/fourier_transform")
  @fourier_transform.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/fourier_transform"),
    @fourier_transform.theory_interface,
  )
}
