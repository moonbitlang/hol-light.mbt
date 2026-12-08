// Kernel-safety and interface-verification test for Library/transc.

///|
test "Library/transc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/transc")
  @transc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/transc"),
    @transc.theory_interface,
  )
}
