// Checked-in human-readable theory interface for 100/combinations.
// Verified by `moon test`; regenerate with `python3 tools/gen_interface.py theories/100/combinations`.

///|
pub let theory_interface : String =
  #|theory "100/combinations"
  #|
  #|thm NUMBER_OF_COMBINATIONS = |- ∀ n m : num, ∀ s : 'A -> bool, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ HAS_SIZE t m) t)) (binom (n, m))
  #|thm NUMBER_OF_COMBINATIONS_EXPLICIT = |- ∀ n m : num, ∀ s : 'A -> bool, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ HAS_SIZE t m) t)) (COND (n < m) 0 (DIV (FACT n) (FACT m * FACT (n - m))))

///|
fn init {
  @theory.register_interface("100/combinations", theory_interface)
}
