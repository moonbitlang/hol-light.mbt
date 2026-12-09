// Kernel-safety and interface-verification test for WZ/examples.

///|
test "WZ/examples verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("WZ/examples")
  @examples.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("WZ/examples"),
    @examples.theory_interface,
  )
}
