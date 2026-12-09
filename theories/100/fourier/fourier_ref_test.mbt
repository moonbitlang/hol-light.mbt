// Kernel-safety and interface-verification test for 100/fourier.

///|
test "100/fourier verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("100/fourier")
  @fourier.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("100/fourier"),
    @fourier.theory_interface,
  )
}
