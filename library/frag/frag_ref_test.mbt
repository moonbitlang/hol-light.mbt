// Kernel-safety and interface-verification test for Library/frag.

///|
test "Library/frag verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/frag")
  @frag.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/frag"),
    @frag.theory_interface,
  )
}
