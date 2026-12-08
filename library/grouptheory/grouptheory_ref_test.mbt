// Kernel-safety and interface-verification test for Library/grouptheory.

///|
test "Library/grouptheory verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/grouptheory")
  @grouptheory.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/grouptheory"),
    @grouptheory.theory_interface,
  )
}
