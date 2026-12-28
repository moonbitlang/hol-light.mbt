// Checked-in human-readable theory interface for Examples/pseudoprime.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/pseudoprime`.

///|
pub let theory_interface : String =
  #|theory "Examples/pseudoprime"
  #|
  #|const fermat_pseudoprime : num -> num -> bool
  #|const carmichael_number : num -> bool
  #|const weak_euler_pseudoprime : num -> num -> bool
  #|const euler_jacobi_pseudoprime : num -> num -> bool
  #|
  #|def fermat_pseudoprime = (λ _v1 _v2 : num, `==` (EXP _v1 (_v2 - 1)) 1 (num_mod _v2))
  #|def carmichael_number = (λ _v1 : num, 2 <= _v1 ∧ ¬prime _v1 ∧ (∀ a : num, num_coprime (a, _v1) ==> fermat_pseudoprime a _v1))
  #|def weak_euler_pseudoprime = (λ _v1 _v2 : num, ODD _v2 ∧ (`==` (int_pow (int_of_num _v1) (DIV (_v2 - 1) 2)) (int_of_num 1) (int_mod (int_of_num _v2)) ∨ `==` (int_pow (int_of_num _v1) (DIV (_v2 - 1) 2)) (int_neg (int_of_num 1)) (int_mod (int_of_num _v2))))
  #|def euler_jacobi_pseudoprime = (λ _v1 _v2 : num, ODD _v2 ∧ num_coprime (_v1, _v2) ∧ `==` (jacobi (_v1, _v2)) (int_pow (int_of_num _v1) (DIV (_v2 - 1) 2)) (int_mod (int_of_num _v2)))
  #|
  #|thm CARD_SUBSET_HALF_LEMMA = |- ∀ f : 'A -> 'A, ∀ s t : 'A -> bool, ∀ n : num, FINITE t ∧ CARD t <= n ∧ SUBSET s t ∧ SUBSET (IMAGE f s) (DIFF t s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> 2 * CARD s <= n
  #|thm fermat_pseudoprime = |- ∀ a n : num, fermat_pseudoprime a n <=> `==` (EXP a (n - 1)) 1 (num_mod n)
  #|thm carmichael_number = |- ∀ n : num, carmichael_number n <=> 2 <= n ∧ ¬prime n ∧ (∀ a : num, num_coprime (a, n) ==> fermat_pseudoprime a n)
  #|thm CARMICHAEL_NUMBER = |- ∀ n : num, carmichael_number n <=> 2 <= n ∧ ¬prime n ∧ (∀ a : num, `==` (EXP a n) a (num_mod n))
  #|thm CARMICHAEL_NUMBER_KORSELT_ALT = |- ∀ n : num, carmichael_number n <=> 2 <= n ∧ ¬prime n ∧ ODD n ∧ (∀ p : num, prime p ∧ num_divides p n ==> ¬num_divides (EXP p 2) n ∧ num_divides (p - 1) (n - 1))
  #|thm CARMICHAEL_NUMBER_KORSELT = |- ∀ n : num, carmichael_number n <=> 2 <= n ∧ ¬prime n ∧ ODD n ∧ squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> num_divides (p - 1) (n - 1))
  #|thm CARMICHAEL_NUMBER_IMP_ODD = |- ∀ n : num, carmichael_number n ==> ODD n
  #|thm CARMICHAEL_NUMBER_IMP_SQUAREFREE = |- ∀ n : num, carmichael_number n ==> squarefree n
  #|thm CARMICHAEL_NUMBER_IMP_NZ = |- ∀ n : num, carmichael_number n ==> ¬(n = 0)
  #|thm CARMICHAEL_NUMBER_IMP_TRIPLET = |- ∀ n : num, carmichael_number n ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) >= 3
  #|thm CARMICHAEL_NUMBER_PRIME_FACTOR_CONG_1 = |- ∀ n p q : num, carmichael_number n ∧ prime p ∧ num_divides p n ∧ prime q ∧ num_divides q n ==> ¬`==` q 1 (num_mod p)
  #|thm FERMAT_PSEUDOPRIME_IMP_COPRIME = |- ∀ a n : num, fermat_pseudoprime a n ==> n = 0 ∨ num_coprime (a, n)
  #|thm PRIME_IMP_FERMAT_PSEUDOPRIME = |- ∀ p a : num, prime p ∧ ¬num_divides p a ==> fermat_pseudoprime a p
  #|thm PRIME_EQ_FERMAT_PSEUDOPRIME = |- ∀ p : num, prime p <=> 2 <= p ∧ (∀ a : num, 0 < a ∧ a < p ==> fermat_pseudoprime a p)
  #|thm ABSOLUTE_FERMAT_PSEUDOPRIME = |- ∀ n : num, (∀ a : num, num_coprime (a, n) ==> fermat_pseudoprime a n) <=> n = 0 ∨ n = 1 ∨ prime n ∨ carmichael_number n
  #|thm FERMAT_PSEUDOPRIME_BOUND_PHI_ALT = |- ∀ n : num, ¬(n = 1) ∧ ¬prime n ∧ ¬carmichael_number n ==> 2 * CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ fermat_pseudoprime a n) a)) <= phi n
  #|thm FERMAT_PSEUDOPRIME_BOUND_PHI = |- ∀ n : num, ¬(n = 1) ∧ ¬prime n ∧ ¬carmichael_number n ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ fermat_pseudoprime a n) a)) <= DIV (phi n) 2
  #|thm FERMAT_PSEUDOPRIME_BOUND_LT = |- ∀ n : num, ¬(n = 0) ∧ ¬(n = 1) ∧ ¬prime n ∧ ¬carmichael_number n ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ fermat_pseudoprime a n) a)) < DIV n 2
  #|thm MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME = |- ∀ a q : num, miller_rabin_pseudoprime a q ∧ ¬(q = 2) ==> fermat_pseudoprime a q
  #|thm MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME = |- ∀ a q : num, (∃ p k : num, prime p ∧ ODD p ∧ EXP p k = q) ==> (miller_rabin_pseudoprime a q <=> fermat_pseudoprime a q)
  #|thm weak_euler_pseudoprime = |- ∀ a n : num, weak_euler_pseudoprime a n <=> ODD n ∧ (`==` (int_pow (int_of_num a) (DIV (n - 1) 2)) (int_of_num 1) (int_mod (int_of_num n)) ∨ `==` (int_pow (int_of_num a) (DIV (n - 1) 2)) (int_neg (int_of_num 1)) (int_mod (int_of_num n)))
  #|thm WEAK_EULER_IMP_FERMAT_PSEUDOPRIME = |- ∀ a n : num, weak_euler_pseudoprime a n ==> fermat_pseudoprime a n
  #|thm WEAK_EULER_PSEUDOPRIME_IMP_ODD = |- ∀ a n : num, weak_euler_pseudoprime a n ==> ODD n
  #|thm WEAK_EULER_PSEUDOPRIME_IMP_COPRIME = |- ∀ a n : num, weak_euler_pseudoprime a n ==> num_coprime (a, n)
  #|thm PRIME_IMP_WEAK_EULER_PSEUDOPRIME = |- ∀ p a : num, prime p ∧ ¬(p = 2) ∧ ¬num_divides p a ==> weak_euler_pseudoprime a p
  #|thm PRIME_EQ_WEAK_EULER_PSEUDOPRIME = |- ∀ p : num, prime p <=> p = 2 ∨ 2 <= p ∧ (∀ a : num, 0 < a ∧ a < p ==> weak_euler_pseudoprime a p)
  #|thm MILLER_RABIN_IMP_WEAK_EULER_PSEUDOPRIME = |- ∀ a q : num, miller_rabin_pseudoprime a q ∧ ¬(q = 2) ==> weak_euler_pseudoprime a q
  #|thm MILLER_RABIN_EQ_WEAK_EULER_PSEUDOPRIME = |- ∀ a n : num, ¬(n = 2) ∧ (∃ p k : num, prime p ∧ ODD p ∧ EXP p k = n) ∨ `==` n 3 (num_mod 4) ==> (miller_rabin_pseudoprime a n <=> weak_euler_pseudoprime a n)
  #|thm ABSOLUTE_WEAK_EULER_PSEUDOPRIME = |- ∀ n : num, (∀ a : num, num_coprime (a, n) ==> weak_euler_pseudoprime a n) <=> ODD n ∧ (prime n ∨ squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> num_divides (p - 1) (DIV (n - 1) 2)))
  #|thm ABSOLUTE_WEAK_EULER_PSEUDOPRIME_ALT = |- ∀ n : num, (∀ a : num, num_coprime (a, n) ==> weak_euler_pseudoprime a n) <=> ODD n ∧ (prime n ∨ (∀ a : num, num_coprime (a, n) ==> `==` (EXP a (DIV (n - 1) 2)) 1 (num_mod n)))
  #|thm WEAK_EULER_PSEUDOPRIME_BOUND_PHI_ALT = |- ∀ n : num, ¬prime n ∧ ¬(squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> num_divides (p - 1) (DIV (n - 1) 2))) ==> 2 * CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ weak_euler_pseudoprime a n) a)) <= phi n
  #|thm WEAK_EULER_PSEUDOPRIME_BOUND_PHI = |- ∀ n : num, ¬prime n ∧ ¬(squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> num_divides (p - 1) (DIV (n - 1) 2))) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ weak_euler_pseudoprime a n) a)) <= DIV (phi n) 2
  #|thm WEAK_EULER_PSEUDOPRIME_BOUND_LT = |- ∀ n : num, ¬(n = 0) ∧ ¬(n = 1) ∧ ¬prime n ∧ ¬(squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> num_divides (p - 1) (DIV (n - 1) 2))) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ weak_euler_pseudoprime a n) a)) < DIV n 2
  #|thm euler_jacobi_pseudoprime = |- ∀ a n : num, euler_jacobi_pseudoprime a n <=> ODD n ∧ num_coprime (a, n) ∧ `==` (jacobi (a, n)) (int_pow (int_of_num a) (DIV (n - 1) 2)) (int_mod (int_of_num n))
  #|thm EULER_JACOBI_PSEUDOPRIME_IMP_COPRIME = |- ∀ a n : num, euler_jacobi_pseudoprime a n ==> num_coprime (a, n)
  #|thm EULER_JACOBI_PSEUDOPRIME_IMP_ODD = |- ∀ a n : num, euler_jacobi_pseudoprime a n ==> ODD n
  #|thm EULER_JACOBI_IMP_WEAK_EULER_PSEUDOPRIME = |- ∀ a n : num, euler_jacobi_pseudoprime a n ==> weak_euler_pseudoprime a n
  #|thm EULER_JACOBI_IMP_FERMAT_PSEUDOPRIME = |- ∀ a n : num, euler_jacobi_pseudoprime a n ==> fermat_pseudoprime a n
  #|thm PRIME_IMP_EULER_JACOBI_PSEUDOPRIME = |- ∀ p a : num, prime p ∧ ¬(p = 2) ∧ ¬num_divides p a ==> euler_jacobi_pseudoprime a p
  #|thm PRIME_EQ_EULER_JACOBI_PSEUDOPRIME = |- ∀ p : num, prime p <=> p = 2 ∨ 2 <= p ∧ (∀ a : num, 0 < a ∧ a < p ==> euler_jacobi_pseudoprime a p)
  #|thm ABSOLUTE_EULER_JACOBI_PSEUDOPRIME = |- ∀ n : num, (∀ a : num, num_coprime (a, n) ==> euler_jacobi_pseudoprime a n) <=> n = 1 ∨ ODD n ∧ prime n
  #|thm EULER_JACOBI_PSEUDOPRIME_BOUND_PHI_ALT = |- ∀ n : num, ¬(n = 1) ∧ ¬prime n ==> 2 * CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ euler_jacobi_pseudoprime a n) a)) <= phi n
  #|thm EULER_JACOBI_PSEUDOPRIME_BOUND_PHI = |- ∀ n : num, ¬(n = 1) ∧ ¬prime n ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ euler_jacobi_pseudoprime a n) a)) <= DIV (phi n) 2
  #|thm EULER_JACOBI_PSEUDOPRIME_BOUND_LT = |- ∀ n : num, ¬(n = 0) ∧ ¬(n = 1) ∧ ¬prime n ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ euler_jacobi_pseudoprime a n) a)) < DIV n 2
  #|thm MILLER_RABIN_IMP_EULER_JACOBI_PSEUDOPRIME = |- ∀ a q : num, miller_rabin_pseudoprime a q ∧ ¬(q = 2) ==> euler_jacobi_pseudoprime a q
  #|thm MILLER_RABIN_EQ_EULER_JACOBI_PSEUDOPRIME = |- ∀ a n : num, ¬(n = 2) ∧ (∃ p k : num, prime p ∧ ODD p ∧ EXP p k = n) ∨ `==` n 3 (num_mod 4) ==> (miller_rabin_pseudoprime a n <=> euler_jacobi_pseudoprime a n)
  #|
  #|state pair_def fermat_pseudoprime
  #|state pair_def carmichael_number
  #|state pair_def weak_euler_pseudoprime
  #|state pair_def euler_jacobi_pseudoprime

///|
fn init {
  @theory.register_interface("Examples/pseudoprime", theory_interface)
}
