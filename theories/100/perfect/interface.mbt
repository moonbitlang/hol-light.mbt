// Checked-in human-readable theory interface for 100/perfect.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/perfect`.

///|
pub let theory_interface : String =
  #|theory "100/perfect"
  #|
  #|const sigma : num -> num
  #|const perfect : num -> bool
  #|
  #|def sigma = (λ _v1 : num, COND (_v1 = 0) 0 (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d _v1) d)) (λ i : num, i)))
  #|def perfect = (λ _v1 : num, ¬(_v1 = 0) ∧ sigma _v1 = 2 * _v1)
  #|
  #|thm sigma = |- ∀ n : num, sigma n = COND (n = 0) 0 (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ i : num, i))
  #|thm perfect = |- ∀ n : num, perfect n <=> ¬(n = 0) ∧ sigma n = 2 * n
  #|thm ODD_POW2_MINUS1 = |- ∀ k : num, ¬(k = 0) ==> ODD (EXP 2 k - 1)
  #|thm EVEN_ODD_DECOMP = |- ∀ n : num, ¬(n = 0) ==> (∃ r s : num, ODD s ∧ n = EXP 2 r * s)
  #|thm FINITE_DIVISORS = |- ∀ n : num, ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d))
  #|thm MULT_EQ_COPRIME = |- ∀ a b x y : num, a * b = x * y ∧ num_coprime (a, x) ==> (∃ d : num, y = a * d ∧ b = x * d)
  #|thm COPRIME_ODD_POW2 = |- ∀ k n : num, ODD n ==> num_coprime (EXP 2 k, n)
  #|thm MULT_NSUM = [f : 'A -> num, g : 'B -> num] |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> nsum s f * nsum t g = nsum (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ x : 'A, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (x, y))) (GABS (λ f : prod('A, 'B) -> num, ∀ x : 'A, ∀ y : 'B, GEQ (f (x, y)) (var(f : 'A -> num) x * g y)))
  #|thm SIGMA_0 = |- sigma 0 = 0
  #|thm SIGMA_1 = |- sigma 1 = 1
  #|thm SIGMA_LBOUND = |- ∀ n : num, 1 < n ==> n + 1 <= sigma n
  #|thm SIGMA_MULT = |- ∀ a b : num, 1 < a ∧ 1 < b ==> 1 + (b + a * b) <= sigma (a * b)
  #|thm SIGMA_PRIME = |- ∀ p : num, prime p ==> sigma p = p + 1
  #|thm SIGMA_PRIME_EQ = |- ∀ p : num, prime p <=> sigma p = p + 1
  #|thm SIGMA_POW2 = |- ∀ k : num, sigma (EXP 2 k) = EXP 2 (k + 1) - 1
  #|thm SIGMA_MULTIPLICATIVE = |- ∀ a b : num, num_coprime (a, b) ==> sigma (a * b) = sigma a * sigma b
  #|thm PERFECT_EUCLID = |- ∀ k : num, prime (EXP 2 k - 1) ==> perfect (EXP 2 (k - 1) * (EXP 2 k - 1))
  #|thm PERFECT_EULER = |- ∀ n : num, EVEN n ∧ perfect n ==> (∃ k : num, prime (EXP 2 k - 1) ∧ n = EXP 2 (k - 1) * (EXP 2 k - 1))
  #|
  #|state pair_def sigma
  #|state pair_def perfect

///|
fn init {
  @theory.register_interface("100/perfect", theory_interface)
}
