// Kernel-safety and interface-verification test for RichterHilbertAxiomGeometry/inverse_bug_puzzle_read.

///|
test "RichterHilbertAxiomGeometry/inverse_bug_puzzle_read verifies checked-in interface" {
  @theory.fast_load.val = true
  @testkit.force_prove("RichterHilbertAxiomGeometry/inverse_bug_puzzle_read")
  @inverse_bug_puzzle_read.load()
  @testkit.check_axioms()
  assert_eq(
    @theory.export_theory_interface("RichterHilbertAxiomGeometry/inverse_bug_puzzle_read"),
    @inverse_bug_puzzle_read.theory_interface,
  )
}
