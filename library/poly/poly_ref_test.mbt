// Kernel-safety and interface-verification test for Library/poly.

///|
test "Library/poly verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/poly")
  @poly.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/poly"),
    @poly.theory_interface,
  )
}
