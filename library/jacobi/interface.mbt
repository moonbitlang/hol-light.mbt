// Checked-in human-readable theory interface for Library/jacobi.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/jacobi`.

///|
pub let theory_interface : String =
  #|theory "Library/jacobi"
  #|
  #|const jacobi : prod(num, num) -> int
  #|const int_jacobi : prod(int, int) -> int
  #|
  #|def jacobi = (λ _v1 : prod(num, num), COND (SND _v1 = 0) (COND (FST _v1 = 1) (int_of_num 1) (int_of_num 0)) (iproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p (SND _v1)) p)) (λ p : num, int_pow (COND (num_divides p (FST _v1)) (int_of_num 0) (COND (∃ x : num, `==` (EXP x 2) (FST _v1) (num_mod p)) (int_of_num 1) (int_neg (int_of_num 1)))) (index p (SND _v1)))))
  #|def int_jacobi = (λ _v1 : prod(int, int), COND (SND _v1 = int_of_num 0) (int_of_num 0) (jacobi (num_of_int (rem (FST _v1) (SND _v1)), num_of_int (int_abs (SND _v1)))))
  #|
  #|thm COPRIME_IPRODUCT = |- ∀ s : 'A -> bool, ∀ a : 'A -> int, ∀ n : int, (∀ i : 'A, IN i s ==> int_coprime (n, a i)) ==> int_coprime (n, iproduct s a)
  #|thm CONG_IPRODUCT = |- ∀ s : 'A -> bool, ∀ a b : 'A -> int, ∀ n : int, FINITE s ∧ (∀ i : 'A, IN i s ==> `==` (a i) (b i) (int_mod n)) ==> `==` (iproduct s a) (iproduct s b) (int_mod n)
  #|thm jacobi = |- ∀ a n : num, jacobi (a, n) = COND (n = 0) (COND (a = 1) (int_of_num 1) (int_of_num 0)) (iproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, int_pow (COND (num_divides p a) (int_of_num 0) (COND (∃ x : num, `==` (EXP x 2) a (num_mod p)) (int_of_num 1) (int_neg (int_of_num 1)))) (index p n)))
  #|thm JACOBI_BOUND = |- ∀ a n : num, int_le (int_abs (jacobi (a, n))) (int_of_num 1)
  #|thm JACOBI_CASES = |- ∀ a n : num, jacobi (a, n) = int_neg (int_of_num 1) ∨ jacobi (a, n) = int_of_num 0 ∨ jacobi (a, n) = int_of_num 1
  #|thm JACOBI_PRIME = |- ∀ a p : num, prime p ==> jacobi (a, p) = COND (num_divides p a) (int_of_num 0) (COND (∃ x : num, `==` (EXP x 2) a (num_mod p)) (int_of_num 1) (int_neg (int_of_num 1)))
  #|thm JACOBI = |- ∀ a n : num, jacobi (a, n) = COND (n = 0) (COND (a = 1) (int_of_num 1) (int_of_num 0)) (iproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, int_pow (jacobi (a, p)) (index p n)))
  #|thm JACOBI_ALT = |- ∀ s : num -> bool, ∀ a n : num, FINITE s ∧ SUBSET (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) s ∧ SUBSET s (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p) p)) ==> jacobi (a, n) = iproduct s (λ p : num, int_pow (jacobi (a, p)) (index p n))
  #|thm JACOBI_EQ_0 = |- ∀ a n : num, jacobi (a, n) = int_of_num 0 <=> ¬num_coprime (a, n)
  #|thm JACOBI_ZERO = [n : num] |- ∀ a : num, ∀ b : '?1, ¬num_coprime (a, n) ==> jacobi (a, n) = int_of_num 0
  #|thm JACOBI_1 = |- (∀ n : num, jacobi (1, n) = int_of_num 1) ∧ (∀ a : num, jacobi (a, 1) = int_of_num 1)
  #|thm JACOBI_0 = |- (∀ n : num, jacobi (0, n) = COND (n = 1) (int_of_num 1) (int_of_num 0)) ∧ (∀ a : num, jacobi (a, 0) = COND (a = 1) (int_of_num 1) (int_of_num 0))
  #|thm JACOBI_2_CASES = |- ∀ a : num, jacobi (a, 2) = COND (ODD a) (int_of_num 1) (int_of_num 0)
  #|thm JACOBI_2 = |- ∀ a : num, jacobi (a, 2) = int_of_num (MOD a 2)
  #|thm JACOBI_EULER = |- ∀ a p : num, prime p ∧ ¬(p = 2) ==> `==` (jacobi (a, p)) (int_pow (int_of_num a) (DIV (p - 1) 2)) (int_mod (int_of_num p))
  #|thm JACOBI_EULER_ALT = |- ∀ a p : num, prime p ==> `==` (jacobi (a, p)) (int_pow (int_of_num a) (COND (p = 2) 1 (DIV (p - 1) 2))) (int_mod (int_of_num p))
  #|thm JACOBI_RMUL = |- ∀ a m n : num, jacobi (a, m * n) = int_mul (jacobi (a, m)) (jacobi (a, n))
  #|thm JACOBI_LMUL = |- ∀ a b n : num, jacobi (a * b, n) = int_mul (jacobi (a, n)) (jacobi (b, n))
  #|thm JACOBI_REXP = |- ∀ a n k : num, jacobi (a, EXP n k) = int_pow (jacobi (a, n)) k
  #|thm JACOBI_LEXP = |- ∀ a n k : num, jacobi (EXP a k, n) = int_pow (jacobi (a, n)) k
  #|thm JACOBI_EXP_2 = |- ∀ a k : num, jacobi (a, EXP 2 k) = COND (k = 0) (int_of_num 1) (int_of_num (MOD a 2))
  #|thm JACOBI_EXP_2_ALT = |- ∀ a k : num, jacobi (a, EXP 2 k) = COND (k = 0 ∨ ODD a) (int_of_num 1) (int_of_num 0)
  #|thm JACOBI_NPRODUCT_RIGHT = |- ∀ a : num, ∀ n : 'A -> num, ∀ k : 'A -> bool, FINITE k ==> jacobi (a, nproduct k n) = iproduct k (λ i : 'A, jacobi (a, n i))
  #|thm JACOBI_NPRODUCT_LEFT = |- ∀ a : 'A -> num, ∀ n : num, ∀ k : 'A -> bool, FINITE k ==> jacobi (nproduct k a, n) = iproduct k (λ i : 'A, jacobi (a i, n))
  #|thm JACOBI_CONG = |- ∀ a b n : num, `==` a b (num_mod n) ==> jacobi (a, n) = jacobi (b, n)
  #|thm JACOBI_MOD_GEN = |- ∀ a m n : num, num_divides n m ==> jacobi (MOD a m, n) = jacobi (a, n)
  #|thm JACOBI_MOD = |- ∀ a n : num, jacobi (MOD a n, n) = jacobi (a, n)
  #|thm JACOBI_SQUARED = |- (∀ a n : num, jacobi (EXP a 2, n) = COND (num_coprime (a, n)) (int_of_num 1) (int_of_num 0)) ∧ (∀ a n : num, jacobi (a, EXP n 2) = COND (num_coprime (a, n)) (int_of_num 1) (int_of_num 0))
  #|thm JACOBI_MINUS1 = |- ∀ n : num, ODD n ==> jacobi (n - 1, n) = int_pow (int_neg (int_of_num 1)) (DIV (n - 1) 2)
  #|thm JACOBI_MINUS1_CASES = |- ∀ n : num, ODD n ==> jacobi (n - 1, n) = COND (`==` n 1 (num_mod 4)) (int_of_num 1) (int_neg (int_of_num 1))
  #|thm JACOBI_GAUSS_LEMMA = |- ∀ a p : num, prime p ∧ ¬(p = 2) ==> jacobi (a, p) = COND (num_coprime (a, p)) (int_pow (int_neg (int_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 (DIV (p - 1) 2)) ∧ DIV (p - 1) 2 < MOD (a * x) p) x)))) (int_of_num 0)
  #|thm JACOBI_OF_2 = |- ∀ n : num, jacobi (2, n) = COND (EVEN n) (int_of_num 0) (int_pow (int_neg (int_of_num 1)) (DIV (EXP n 2 - 1) 8))
  #|thm JACOBI_OF_2_CASES = |- ∀ n : num, jacobi (2, n) = COND (EVEN n) (int_of_num 0) (COND (`==` n 1 (num_mod 8) ∨ `==` n 7 (num_mod 8)) (int_of_num 1) (int_neg (int_of_num 1)))
  #|thm JACOBI_RECIPROCITY_ALT = |- ∀ m n : num, ODD m ∧ ODD n ==> int_mul (jacobi (m, n)) (jacobi (n, m)) = COND (num_coprime (m, n)) (int_pow (int_neg (int_of_num 1)) (DIV (m - 1) 2 * DIV (n - 1) 2)) (int_of_num 0)
  #|thm JACOBI_RECIPROCITY = |- ∀ m n : num, ODD m ∧ ODD n ==> jacobi (n, m) = COND (num_coprime (m, n)) (int_mul (int_pow (int_neg (int_of_num 1)) (DIV (m - 1) 2 * DIV (n - 1) 2)) (jacobi (m, n))) (int_of_num 0)
  #|thm JACOBI_EQ_1 = |- ∀ n a : num, num_coprime (a, n) ∧ (∃ x : num, `==` (EXP x 2) a (num_mod n)) ==> jacobi (a, n) = int_of_num 1
  #|thm JACOBI_NE_MINUS1 = |- ∀ n a : num, (∃ x : num, `==` (EXP x 2) a (num_mod n)) ==> ¬(jacobi (a, n) = int_neg (int_of_num 1))
  #|thm int_jacobi = |- ∀ a n : int, int_jacobi (a, n) = COND (n = int_of_num 0) (int_of_num 0) (jacobi (num_of_int (rem a n), num_of_int (int_abs n)))
  #|thm INT_JACOBI_RNEG = |- ∀ a n : int, int_jacobi (a, int_neg n) = int_jacobi (a, n)
  #|thm INT_JACOBI_RABS = |- ∀ a n : int, int_jacobi (a, int_abs n) = int_jacobi (a, n)
  #|thm INT_JACOBI_NUMS = |- ∀ a n : num, int_jacobi (int_of_num a, int_of_num n) = COND (n = 0 ∧ a = 1) (int_of_num 0) (jacobi (a, n))
  #|thm INT_JACOBI_BOUND = |- ∀ a n : int, int_le (int_abs (int_jacobi (a, n))) (int_of_num 1)
  #|thm INT_JACOBI_CASES = |- ∀ a n : int, int_jacobi (a, n) = int_neg (int_of_num 1) ∨ int_jacobi (a, n) = int_of_num 0 ∨ int_jacobi (a, n) = int_of_num 1
  #|thm INT_JACOBI_CONG = |- ∀ a b n : int, `==` a b (int_mod n) ==> int_jacobi (a, n) = int_jacobi (b, n)
  #|thm INT_JACOBI_REM_GEN = |- ∀ a m n : int, int_divides n m ==> int_jacobi (rem a m, n) = int_jacobi (a, n)
  #|thm INT_JACOBI_REM = |- ∀ a n : int, int_jacobi (rem a n, n) = int_jacobi (a, n)
  #|thm INT_JACOBI_1 = |- (∀ n : int, int_jacobi (int_of_num 1, n) = COND (n = int_of_num 0) (int_of_num 0) (int_of_num 1)) ∧ (∀ a : int, int_jacobi (a, int_of_num 1) = int_of_num 1)
  #|thm INT_JACOBI_0 = |- (∀ n : int, int_jacobi (int_of_num 0, n) = COND (int_abs n = int_of_num 1) (int_of_num 1) (int_of_num 0)) ∧ (∀ a : int, int_jacobi (a, int_of_num 0) = int_of_num 0)
  #|thm INT_JACOBI_RMUL = |- ∀ a m n : int, int_jacobi (a, int_mul m n) = int_mul (int_jacobi (a, m)) (int_jacobi (a, n))
  #|thm INT_JACOBI_LMUL = |- ∀ a b n : int, int_jacobi (int_mul a b, n) = int_mul (int_jacobi (a, n)) (int_jacobi (b, n))
  #|thm INT_JACOBI_RPOW = |- ∀ a n : int, ∀ k : num, int_jacobi (a, int_pow n k) = int_pow (int_jacobi (a, n)) k
  #|thm INT_JACOBI_LPOW = |- ∀ a n : int, ∀ k : num, int_jacobi (int_pow a k, n) = COND (n = int_of_num 0) (int_of_num 0) (int_pow (int_jacobi (a, n)) k)
  #|thm INT_JACOBI_2 = |- ∀ a : int, int_jacobi (a, int_of_num 2) = rem a (int_of_num 2)
  #|thm INT_JACOBI_POW_2 = |- ∀ a : int, ∀ k : num, int_jacobi (a, int_pow (int_of_num 2) k) = COND (k = 0) (int_of_num 1) (rem a (int_of_num 2))
  #|thm INT_JACOBI_EQ_0 = |- ∀ a n : int, int_jacobi (a, n) = int_of_num 0 <=> int_coprime (a, n) ==> n = int_of_num 0
  #|thm INT_JACOBI_MINUS1 = |- ∀ n : int, ¬int_divides (int_of_num 2) n ==> int_jacobi (int_neg (int_of_num 1), n) = COND (`==` (int_abs n) (int_of_num 1) (int_mod (int_of_num 4))) (int_of_num 1) (int_neg (int_of_num 1))
  #|thm INT_JACOBI_OF_2 = |- ∀ n : int, int_jacobi (int_of_num 2, n) = COND (int_divides (int_of_num 2) n) (int_of_num 0) (COND (`==` (int_abs n) (int_of_num 1) (int_mod (int_of_num 8)) ∨ `==` (int_abs n) (int_of_num 7) (int_mod (int_of_num 8))) (int_of_num 1) (int_neg (int_of_num 1)))
  #|thm INT_JACOBI_LNEG = [a : int] |- ∀ n : int, ¬int_divides (int_of_num 2) n ==> int_jacobi (int_neg a, n) = COND (`==` (int_abs n) (int_of_num 1) (int_mod (int_of_num 4))) (int_jacobi (a, n)) (int_neg (int_jacobi (a, n)))
  #|thm INT_JACOBI_SQUARED = |- (∀ a n : int, int_jacobi (int_pow a 2, n) = COND (int_coprime (a, n) ∧ ¬(n = int_of_num 0)) (int_of_num 1) (int_of_num 0)) ∧ (∀ a n : int, int_jacobi (a, int_pow n 2) = COND (int_coprime (a, n) ∧ ¬(n = int_of_num 0)) (int_of_num 1) (int_of_num 0))
  #|
  #|state pair_def jacobi
  #|state pair_def int_jacobi

///|
fn init {
  @theory.register_interface("Library/jacobi", theory_interface)
}
