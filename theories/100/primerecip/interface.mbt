// Checked-in human-readable theory interface for 100/primerecip.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/primerecip`.

///|
pub let theory_interface : String =
  #|theory "100/primerecip"
  #|
  #|thm INDUCTION_FROM_1 = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ n : num, 1 <= n ∧ P n ==> P (SUC n)) ==> (∀ n : num, P n)
  #|thm PRIMERECIP_HARMONIC_LBOUND = |- ∀ n : num, real_le (real_mul (real_div (real_of_num 3) (real_mul (real_of_num 16) (ln (real_of_num 32)))) (sum (`..` 1 n) (λ i : num, real_div (real_of_num 1) (real_of_num i)))) (sum (`..` 1 (EXP 32 n)) (λ i : num, COND (prime i) (real_div (real_of_num 1) (real_of_num i)) (real_of_num 0)))
  #|thm PRIMERECIP_LBOUND = |- ∀ n : num, real_le (real_mul (real_div (real_of_num 3) (real_mul (real_of_num 32) (ln (real_of_num 32)))) (real_of_num n)) (sum (`..` 1 (EXP 32 (EXP 2 n))) (λ i : num, COND (prime i) (real_div (real_of_num 1) (real_of_num i)) (real_of_num 0)))
  #|thm UNBOUNDED_DIVERGENT = |- ∀ s : num -> real, (∀ k : real, ∃ N : num, ∀ n : num, n >= N ==> real_ge (sum (`..` 1 n) s) k) ==> ¬convergent (λ n : num, sum (`..` 1 n) s)
  #|thm PRIMERECIP_DIVERGES_NUMSEG = |- ¬convergent (λ n : num, sum (`..` 1 n) (λ i : num, COND (prime i) (real_div (real_of_num 1) (real_of_num i)) (real_of_num 0)))
  #|thm PRIMERECIP_DIVERGES = |- ¬convergent (λ n : num, sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ p <= n) p)) (λ p : num, real_div (real_of_num 1) (real_of_num p)))

///|
fn init {
  @theory.register_interface("100/primerecip", theory_interface)
}
