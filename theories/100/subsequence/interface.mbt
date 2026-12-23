// Checked-in human-readable theory interface for 100/subsequence.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/subsequence`.

///|
pub let theory_interface : String =
  #|theory "100/subsequence"
  #|
  #|const mono_on : (num -> real) -> (real -> real -> bool) -> (num -> bool) -> bool
  #|
  #|def mono_on = `@` (λ mono_on : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> real) -> (real -> real -> bool) -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ f : num -> real, ∀ r : real -> real -> bool, ∀ s : num -> bool, mono_on _v1 f r s <=> (∀ i j : num, IN i s ∧ IN j s ∧ i <= j ==> r (f i) (f j))) (109, 111, 110, 111, 95, 111, 110)
  #|
  #|thm lemma = |- ∀ f : '?1 -> '?2, ∀ s : '?1 -> bool, s = UNIONS (IMAGE (λ a : '?2, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = a) x)) (IMAGE f s))
  #|thm PIGEONHOLE_LEMMA = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ n : num, FINITE s ∧ (n - 1) * CARD (IMAGE f s) < CARD s ==> (∃ t : 'A -> bool, ∃ a : 'B, SUBSET t s ∧ HAS_SIZE t n ∧ (∀ x : 'A, IN x t ==> f x = a))
  #|thm mono_on = [s : num -> bool, r : real -> real -> bool, f : num -> real] |- mono_on f r s <=> (∀ i j : num, IN i s ∧ IN j s ∧ i <= j ==> r (f i) (f j))
  #|thm MONO_ON_SUBSET = [f : num -> real, r : real -> real -> bool] |- ∀ s t : num -> bool, SUBSET t s ∧ mono_on f r s ==> mono_on f r t
  #|thm ERDOS_SZEKERES = |- ∀ f : num -> real, ∀ m n : num, (∃ s : num -> bool, SUBSET s (`..` 1 (m * n + 1)) ∧ HAS_SIZE s (m + 1) ∧ mono_on f real_le s) ∨ (∃ s : num -> bool, SUBSET s (`..` 1 (m * n + 1)) ∧ HAS_SIZE s (n + 1) ∧ mono_on f real_ge s)
  #|
  #|state pair_def (|- mono_on = `@` (λ mono_on : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (num -> real) -> (real -> real -> bool) -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ f : num -> real, ∀ r : real -> real -> bool, ∀ s : num -> bool, mono_on _v1 f r s <=> (∀ i j : num, IN i s ∧ IN j s ∧ i <= j ==> r (f i) (f j))) (109, 111, 110, 111, 95, 111, 110))
  #|state pair_def mono_on
  #|state spec ["mono_on"] (|- ∃ mono_on : (num -> real) -> (real -> real -> bool) -> (num -> bool) -> bool, ∀ f : num -> real, ∀ r : real -> real -> bool, ∀ s : num -> bool, mono_on f r s <=> (∀ i j : num, IN i s ∧ IN j s ∧ i <= j ==> r (f i) (f j))) => (|- ∀ f : num -> real, ∀ r : real -> real -> bool, ∀ s : num -> bool, mono_on f r s <=> (∀ i j : num, IN i s ∧ IN j s ∧ i <= j ==> r (f i) (f j)))

///|
fn init {
  @theory.register_interface("100/subsequence", theory_interface)
}
