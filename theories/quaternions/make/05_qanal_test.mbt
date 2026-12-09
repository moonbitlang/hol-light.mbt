// Kernel-safety and interface-verification test for Quaternions/qanal.

///|
test "Quaternions/qanal verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/qanal")
  @qanal.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/qanal"),
    @qanal.theory_interface,
  )
}
