// Checked-in human-readable theory interface for Library/binomial.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/binomial`.

///|
pub let theory_interface : String =
  #|theory "Library/binomial"
  #|
  #|const binom : prod(num, num) -> num
  #|
  #|def binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109)
  #|
  #|thm binom = |- (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))
  #|thm BINOM_0 = |- ∀ n : num, binom (0, n) = COND (n = 0) 1 0
  #|thm BINOM_LT = |- ∀ n k : num, n < k ==> binom (n, k) = 0
  #|thm BINOM_REFL = |- ∀ n : num, binom (n, n) = 1
  #|thm BINOM_1 = |- ∀ n : num, binom (n, 1) = n
  #|thm BINOM_FACT = |- ∀ n k : num, FACT n * (FACT k * binom (n + k, k)) = FACT (n + k)
  #|thm BINOM_EQ_0 = |- ∀ n k : num, binom (n, k) = 0 <=> n < k
  #|thm BINOM_PENULT = |- ∀ n : num, binom (SUC n, n) = SUC n
  #|thm BINOM_GE_TOP = |- ∀ m n : num, 1 <= m ∧ m < n ==> n <= binom (n, m)
  #|thm BINOM_TOP_STEP = |- ∀ n k : num, (n + 1 - k) * binom (n + 1, k) = (n + 1) * binom (n, k)
  #|thm BINOM_BOTTOM_STEP = |- ∀ n k : num, (k + 1) * binom (n, k + 1) = (n - k) * binom (n, k)
  #|thm HAS_SIZE_RESTRICTED_POWERSET = |- ∀ n m : num, ∀ s : 'A -> bool, HAS_SIZE s n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ HAS_SIZE t m) t)) (binom (n, m))
  #|thm CARD_RESTRICTED_POWERSET = |- ∀ s : '?1 -> bool, ∀ k : num, FINITE s ==> CARD (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ t : '?1 -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ HAS_SIZE t k) t)) = binom (CARD s, k)
  #|thm BINOMIAL_THEOREM = |- ∀ n x y : num, EXP (x + y) n = nsum (`..` 0 n) (λ k : num, binom (n, k) * (EXP x k * EXP y (n - k)))
  #|thm REAL_BINOMIAL_THEOREM = |- ∀ n : num, ∀ x y : real, real_pow (real_add x y) n = sum (`..` 0 n) (λ k : num, real_mul (real_of_num (binom (n, k))) (real_mul (real_pow x k) (real_pow y (n - k))))
  #|thm BINOM_TOP_STEP_REAL = |- ∀ n k : num, real_of_num (binom (n + 1, k)) = COND (k = n + 1) (real_of_num 1) (real_mul (real_div (real_add (real_of_num n) (real_of_num 1)) (real_add (real_of_num n) (real_sub (real_of_num 1) (real_of_num k)))) (real_of_num (binom (n, k))))
  #|thm BINOM_BOTTOM_STEP_REAL = |- ∀ n k : num, real_of_num (binom (n, k + 1)) = real_mul (real_div (real_sub (real_of_num n) (real_of_num k)) (real_add (real_of_num k) (real_of_num 1))) (real_of_num (binom (n, k)))
  #|thm REAL_OF_NUM_BINOM = |- ∀ n k : num, real_of_num (binom (n, k)) = COND (k <= n) (real_div (real_of_num (FACT n)) (real_mul (real_of_num (FACT (n - k))) (real_of_num (FACT k)))) (real_of_num 0)
  #|thm BINOM_BOTH_STEP_REAL = |- ∀ p k : num, real_of_num (binom (p + 1, k + 1)) = real_mul (real_div (real_add (real_of_num p) (real_of_num 1)) (real_add (real_of_num k) (real_of_num 1))) (real_of_num (binom (p, k)))
  #|thm BINOM_BOTH_STEP = |- ∀ p k : num, (k + 1) * binom (p + 1, k + 1) = (p + 1) * binom (p, k)
  #|thm BINOM_BOTH_STEP_DOWN = |- ∀ p k : num, (k = 0 ==> p = 0) ==> k * binom (p, k) = p * binom (p - 1, k - 1)
  #|thm BINOM = |- ∀ n k : num, binom (n, k) = COND (k <= n) (DIV (FACT n) (FACT (n - k) * FACT k)) 0
  #|thm DIVIDES_GCD_BINOM = |- ∀ n k : num, num_divides n (num_gcd (n, k) * binom (n, k))
  #|thm DIVIDES_COPRIME_BINOM = |- ∀ n k : num, num_coprime (n, k) ==> num_divides n (binom (n, k))
  #|thm DIVIDES_PRIME_BINOM = |- ∀ n p : num, prime p ∧ 0 < n ∧ n < p ==> num_divides p (binom (p, n))
  #|thm BINOM_SYM = |- ∀ n k : num, binom (n, n - k) = COND (k <= n) (binom (n, k)) 1
  #|thm BINOM_MUL_SHIFT = |- ∀ m n k : num, k <= m ==> binom (n, m) * binom (m, k) = binom (n, k) * binom (n - k, m - k)
  #|thm APPELL_SEQUENCE = |- ∀ c : num -> real, ∀ n : num, ∀ x y : real, sum (`..` 0 n) (λ k : num, real_mul (real_of_num (binom (n, k))) (real_mul (sum (`..` 0 k) (λ l : num, real_mul (real_of_num (binom (k, l))) (real_mul (c l) (real_pow x (k - l))))) (real_pow y (n - k)))) = sum (`..` 0 n) (λ k : num, real_mul (real_of_num (binom (n, k))) (real_mul (c k) (real_pow (real_add x y) (n - k))))
  #|
  #|state pair_def (|- binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109))
  #|state pair_def binom
  #|state spec ["binom"] (|- ∃ binom : prod(num, num) -> num, (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))) => binom

///|
fn init {
  @theory.register_interface("Library/binomial", theory_interface)
}
