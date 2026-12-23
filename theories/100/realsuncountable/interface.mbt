// Checked-in human-readable theory interface for 100/realsuncountable.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/realsuncountable`.

///|
pub let theory_interface : String =
  #|theory "100/realsuncountable"
  #|
  #|const countable : ('?1 -> bool) -> bool
  #|const repeating : (num -> bool) -> bool
  #|const canonical : (num -> bool) -> bool
  #|
  #|def countable['?1] = (λ _v1 : '?1 -> bool, `<=_c` _v1 UNIV[num])
  #|def repeating = GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (∃ n : num, ∀ m : num, m >= n ==> s m) s)
  #|def canonical = GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (∀ n : num, ∃ m : num, m >= n ∧ ¬s m) s)
  #|
  #|thm countable = |- ∀ s : '?1 -> bool, countable s <=> `<=_c` s UNIV[num]
  #|thm repeating = |- repeating = GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (∃ n : num, ∀ m : num, m >= n ==> s m) s)
  #|thm BINARY_BOUND = [b : num -> bool] |- ∀ n : num, nsum (`..` 0 n) (λ i : num, COND (b i) (EXP 2 i) 0) < EXP 2 (n + 1)
  #|thm BINARY_DIV_POW2 = [b : num -> bool] |- ∀ n : num, DIV (nsum (`..` 0 n) (λ i : num, COND (b i) (EXP 2 i) 0)) (EXP 2 (SUC n)) = 0
  #|thm PLUS_MOD_REFL = |- ∀ a b : num, ¬(b = 0) ==> MOD (a + b) b = MOD a b
  #|thm BINARY_PLUS_DIV_POW2 = [b : num -> bool] |- ∀ n : num, DIV (nsum (`..` 0 n) (λ i : num, COND (b i) (EXP 2 i) 0) + EXP 2 (SUC n)) (EXP 2 (SUC n)) = 1
  #|thm BINARY_UNIQUE_LEMMA = [b : num -> bool, c : num -> bool] |- ∀ n : num, nsum (`..` 0 n) (λ i : num, COND (b i) (EXP 2 i) 0) = nsum (`..` 0 n) (λ i : num, COND (c i) (EXP 2 i) 0) ==> (∀ i : num, i <= n ==> (b i <=> c i))
  #|thm COUNTABLE_REPEATING = |- countable repeating
  #|thm canonical = |- canonical = GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (∀ n : num, ∃ m : num, m >= n ∧ ¬s m) s)
  #|thm UNCOUNTABLE_CANONICAL = |- ¬countable canonical
  #|thm SUM_BINSEQUENCE_LBOUND = [s : num -> bool] |- ∀ m n : num, real_le (real_of_num 0) (psum (m, n) (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0)))
  #|thm SUM_BINSEQUENCE_UBOUND_SHARP = |- ∀ s : num -> bool, ∀ m n : num, real_le (psum (m, n) (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0))) (real_sub (real_div (real_of_num 2) (real_pow (real_of_num 2) m)) (real_div (real_of_num 2) (real_pow (real_of_num 2) (m + n))))
  #|thm SUMMABLE_BINSEQUENCE = |- ∀ s : num -> bool, summable (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0))
  #|thm SUMS_BINSEQUENCE = |- ∀ s : num -> bool, sums (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0)) (suminf (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0)))
  #|thm SUM_BINSEQUENCE_UBOUND_LE = |- ∀ s : num -> bool, ∀ m n : num, real_le (psum (m, n) (λ i : num, COND (s i) (real_inv (real_pow (real_of_num 2) i)) (real_of_num 0))) (real_div (real_of_num 2) (real_pow (real_of_num 2) m))
  #|thm SUMINF_INJ_LEMMA = |- ∀ s t : num -> bool, ∀ n : num, ¬s n ∧ t n ∧ (∀ m : num, m < n ==> (s m <=> t m)) ∧ (∀ n : num, ∃ m : num, m >= n ∧ ¬s m) ==> real_lt (suminf (λ n : num, COND (s n) (real_inv (real_pow (real_of_num 2) n)) (real_of_num 0))) (suminf (λ n : num, COND (t n) (real_inv (real_pow (real_of_num 2) n)) (real_of_num 0)))
  #|thm UNCOUNTABLE_REALS = |- ¬countable UNIV[real]
  #|
  #|state pair_def countable
  #|state pair_def repeating
  #|state pair_def canonical

///|
fn init {
  @theory.register_interface("100/realsuncountable", theory_interface)
}
