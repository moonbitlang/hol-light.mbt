// Checked-in human-readable theory interface for 100/minkowski.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/minkowski`.

///|
pub let theory_interface : String =
  #|theory "100/minkowski"
  #|
  #|thm LEMMA = |- ∀ f : cart(real, 'N) -> bool, ∀ t : cart(real, 'N) -> cart(real, 'N) -> bool, ∀ s : cart(real, 'N) -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ u : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN u f ∧ ¬(t u = EMPTY[cart(real, 'N)])) u)) ∧ measurable s ∧ real_lt (real_of_num 1) (measure s) ∧ (∀ u : cart(real, 'N), IN u f ==> measurable (t u)) ∧ SUBSET s (UNIONS (IMAGE t f)) ∧ (∀ u v : cart(real, 'N), IN u f ∧ IN v f ∧ ¬(u = v) ==> DISJOINT (t u) (t v)) ∧ (∀ u : cart(real, 'N), IN u f ==> SUBSET (IMAGE (λ x : cart(real, 'N), vector_sub x u) (t u)) (closed_interval (CONS (vec['N] 0, vec['N] 1) NIL[prod(cart(real, 'N), cart(real, 'N))]))) ==> (∃ u v : cart(real, 'N), IN u f ∧ IN v f ∧ ¬(u = v) ∧ ¬DISJOINT (IMAGE (λ x : cart(real, 'N), vector_sub x u) (t u)) (IMAGE (λ x : cart(real, 'N), vector_sub x v) (t v)))
  #|thm BLICHFELDT = |- ∀ s : cart(real, 'N) -> bool, measurable s ∧ real_lt (real_of_num 1) (measure s) ==> (∃ x y : cart(real, 'N), IN x s ∧ IN y s ∧ ¬(x = y) ∧ (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> integer (real_sub (`$` x i) (`$` y i))))
  #|thm MINKOWSKI = |- ∀ s : cart(real, 'N) -> bool, convex s ∧ (∀ x : cart(real, 'N), IN x s ==> IN (vector_neg x) s) ∧ real_lt (real_pow (real_of_num 2) (dimindex UNIV['N])) (measure s) ==> (∃ u : cart(real, 'N), ¬(u = vec['N] 0) ∧ (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> integer (`$` u i)) ∧ IN u s)
  #|thm MINKOWSKI_COMPACT = |- ∀ s : cart(real, 'N) -> bool, convex s ∧ compact s ∧ (∀ x : cart(real, 'N), IN x s ==> IN (vector_neg x) s) ∧ real_le (real_pow (real_of_num 2) (dimindex UNIV['N])) (measure s) ==> (∃ u : cart(real, 'N), ¬(u = vec['N] 0) ∧ (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> integer (`$` u i)) ∧ IN u s)

///|
fn init {
  @theory.register_interface("100/minkowski", theory_interface)
}
