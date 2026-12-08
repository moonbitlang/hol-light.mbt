// Kernel-safety and interface-verification test for Library/ringtheory.

///|
test "Library/ringtheory verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/ringtheory")
  @ringtheory.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/ringtheory"),
    @ringtheory.theory_interface,
  )
}
