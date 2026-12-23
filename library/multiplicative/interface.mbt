// Checked-in human-readable theory interface for Library/multiplicative.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/multiplicative`.

///|
pub let theory_interface : String =
  #|theory "Library/multiplicative"
  #|
  #|const multiplicative : (num -> num) -> bool
  #|const sigma : num -> num
  #|const tau : num -> num
  #|const real_multiplicative : (num -> real) -> bool
  #|const mobius : num -> real
  #|
  #|def multiplicative = (λ _v1 : num -> num, _v1 1 = 1 ∧ (∀ m n : num, num_coprime (m, n) ==> _v1 (m * n) = _v1 m * _v1 n))
  #|def sigma = (λ _v1 : num, COND (_v1 = 0) 0 (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d _v1) d)) (λ i : num, i)))
  #|def tau = (λ _v1 : num, COND (_v1 = 0) 0 (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d _v1) d))))
  #|def real_multiplicative = (λ _v1 : num -> real, _v1 1 = real_of_num 1 ∧ (∀ m n : num, num_coprime (m, n) ==> _v1 (m * n) = real_mul (_v1 m) (_v1 n)))
  #|def mobius = (λ _v1 : num, COND (squarefree _v1) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p _v1) p)))) (real_of_num 0))
  #|
  #|thm multiplicative = |- ∀ f : num -> num, multiplicative f <=> f 1 = 1 ∧ (∀ m n : num, num_coprime (m, n) ==> f (m * n) = f m * f n)
  #|thm MULTIPLICATIVE_1 = |- ∀ f : num -> num, multiplicative f ==> f 1 = 1
  #|thm MULTIPLICATIVE = [f : num -> num] |- multiplicative f <=> f 1 = 1 ∧ (∀ m n : num, ¬(m = 0) ∧ ¬(n = 0) ∧ num_coprime (m, n) ==> f (m * n) = f m * f n)
  #|thm MULTIPLICATIVE_IGNOREZERO = |- ∀ f g : num -> num, (∀ n : num, ¬(n = 0) ==> g n = f n) ∧ multiplicative f ==> multiplicative g
  #|thm MULTIPLICATIVE_EXPAND = |- ∀ f : num -> num, ∀ n : num, multiplicative f ∧ ¬(n = 0) ==> f n = nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, f (EXP p (index p n)))
  #|thm MULTIPLICATIVE_CONVOLUTION = |- ∀ f g : num -> num, multiplicative f ∧ multiplicative g ==> multiplicative (λ n : num, nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, f d * g (DIV n d)))
  #|thm MULTIPLICATIVE_CONST = |- ∀ c : num, multiplicative (λ n : num, c) <=> c = 1
  #|thm MULTIPLICATIVE_DELTA = |- multiplicative (λ n : num, COND (n = 1) 1 0)
  #|thm MULTIPLICATIVE_DIVISORSUM = |- ∀ f : num -> num, multiplicative f ==> multiplicative (λ n : num, nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) f)
  #|thm MULTIPLICATIVE_ID = |- multiplicative (λ n : num, n)
  #|thm MULTIPLICATIVE_POWERSUM = |- ∀ k : num, multiplicative (λ n : num, nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, EXP d k))
  #|thm sigma = |- ∀ n : num, sigma n = COND (n = 0) 0 (nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ i : num, i))
  #|thm tau = |- ∀ n : num, tau n = COND (n = 0) 0 (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)))
  #|thm MULTIPLICATIVE_SIGMA = |- multiplicative sigma
  #|thm MULTIPLICATIVE_TAU = |- multiplicative tau
  #|thm MULTIPLICATIVE_PHI = |- multiplicative phi
  #|thm MULTIPLICATIVE_GCD = |- ∀ n : num, multiplicative (λ m : num, num_gcd (n, m))
  #|thm PHI_EXPAND = |- ∀ n : num, phi n = COND (n = 0) 0 (nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, EXP p (index p n - 1) * (p - 1)))
  #|thm MULTIPLICATIVE_UNIQUE = |- ∀ f g : num -> num, multiplicative f ∧ multiplicative g ∧ (∀ p k : num, prime p ==> f (EXP p k) = g (EXP p k)) ==> (∀ n : num, ¬(n = 0) ==> f n = g n)
  #|thm PHI_DIVISORSUM = |- ∀ n : num, ¬(n = 0) ==> nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, phi d) = n
  #|thm real_multiplicative = |- ∀ f : num -> real, real_multiplicative f <=> f 1 = real_of_num 1 ∧ (∀ m n : num, num_coprime (m, n) ==> f (m * n) = real_mul (f m) (f n))
  #|thm REAL_MULTIPLICATIVE = [f : num -> real] |- real_multiplicative f <=> f 1 = real_of_num 1 ∧ (∀ m n : num, ¬(m = 0) ∧ ¬(n = 0) ∧ num_coprime (m, n) ==> f (m * n) = real_mul (f m) (f n))
  #|thm REAL_MULTIPLICATIVE_CONST = |- ∀ c : real, real_multiplicative (λ n : num, c) <=> c = real_of_num 1
  #|thm REAL_MULTIPLICATIVE_DELTA = |- real_multiplicative (λ n : num, COND (n = 1) (real_of_num 1) (real_of_num 0))
  #|thm REAL_MULTIPLICATIVE_IGNOREZERO = |- ∀ f g : num -> real, (∀ n : num, ¬(n = 0) ==> g n = f n) ∧ real_multiplicative f ==> real_multiplicative g
  #|thm REAL_MULTIPLICATIVE_CONVOLUTION = |- ∀ f g : num -> real, real_multiplicative f ∧ real_multiplicative g ==> real_multiplicative (λ n : num, sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, real_mul (f d) (g (DIV n d))))
  #|thm REAL_MULTIPLICATIVE_DIVISORSUM = |- ∀ f : num -> real, real_multiplicative f ==> real_multiplicative (λ n : num, sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) f)
  #|thm mobius = |- ∀ n : num, mobius n = COND (squarefree n) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)))) (real_of_num 0)
  #|thm MOBIUS_ALT = |- ∀ n : num, mobius n = COND (∃ p : num, prime p ∧ num_divides (EXP p 2) n) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p))))
  #|thm MOBIUS_0 = |- mobius 0 = real_of_num 0
  #|thm MOBIUS_1 = |- mobius 1 = real_of_num 1
  #|thm REAL_ABS_MOBIUS = |- ∀ n : num, real_le (real_abs (mobius n)) (real_of_num 1)
  #|thm MOBIUS_MULT = |- ∀ a b : num, num_coprime (a, b) ==> mobius (a * b) = real_mul (mobius a) (mobius b)
  #|thm REAL_MULTIPLICATIVE_MOBIUS = |- real_multiplicative mobius
  #|thm MOBIUS_PRIME = |- ∀ p : num, prime p ==> mobius p = real_neg (real_of_num 1)
  #|thm MOBIUS_PRIMEPOW = |- ∀ p k : num, prime p ==> mobius (EXP p k) = COND (k = 0) (real_of_num 1) (COND (k = 1) (real_neg (real_of_num 1)) (real_of_num 0))
  #|thm DIVISORSUM_MOBIUS = |- ∀ n : num, 1 <= n ==> sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, mobius d) = COND (n = 1) (real_of_num 1) (real_of_num 0)
  #|thm MOBIUS_INVERSION = |- ∀ f g : num -> real, (∀ n : num, 1 <= n ==> g n = sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) f) ==> (∀ n : num, 1 <= n ==> f n = sum (GSPEC (λ `GEN%PVAR%2` : num, ∃ d : num, SETSPEC `GEN%PVAR%2` (num_divides d n) d)) (λ d : num, real_mul (mobius d) (g (DIV n d))))
  #|
  #|state pair_def multiplicative
  #|state pair_def sigma
  #|state pair_def tau
  #|state pair_def real_multiplicative
  #|state pair_def mobius

///|
fn init {
  @theory.register_interface("Library/multiplicative", theory_interface)
}
