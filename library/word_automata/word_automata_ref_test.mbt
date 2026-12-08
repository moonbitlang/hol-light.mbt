// Kernel-safety and interface-verification test for Library/word_automata.

///|
test "Library/word_automata verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Library/word_automata")
  @word_automata.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Library/word_automata"),
    @word_automata.theory_interface,
  )
}
