// Kernel-safety and interface-verification test for Examples/inverse_bug_puzzle_tac.

///|
test "Examples/inverse_bug_puzzle_tac verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("Examples/inverse_bug_puzzle_tac")
  @inverse_bug_puzzle_tac.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("Examples/inverse_bug_puzzle_tac"),
    @inverse_bug_puzzle_tac.theory_interface,
  )
}
