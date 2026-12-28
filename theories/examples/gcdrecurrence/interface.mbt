// Checked-in human-readable theory interface for Examples/gcdrecurrence.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/gcdrecurrence`.

///|
pub let theory_interface : String =
  #|theory "Examples/gcdrecurrence"
  #|
  #|const fib : num -> num
  #|const pellx : num -> num -> num
  #|const pelly : num -> num -> num
  #|
  #|def fib = `@` (λ fib : prod(num, prod(num, num)) -> num -> num, ∀ _v1 : prod(num, prod(num, num)), fib _v1 0 = 0 ∧ fib _v1 1 = 1 ∧ (∀ n : num, fib _v1 (n + 2) = fib _v1 (n + 1) + fib _v1 n)) (102, 105, 98)
  #|def pellx = `@` (λ pellx : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ a : num, pellx _v1 a 0 = 1) ∧ (∀ a : num, pellx _v1 a 1 = a) ∧ (∀ a n : num, pellx _v1 a (n + 2) = 2 * (a * pellx _v1 a (n + 1)) - pellx _v1 a n)) (112, 101, 108, 108, 120)
  #|def pelly = `@` (λ pelly : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ a : num, pelly _v1 a 0 = 0) ∧ (∀ a : num, pelly _v1 a 1 = 1) ∧ (∀ a n : num, pelly _v1 a (n + 2) = 2 * (a * pelly _v1 a (n + 1)) - pelly _v1 a n)) (112, 101, 108, 108, 121)
  #|
  #|thm INDUCT_SPECIAL = |- ∀ P : num -> num -> bool, (∀ n : num, P 0 n) ∧ (∀ m n : num, P m n <=> P n m) ∧ (∀ m n : num, P m n ==> P n (m + n)) ==> (∀ m n : num, P m n)
  #|thm INT_DIVISORS_RECURRENCE = |- ∀ G : num -> int, ∀ a b : int, G 0 = int_of_num 0 ∧ G 1 = int_of_num 1 ∧ int_coprime (a, b) ∧ (∀ n : num, G (n + 2) = int_add (int_mul a (G (n + 1))) (int_mul b (G n))) ==> (∀ d : int, ∀ m n : num, int_divides d (G m) ∧ int_divides d (G n) <=> int_divides d (G (num_gcd (m, n))))
  #|thm INT_GCD_RECURRENCE = |- ∀ G : num -> int, ∀ a b : int, G 0 = int_of_num 0 ∧ G 1 = int_of_num 1 ∧ int_coprime (a, b) ∧ (∀ n : num, G (n + 2) = int_add (int_mul a (G (n + 1))) (int_mul b (G n))) ∧ (∀ n : num, int_le (int_of_num 0) (G n)) ==> (∀ m n : num, int_gcd (G m, G n) = G (num_gcd (m, n)))
  #|thm GCD_RECURRENCE = |- ∀ G : num -> num, ∀ a b : num, G 0 = 0 ∧ G 1 = 1 ∧ num_coprime (a, b) ∧ (∀ n : num, G (n + 2) = a * G (n + 1) + b * G n) ==> (∀ m n : num, num_gcd (G m, G n) = G (num_gcd (m, n)))
  #|thm DIVISORS_RECURRENCE = |- ∀ G : num -> num, ∀ a b : num, G 0 = 0 ∧ G 1 = 1 ∧ num_coprime (a, b) ∧ (∀ n : num, G (n + 2) = a * G (n + 1) + b * G n) ==> (∀ d m n : num, num_divides d (G m) ∧ num_divides d (G n) <=> num_divides d (G (num_gcd (m, n))))
  #|thm GCD_MERSENNE = |- ∀ m n : num, num_gcd (EXP 2 m - 1, EXP 2 n - 1) = EXP 2 (num_gcd (m, n)) - 1
  #|thm DIVIDES_MERSENNE = |- ∀ m n : num, num_divides (EXP 2 m - 1) (EXP 2 n - 1) <=> num_divides m n
  #|thm fib = |- fib 0 = 0 ∧ fib 1 = 1 ∧ (∀ n : num, fib (n + 2) = fib (n + 1) + fib n)
  #|thm GCD_FIB = |- ∀ m n : num, num_gcd (fib m, fib n) = fib (num_gcd (m, n))
  #|thm FIB_EQ_0 = |- ∀ n : num, fib n = 0 <=> n = 0
  #|thm FIB_INCREASES_LE = |- ∀ m n : num, m <= n ==> fib m <= fib n
  #|thm FIB_INCREASES_LT = |- ∀ m n : num, 2 <= m ∧ m < n ==> fib m < fib n
  #|thm FIB_EQ_1 = |- ∀ n : num, fib n = 1 <=> n = 1 ∨ n = 2
  #|thm DIVIDES_FIB = |- ∀ m n : num, num_divides (fib m) (fib n) <=> num_divides m n ∨ n = 0 ∨ m = 2
  #|thm pellx = |- (∀ a : num, pellx a 0 = 1) ∧ (∀ a : num, pellx a 1 = a) ∧ (∀ a n : num, pellx a (n + 2) = 2 * (a * pellx a (n + 1)) - pellx a n)
  #|thm pelly = |- (∀ a : num, pelly a 0 = 0) ∧ (∀ a : num, pelly a 1 = 1) ∧ (∀ a n : num, pelly a (n + 2) = 2 * (a * pelly a (n + 1)) - pelly a n)
  #|thm PELLY_INCREASES = |- ∀ a n : num, ¬(a = 0) ==> pelly a n <= pelly a (n + 1)
  #|thm GCD_PELLY = |- ∀ a m n : num, ¬(a = 0) ==> num_gcd (pelly a m, pelly a n) = pelly a (num_gcd (m, n))
  #|
  #|state pair_def (|- fib = `@` (λ fib : prod(num, prod(num, num)) -> num -> num, ∀ _v1 : prod(num, prod(num, num)), fib _v1 0 = 0 ∧ fib _v1 1 = 1 ∧ (∀ n : num, fib _v1 (n + 2) = fib _v1 (n + 1) + fib _v1 n)) (102, 105, 98))
  #|state pair_def fib
  #|state pair_def (|- pellx = `@` (λ pellx : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ a : num, pellx _v1 a 0 = 1) ∧ (∀ a : num, pellx _v1 a 1 = a) ∧ (∀ a n : num, pellx _v1 a (n + 2) = 2 * (a * pellx _v1 a (n + 1)) - pellx _v1 a n)) (112, 101, 108, 108, 120))
  #|state pair_def pellx
  #|state pair_def (|- pelly = `@` (λ pelly : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ a : num, pelly _v1 a 0 = 0) ∧ (∀ a : num, pelly _v1 a 1 = 1) ∧ (∀ a n : num, pelly _v1 a (n + 2) = 2 * (a * pelly _v1 a (n + 1)) - pelly _v1 a n)) (112, 101, 108, 108, 121))
  #|state pair_def pelly
  #|state spec ["fib"] (|- ∃ fib : num -> num, fib 0 = 0 ∧ fib 1 = 1 ∧ (∀ n : num, fib (n + 2) = fib (n + 1) + fib n)) => fib
  #|state spec ["pellx"] (|- ∃ pellx : num -> num -> num, (∀ a : num, pellx a 0 = 1) ∧ (∀ a : num, pellx a 1 = a) ∧ (∀ a n : num, pellx a (n + 2) = 2 * (a * pellx a (n + 1)) - pellx a n)) => pellx
  #|state spec ["pelly"] (|- ∃ pelly : num -> num -> num, (∀ a : num, pelly a 0 = 0) ∧ (∀ a : num, pelly a 1 = 1) ∧ (∀ a n : num, pelly a (n + 2) = 2 * (a * pelly a (n + 1)) - pelly a n)) => pelly

///|
fn init {
  @theory.register_interface("Examples/gcdrecurrence", theory_interface)
}
