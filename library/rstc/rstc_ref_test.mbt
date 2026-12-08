// Kernel-safety and interface-verification test for Library/rstc.

///|
test "Library/rstc verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/rstc")
  @rstc.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/rstc"),
    @rstc.theory_interface,
  )
}
