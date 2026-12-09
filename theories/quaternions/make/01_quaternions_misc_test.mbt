// Kernel-safety and interface-verification test for Quaternions/misc.

///|
test "Quaternions/misc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Quaternions/misc")
  @quaternions_misc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Quaternions/misc"),
    @quaternions_misc.theory_interface,
  )
}
