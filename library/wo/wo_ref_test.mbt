// Kernel-safety and interface-verification test for Library/wo.

///|
test "Library/wo verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/wo")
  @wo.load()
  @testkit.check_axioms()
  assert_eq(@theory.export_theory_interface("Library/wo"), @wo.theory_interface)
}
