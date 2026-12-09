// Kernel-safety and interface-verification test for Autoformalization/hilbert_waring.

///|
test "Autoformalization/hilbert_waring verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Autoformalization/hilbert_waring")
  @hilbert_waring.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Autoformalization/hilbert_waring"),
    @hilbert_waring.theory_interface,
  )
}
