// Kernel-safety and interface-verification test for Library/card.

///|
test "Library/card verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/card")
  @card.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/card"),
    @card.theory_interface,
  )
}
