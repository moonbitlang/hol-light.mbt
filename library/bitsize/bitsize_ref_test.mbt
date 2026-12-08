// Kernel-safety and interface-verification test for Library/bitsize.

///|
test "Library/bitsize verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/bitsize")
  @bitsize.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/bitsize"),
    @bitsize.theory_interface,
  )
}
