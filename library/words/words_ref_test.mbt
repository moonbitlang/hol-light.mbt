// Kernel-safety and interface-verification test for Library/words.

///|
test "Library/words verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/words")
  @words.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/words"),
    @words.theory_interface,
  )
}
