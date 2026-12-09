// Kernel-safety and interface-verification test for Examples/misiurewicz.

///|
test "Examples/misiurewicz verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/misiurewicz")
  @misiurewicz.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/misiurewicz"),
    @misiurewicz.theory_interface,
  )
}
