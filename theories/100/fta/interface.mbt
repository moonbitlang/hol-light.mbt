// Checked-in human-readable theory interface for 100/fta.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/fta`.

///|
pub let theory_interface : String =
  #|theory "100/fta"
  #|
  #|thm nproduct = |- nproduct['?1] = iterate[num, '?1] `*`
  #|thm NPRODUCT_CLAUSES = |- (∀ f : '?1 -> num, nproduct EMPTY['?1] f = 1) ∧ (∀ x : '?2, ∀ f : '?2 -> num, ∀ s : '?2 -> bool, FINITE s ==> nproduct (INSERT x s) f = COND (IN x s) (nproduct s f) (f x * nproduct s f))
  #|thm NPRODUCT_EQ_1_EQ = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> num, FINITE s ==> (nproduct s f = 1 <=> (∀ x : '?1, IN x s ==> f x = 1))
  #|thm NPRODUCT_SPLITOFF = |- ∀ x : 'A, ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> nproduct s f = COND (IN x s) (f x) 1 * nproduct (DELETE s x) f
  #|thm NPRODUCT_SPLITOFF_HACK = |- ∀ x : 'A, ∀ f : 'A -> num, ∀ s : 'A -> bool, nproduct s f = COND (FINITE s) (COND (IN x s) (f x) 1 * nproduct (DELETE s x) f) (nproduct s f)
  #|thm NPRODUCT_EQ = |- ∀ f g : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> f x = g x) ==> nproduct s f = nproduct s g
  #|thm NPRODUCT_EQ_GEN = |- ∀ f g : '?1 -> num, ∀ s t : '?1 -> bool, FINITE s ∧ s = t ∧ (∀ x : '?1, IN x s ==> f x = g x) ==> nproduct s f = nproduct t g
  #|thm PRIME_DIVIDES_NPRODUCT = |- ∀ p : num, ∀ s : '?1 -> bool, ∀ f : '?1 -> num, prime p ∧ FINITE s ∧ num_divides p (nproduct s f) ==> (∃ x : '?1, IN x s ∧ num_divides p (f x))
  #|thm NPRODUCT_CANCEL_PRIME = |- ∀ s : num -> bool, ∀ p m : num, ∀ f : num -> num, ∀ j : num, EXP p j * nproduct (DELETE s p) (λ p : num, EXP p (f p)) = p * m ==> prime p ∧ FINITE s ∧ (∀ x : num, IN x s ==> prime x) ==> ¬(j = 0) ∧ EXP p (j - 1) * nproduct (DELETE s p) (λ p : num, EXP p (f p)) = m
  #|thm FTA = |- ∀ n : num, ¬(n = 0) ==> (∃! i : num -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (¬(i p = 0)) p)) ∧ (∀ p : num, ¬(i p = 0) ==> prime p) ∧ n = nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (¬(i p = 0)) p)) (λ p : num, EXP p (i p)))

///|
fn init {
  @theory.register_interface("100/fta", theory_interface)
}
