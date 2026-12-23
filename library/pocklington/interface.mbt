// Checked-in human-readable theory interface for Library/pocklington.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/pocklington`.

///|
pub let theory_interface : String =
  #|theory "Library/pocklington"
  #|
  #|const inverse_mod : num -> num -> num
  #|const squarefree : num -> bool
  #|const phi : num -> num
  #|const order : num -> num -> num
  #|const primefact : list(num) -> num -> bool
  #|
  #|def inverse_mod = (λ _v1 _v2 : num, COND (_v1 <= 1) 1 (`@` (λ y : num, y < _v1 ∧ `==` (_v2 * y) (num_gcd (_v1, _v2)) (num_mod _v1))))
  #|def squarefree = (λ _v1 : num, ∀ m : num, num_divides (EXP m 2) _v1 ==> m = 1)
  #|def phi = (λ _v1 : num, CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m <= _v1 ∧ num_coprime (m, _v1)) m)))
  #|def order = (λ _v1 _v2 : num, `@` (λ d : num, ∀ k : num, `==` (EXP _v2 k) 1 (num_mod _v1) <=> num_divides d k))
  #|def primefact = (λ _v1 : list(num), λ _v2 : num, ITLIST `*` _v1 1 = _v2 ∧ (∀ p : num, MEM p _v1 ==> prime p))
  #|
  #|thm nat_mod_lemma = |- ∀ x y n : num, `==` x y (num_mod n) ∧ y <= x ==> (∃ q : num, x = y + n * q)
  #|thm nat_mod = |- ∀ x y n : num, num_mod n x y <=> (∃ q1 q2 : num, x + n * q1 = y + n * q2)
  #|thm FINITE_NUMBER_SEGMENT = |- ∀ n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m < n) m)) (n - 1)
  #|thm CONG_MOD_0 = |- ∀ x y : num, `==` x y (num_mod 0) <=> x = y
  #|thm CONG_MOD_1 = |- ∀ x y : num, `==` x y (num_mod 1)
  #|thm CONG_MOD_2 = |- ∀ a b : num, `==` a b (num_mod 2) <=> EVEN a <=> EVEN b
  #|thm CONG_MOD_2_ALT = |- ∀ a b : num, `==` a b (num_mod 2) <=> ODD a <=> ODD b
  #|thm CONG_0 = |- ∀ x n : num, `==` x 0 (num_mod n) <=> num_divides n x
  #|thm CONG_SUB_CASES = |- ∀ x y n : num, `==` x y (num_mod n) <=> COND (x <= y) (`==` (y - x) 0 (num_mod n)) (`==` (x - y) 0 (num_mod n))
  #|thm CONG_MINUS1 = |- ∀ a n : num, `==` a (n - 1) (num_mod n) <=> n = 0 ∧ a = 0 ∨ num_divides n (a + 1)
  #|thm CONG_MINUS1_SQUARED = |- ∀ p : num, `==` (EXP (p - 1) 2) 1 (num_mod p) <=> ¬(p = 0)
  #|thm CONG_CASES = |- ∀ x y n : num, `==` x y (num_mod n) <=> (∃ q : num, x = q * n + y) ∨ (∃ q : num, y = q * n + x)
  #|thm CONG_CASE = |- ∀ n a x : num, a < n ==> (`==` x a (num_mod n) <=> (∃ q : num, x = q * n + a))
  #|thm CONG_MULT_LCANCEL = |- ∀ a n x y : num, num_coprime (a, n) ∧ `==` (a * x) (a * y) (num_mod n) ==> `==` x y (num_mod n)
  #|thm CONG_MULT_RCANCEL = |- ∀ a n x y : num, num_coprime (a, n) ∧ `==` (x * a) (y * a) (num_mod n) ==> `==` x y (num_mod n)
  #|thm CONG_REFL = |- ∀ x n : num, `==` x x (num_mod n)
  #|thm EQ_IMP_CONG = |- ∀ a b n : num, a = b ==> `==` a b (num_mod n)
  #|thm CONG_SYM = |- ∀ x y n : num, `==` x y (num_mod n) <=> `==` y x (num_mod n)
  #|thm CONG_TRANS = |- ∀ x y z n : num, `==` x y (num_mod n) ∧ `==` y z (num_mod n) ==> `==` x z (num_mod n)
  #|thm CONG_ADD = [n : num] |- ∀ x x' y y' : num, `==` x x' (num_mod n) ∧ `==` y y' (num_mod n) ==> `==` (x + y) (x' + y') (num_mod n)
  #|thm CONG_MULT = [n : num] |- ∀ x x' y y' : num, `==` x x' (num_mod n) ∧ `==` y y' (num_mod n) ==> `==` (x * y) (x' * y') (num_mod n)
  #|thm CONG_MULT_1 = |- ∀ n x y : num, `==` x 1 (num_mod n) ∧ `==` y 1 (num_mod n) ==> `==` (x * y) 1 (num_mod n)
  #|thm CONG_EXP = |- ∀ n k x y : num, `==` x y (num_mod n) ==> `==` (EXP x k) (EXP y k) (num_mod n)
  #|thm CONG_EXP_1 = |- ∀ x n k : num, `==` x 1 (num_mod n) ==> `==` (EXP x k) 1 (num_mod n)
  #|thm CONG_SUB = [n : num] |- ∀ x x' y y' : num, `==` x x' (num_mod n) ∧ `==` y y' (num_mod n) ∧ y <= x ∧ y' <= x' ==> `==` (x - y) (x' - y') (num_mod n)
  #|thm CONG_MULT_LCANCEL_EQ = |- ∀ a n x y : num, num_coprime (a, n) ==> (`==` (a * x) (a * y) (num_mod n) <=> `==` x y (num_mod n))
  #|thm CONG_MULT_RCANCEL_EQ = |- ∀ a n x y : num, num_coprime (a, n) ==> (`==` (x * a) (y * a) (num_mod n) <=> `==` x y (num_mod n))
  #|thm CONG_ADD_LCANCEL_EQ = |- ∀ a n x y : num, `==` (a + x) (a + y) (num_mod n) <=> `==` x y (num_mod n)
  #|thm CONG_ADD_RCANCEL_EQ = |- ∀ a n x y : num, `==` (x + a) (y + a) (num_mod n) <=> `==` x y (num_mod n)
  #|thm CONG_ADD_RCANCEL = |- ∀ a n x y : num, `==` (x + a) (y + a) (num_mod n) ==> `==` x y (num_mod n)
  #|thm CONG_ADD_LCANCEL = |- ∀ a n x y : num, `==` (a + x) (a + y) (num_mod n) ==> `==` x y (num_mod n)
  #|thm CONG_ADD_LCANCEL_EQ_0 = |- ∀ a n x : num, `==` (a + x) a (num_mod n) <=> `==` x 0 (num_mod n)
  #|thm CONG_ADD_RCANCEL_EQ_0 = |- ∀ a n x : num, `==` (x + a) a (num_mod n) <=> `==` x 0 (num_mod n)
  #|thm CONG_MULT_LCANCEL_ALL = |- ∀ a x y n : num, `==` (a * x) (a * y) (num_mod (a * n)) <=> a = 0 ∨ `==` x y (num_mod n)
  #|thm CONG_LMUL = |- ∀ a x y n : num, `==` x y (num_mod n) ==> `==` (a * x) (a * y) (num_mod n)
  #|thm CONG_RMUL = |- ∀ x y a n : num, `==` x y (num_mod n) ==> `==` (x * a) (y * a) (num_mod n)
  #|thm CONG_IMP_EQ = |- ∀ x y n : num, x < n ∧ y < n ∧ `==` x y (num_mod n) ==> x = y
  #|thm CONG_DIVIDES_MODULUS = |- ∀ x y m n : num, `==` x y (num_mod m) ∧ num_divides n m ==> `==` x y (num_mod n)
  #|thm CONG_0_DIVIDES = |- ∀ n x : num, `==` x 0 (num_mod n) <=> num_divides n x
  #|thm CONG_1_DIVIDES = |- ∀ n x : num, `==` x 1 (num_mod n) ==> num_divides n (x - 1)
  #|thm CONG_1_DIVIDES_EQ = |- ∀ n x : num, `==` x 1 (num_mod n) <=> (x = 0 ==> n = 1) ∧ num_divides n (x - 1)
  #|thm CONG_DIVIDES = |- ∀ x y n : num, `==` x y (num_mod n) ==> (num_divides n x <=> num_divides n y)
  #|thm CONG_COPRIME = |- ∀ x y n : num, `==` x y (num_mod n) ==> (num_coprime (n, x) <=> num_coprime (n, y))
  #|thm CONG_GCD_RIGHT = |- ∀ x y n : num, `==` x y (num_mod n) ==> num_gcd (n, x) = num_gcd (n, y)
  #|thm CONG_GCD_LEFT = |- ∀ x y n : num, `==` x y (num_mod n) ==> num_gcd (x, n) = num_gcd (y, n)
  #|thm CONG_MOD = |- ∀ a n : num, `==` (MOD a n) a (num_mod n)
  #|thm MOD_MULT_CONG = |- ∀ a b x y : num, `==` (MOD x (a * b)) y (num_mod a) <=> `==` x y (num_mod a)
  #|thm CONG_MOD_LT = [x : num, n : num] |- ∀ y : num, y < n ==> (MOD x n = y <=> `==` x y (num_mod n))
  #|thm MOD_UNIQUE = |- ∀ m n p : num, MOD m n = p <=> (n = 0 ∧ m = p ∨ p < n) ∧ `==` m p (num_mod n)
  #|thm CONG_DIV = |- ∀ m n a b : num, ¬(m = 0) ∧ `==` a (m * b) (num_mod (m * n)) ==> `==` (DIV a m) b (num_mod n)
  #|thm CONG_DIV_COPRIME = |- ∀ m n a b : num, num_coprime (m, n) ∧ num_divides m a ∧ `==` a (m * b) (num_mod n) ==> `==` (DIV a m) b (num_mod n)
  #|thm CONG_SQUARE_1_PRIME_POWER = |- ∀ p k x : num, prime p ∧ ¬(p = 2) ==> (`==` (EXP x 2) 1 (num_mod (EXP p k)) <=> `==` x 1 (num_mod (EXP p k)) ∨ `==` x (EXP p k - 1) (num_mod (EXP p k)))
  #|thm CONG_LT = |- ∀ x y n : num, y < n ==> (`==` x y (num_mod n) <=> (∃ d : num, x = d * n + y))
  #|thm CONG_LE = |- ∀ x y n : num, y <= x ==> (`==` x y (num_mod n) <=> (∃ q : num, x = q * n + y))
  #|thm CONG_TO_1 = |- ∀ a n : num, `==` a 1 (num_mod n) <=> a = 0 ∧ n = 1 ∨ (∃ m : num, a = 1 + m * n)
  #|thm EVEN_MOD_2 = [n : num] |- EVEN n <=> `==` n 0 (num_mod 2)
  #|thm ODD_MOD_2 = [n : num] |- ODD n <=> `==` n 1 (num_mod 2)
  #|thm CONG_SOLVE_EQ = |- ∀ n a b : num, (∃ x : num, `==` (a * x) b (num_mod n)) <=> num_divides (num_gcd (a, n)) b
  #|thm CONG_SOLVE_LT_EQ = |- ∀ n a b : num, (∃ x : num, x < n ∧ `==` (a * x) b (num_mod n)) <=> ¬(n = 0) ∧ num_divides (num_gcd (a, n)) b
  #|thm CONG_SOLVE = |- ∀ a b n : num, num_coprime (a, n) ==> (∃ x : num, `==` (a * x) b (num_mod n))
  #|thm CONG_SOLVE_UNIQUE = |- ∀ a b n : num, num_coprime (a, n) ∧ ¬(n = 0) ==> (∃! x : num, x < n ∧ `==` (a * x) b (num_mod n))
  #|thm CONG_SOLVE_UNIQUE_NONTRIVIAL = |- ∀ a p x : num, prime p ∧ num_coprime (p, a) ∧ 0 < x ∧ x < p ==> (∃! y : num, 0 < y ∧ y < p ∧ `==` (x * y) a (num_mod p))
  #|thm CONG_UNIQUE_INVERSE_PRIME = |- ∀ p x : num, prime p ∧ 0 < x ∧ x < p ==> (∃! y : num, 0 < y ∧ y < p ∧ `==` (x * y) 1 (num_mod p))
  #|thm COUNT_CONG_SOLVE_SIMPLE = |- ∀ m n b : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < m * n ∧ `==` x b (num_mod n)) x)) (COND (n = 0) 0 m)
  #|thm COUNT_CONG_SOLVE_GEN = |- ∀ m n a b : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < m * n ∧ `==` (a * x) b (num_mod n)) x)) (COND (¬(n = 0) ∧ num_divides (num_gcd (n, a)) b) (m * num_gcd (n, a)) 0)
  #|thm COUNT_CONG_SOLVE = |- ∀ n a b : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (a * x) b (num_mod n)) x)) (COND (¬(n = 0) ∧ num_divides (num_gcd (n, a)) b) (num_gcd (n, a)) 0)
  #|thm CONG_CHINESE = [x : num, y : num, a : num, b : num] |- num_coprime (a, b) ∧ `==` x y (num_mod a) ∧ `==` x y (num_mod b) ==> `==` x y (num_mod (a * b))
  #|thm CHINESE_REMAINDER_UNIQUE = |- ∀ a b m n : num, num_coprime (a, b) ∧ ¬(a = 0) ∧ ¬(b = 0) ==> (∃! x : num, x < a * b ∧ `==` x m (num_mod a) ∧ `==` x n (num_mod b))
  #|thm CHINESE_REMAINDER_COPRIME_UNIQUE = |- ∀ a b m n : num, num_coprime (a, b) ∧ ¬(a = 0) ∧ ¬(b = 0) ∧ num_coprime (m, a) ∧ num_coprime (n, b) ==> (∃! x : num, num_coprime (x, a * b) ∧ x < a * b ∧ `==` x m (num_mod a) ∧ `==` x n (num_mod b))
  #|thm CHINESE_REMAINDER_USUAL = |- ∀ a b u v : num, num_coprime (a, b) ==> (∃ x : num, `==` x u (num_mod a) ∧ `==` x v (num_mod b))
  #|thm CONG_CHINESE_EQ = |- ∀ a b x y : num, num_coprime (a, b) ==> (`==` x y (num_mod (a * b)) <=> `==` x y (num_mod a) ∧ `==` x y (num_mod b))
  #|thm CHINESE_REMAINDER_COUNT = |- ∀ P Q R : num -> bool, ∀ a b m n : num, num_coprime (a, b) ∧ (∀ x : num, x < a * b ==> (R x <=> P (MOD x a) ∧ Q (MOD x b))) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < a ∧ P x) x)) m ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : num, ∃ x : num, SETSPEC `GEN%PVAR%2` (x < b ∧ Q x) x)) n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%3` : num, ∃ x : num, SETSPEC `GEN%PVAR%3` (x < a * b ∧ R x) x)) (m * n)
  #|thm CHINESE_REMAINDER_COPRIME_COUNT = |- ∀ P Q R : num -> bool, ∀ a b m n : num, num_coprime (a, b) ∧ (∀ x : num, x < a * b ==> (R x <=> P (MOD x a) ∧ Q (MOD x b))) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < a ∧ num_coprime (a, x) ∧ P x) x)) m ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : num, ∃ x : num, SETSPEC `GEN%PVAR%2` (x < b ∧ num_coprime (b, x) ∧ Q x) x)) n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%3` : num, ∃ x : num, SETSPEC `GEN%PVAR%3` (x < a * b ∧ num_coprime (a * b, x) ∧ R x) x)) (m * n)
  #|thm COUNT_ROOTS_MODULO_COPRIME = |- ∀ a b k m n : num, num_coprime (a, b) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < a ∧ `==` (EXP x k) 1 (num_mod a)) x)) m ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : num, ∃ x : num, SETSPEC `GEN%PVAR%2` (x < b ∧ `==` (EXP x k) 1 (num_mod b)) x)) n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%3` : num, ∃ x : num, SETSPEC `GEN%PVAR%3` (x < a * b ∧ `==` (EXP x k) 1 (num_mod (a * b))) x)) (m * n)
  #|thm inverse_mod = |- ∀ x n : num, inverse_mod n x = COND (n <= 1) 1 (`@` (λ y : num, y < n ∧ `==` (x * y) (num_gcd (n, x)) (num_mod n)))
  #|thm INVERSE_MOD_BOUND = |- ∀ n x : num, inverse_mod n x < n <=> 2 <= n
  #|thm INVERSE_MOD_RMUL_GEN = |- ∀ n x : num, `==` (x * inverse_mod n x) (num_gcd (n, x)) (num_mod n)
  #|thm INVERSE_MOD_LMUL_GEN = |- ∀ n x : num, `==` (inverse_mod n x * x) (num_gcd (n, x)) (num_mod n)
  #|thm INVERSE_MOD_RMUL_EQ = |- ∀ n x : num, `==` (x * inverse_mod n x) 1 (num_mod n) <=> num_coprime (n, x)
  #|thm INVERSE_MOD_LMUL_EQ = |- ∀ n x : num, `==` (inverse_mod n x * x) 1 (num_mod n) <=> num_coprime (n, x)
  #|thm INVERSE_MOD_LMUL = |- ∀ n x : num, num_coprime (n, x) ==> `==` (inverse_mod n x * x) 1 (num_mod n)
  #|thm INVERSE_MOD_RMUL = |- ∀ n x : num, num_coprime (n, x) ==> `==` (x * inverse_mod n x) 1 (num_mod n)
  #|thm INVERSE_MOD_UNIQUE = |- ∀ n a x : num, `==` (a * x) 1 (num_mod n) ∧ x <= n ∧ ¬(n = 1 ∧ x = 0) ==> inverse_mod n a = x
  #|thm INVERSE_MOD_1 = |- ∀ n : num, inverse_mod n 1 = 1
  #|thm INVERSE_MOD_CONG = |- ∀ n x y : num, `==` x y (num_mod n) ==> inverse_mod n x = inverse_mod n y
  #|thm INVERSE_MOD_INVERSE_MOD_CONG = |- ∀ n x : num, num_coprime (n, x) ==> `==` (inverse_mod n (inverse_mod n x)) x (num_mod n)
  #|thm INVERSE_MOD_INVERSE_MOD = |- ∀ n x : num, num_coprime (n, x) ∧ 1 <= x ∧ x <= n ==> inverse_mod n (inverse_mod n x) = x
  #|thm INVERSE_MOD_NONZERO_ALT = |- ∀ n a : num, ¬num_divides n a ==> ¬(inverse_mod n a = 0)
  #|thm INVERSE_MOD_NONZERO = |- ∀ n a : num, num_coprime (n, a) ==> ¬(inverse_mod n a = 0)
  #|thm INVERSE_MOD_BOUND_LE = |- ∀ n a : num, inverse_mod n a <= n <=> ¬(n = 0)
  #|thm INVERSE_MOD_INVERSION = |- ∀ m n : num, num_coprime (m, n) ==> m * inverse_mod n m + n * inverse_mod m n = m * n + 1
  #|thm squarefree = |- ∀ n : num, squarefree n <=> (∀ m : num, num_divides (EXP m 2) n ==> m = 1)
  #|thm SQUAREFREE_0 = |- ¬squarefree 0
  #|thm SQUAREFREE_1 = |- squarefree 1
  #|thm SQUAREFREE_IMP_NZ = |- ∀ n : num, squarefree n ==> ¬(n = 0)
  #|thm SQUAREFREE_PRIME = |- ∀ n : num, squarefree n <=> (∀ p : num, prime p ==> ¬num_divides (EXP p 2) n)
  #|thm SQUAREFREE_PRIME_DIVISOR = |- ∀ n : num, squarefree n <=> (∀ p : num, prime p ∧ num_divides p n ==> ¬num_divides (EXP p 2) n)
  #|thm SQUAREFREE_INDEX = |- ∀ n : num, squarefree n <=> ¬(n = 0) ∧ (∀ m : num, index m n <= 1)
  #|thm SQUAREFREE_PRIME_INDEX = |- ∀ n : num, squarefree n <=> ¬(n = 0) ∧ (∀ p : num, prime p ==> index p n <= 1)
  #|thm SQUAREFREE_COPRIME = |- ∀ n : num, squarefree n <=> (∀ a b : num, a * b = n ==> num_coprime (a, b))
  #|thm SQUAREFREE_COPRIME_DIVISORS = |- ∀ n : num, squarefree n <=> (∀ a b : num, num_divides (a * b) n ==> num_coprime (a, b))
  #|thm SQUAREFREE_DIVISOR = |- ∀ m n : num, squarefree n ∧ num_divides m n ==> squarefree m
  #|thm PRIME_IMP_SQUAREFREE = |- ∀ p : num, prime p ==> squarefree p
  #|thm SQUAREFREE_MUL = |- ∀ m n : num, squarefree (m * n) <=> num_coprime (m, n) ∧ squarefree m ∧ squarefree n
  #|thm SQUAREFREE_EXP = |- ∀ n k : num, squarefree (EXP n k) <=> n = 1 ∨ k = 0 ∨ squarefree n ∧ k = 1
  #|thm SQUAREFREE_DIVIDES = |- ∀ q n : num, squarefree q ==> (num_divides q n <=> (∀ p : num, prime p ∧ num_divides p q ==> num_divides p n))
  #|thm SQUAREFREE_DIVEXP = |- ∀ n q x : num, squarefree q ∧ num_divides q (EXP x n) ==> num_divides q x
  #|thm SQUAREFREE_DIVEXP_EQ = |- ∀ n q x : num, squarefree q ∧ ¬(n = 0) ==> (num_divides q (EXP x n) <=> num_divides q x)
  #|thm SQUAREFREE = |- ∀ n : num, squarefree n <=> ¬(n = 0) ∧ (∀ m k : num, num_divides n (EXP m k) ==> num_divides n m)
  #|thm SQUAREFREE_ALT = |- ∀ n : num, squarefree n <=> ¬(n = 0) ∧ (∀ m : num, num_divides n (EXP m 2) ==> num_divides n m)
  #|thm SQUAREFREE_GCD = |- ∀ m n : num, squarefree m ∨ squarefree n ==> squarefree (num_gcd (m, n))
  #|thm SQUAREFREE_GCD_SQUARE = |- ∀ n : num, squarefree n <=> (∀ x : num, num_divides (num_gcd (EXP x 2, n)) x)
  #|thm SQUAREFREE_NPRODUCT = |- ∀ s : num -> bool, FINITE s ==> (squarefree (nproduct s (λ n : num, n)) <=> pairwise (λ a b : num, num_coprime (a, b)) s ∧ (∀ n : num, IN n s ==> squarefree n))
  #|thm SQUAREFREE_EXPAND = |- ∀ n : num, squarefree n ==> nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, p) = n
  #|thm SQUAREFREE_EXPAND_EQ = |- ∀ n : num, squarefree n <=> ¬(n = 0) ∧ nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, p) = n
  #|thm SQUAREFREE_DECOMPOSITION = |- ∀ n : num, ∃ m r : num, squarefree m ∧ m * EXP r 2 = n
  #|thm CONG_MOD_SQUAREFREE = |- ∀ n a b : num, squarefree n ∧ (∀ p : num, prime p ∧ num_divides p n ==> `==` a b (num_mod p)) ==> `==` a b (num_mod n)
  #|thm CONG_MOD_SQUAREFREE_EQ = |- ∀ n a b : num, squarefree n ==> (`==` a b (num_mod n) <=> (∀ p : num, prime p ∧ num_divides p n ==> `==` a b (num_mod p)))
  #|thm phi = |- ∀ n : num, phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m <= n ∧ num_coprime (m, n)) m))
  #|thm PHI_ALT = [n : num] |- phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (num_coprime (m, n) ∧ m < n) m))
  #|thm PHI_FINITE_LEMMA = |- ∀ n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (num_coprime (m, n) ∧ m < n) m))
  #|thm PHI_ANOTHER = |- ∀ n : num, ¬(n = 1) ==> phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m < n ∧ num_coprime (m, n)) m))
  #|thm PHI_LIMIT = |- ∀ n : num, phi n <= n
  #|thm PHI_LIMIT_STRONG = |- ∀ n : num, ¬(n = 1) ==> phi n <= n - 1
  #|thm PHI_0 = |- phi 0 = 0
  #|thm PHI_1 = |- phi 1 = 1
  #|thm PHI_LOWERBOUND_1_STRONG = |- ∀ n : num, 1 <= n ==> 1 <= phi n
  #|thm PHI_LOWERBOUND_1 = |- ∀ n : num, 2 <= n ==> 1 <= phi n
  #|thm PHI_LOWERBOUND_2 = |- ∀ n : num, 3 <= n ==> 2 <= phi n
  #|thm PHI_EQ_0 = |- ∀ n : num, phi n = 0 <=> n = 0
  #|thm PHI_PRIME_EQ = |- ∀ n : num, phi n = n - 1 ∧ ¬(n = 0) ∧ ¬(n = 1) <=> prime n
  #|thm PHI_PRIME = |- ∀ p : num, prime p ==> phi p = p - 1
  #|thm PHI_PRIMEPOW_SUC = |- ∀ p k : num, prime p ==> phi (EXP p (k + 1)) = EXP p (k + 1) - EXP p k
  #|thm PHI_PRIMEPOW = |- ∀ p k : num, prime p ==> phi (EXP p k) = COND (k = 0) 1 (EXP p k - EXP p (k - 1))
  #|thm PHI_PRIMEPOW_ALT = |- ∀ p k : num, prime p ==> phi (EXP p k) = COND (k = 0) 1 (EXP p (k - 1) * (p - 1))
  #|thm PHI_2 = |- phi 2 = 1
  #|thm PHI_MULTIPLICATIVE = |- ∀ a b : num, num_coprime (a, b) ==> phi (a * b) = phi a * phi b
  #|thm EVEN_PHI = |- ∀ n : num, 3 <= n ==> EVEN (phi n)
  #|thm EVEN_PHI_EQ = |- ∀ n : num, EVEN (phi n) <=> n = 0 ∨ 3 <= n
  #|thm ODD_PHI_EQ = |- ∀ n : num, ODD (phi n) <=> n = 1 ∨ n = 2
  #|thm PHI_EQ_PRIME = |- ∀ p : num, phi p = p - 1 <=> p = 0 ∨ prime p
  #|thm PHI_LIMIT_COMPOSITE = |- ∀ n : num, ¬prime n ∧ ¬(n = 0) ∧ ¬(n = 1) ==> phi n < n - 1
  #|thm NPRODUCT_MOD = |- ∀ s : 'A -> bool, ∀ a : 'A -> num, ∀ n : num, FINITE s ∧ ¬(n = 0) ==> `==` (nproduct s (λ m : 'A, MOD (a m) n)) (nproduct s a) (num_mod n)
  #|thm NPRODUCT_CMUL = |- ∀ s : '?1 -> bool, ∀ a : '?1 -> num, ∀ c : num, FINITE s ==> nproduct s (λ m : '?1, c * a m) = EXP c (CARD s) * nproduct s a
  #|thm ITERATE_OVER_COPRIME = |- ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ n k : num, monoidal op ∧ num_coprime (k, n) ∧ (∀ x y : num, `==` x y (num_mod n) ==> f x = f y) ==> iterate op (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_coprime (d, n) ∧ d < n) d)) (λ m : num, f (k * m)) = iterate op (GSPEC (λ `GEN%PVAR%2` : num, ∃ d : num, SETSPEC `GEN%PVAR%2` (num_coprime (d, n) ∧ d < n) d)) f
  #|thm ITERATE_ITERATE_DIVISORS = |- ∀ op : 'A -> 'A -> 'A, ∀ f : num -> num -> 'A, ∀ x : num, monoidal op ==> iterate op (`..` 1 x) (λ n : num, iterate op (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (f n)) = iterate op (`..` 1 x) (λ n : num, iterate op (`..` 1 (DIV x n)) (λ k : num, f (k * n) n))
  #|thm FERMAT_LITTLE = |- ∀ a n : num, num_coprime (a, n) ==> `==` (EXP a (phi n)) 1 (num_mod n)
  #|thm FERMAT_LITTLE_PRIME = |- ∀ a p : num, prime p ∧ num_coprime (a, p) ==> `==` (EXP a (p - 1)) 1 (num_mod p)
  #|thm LUCAS_COPRIME_LEMMA = |- ∀ m n a : num, ¬(m = 0) ∧ `==` (EXP a m) 1 (num_mod n) ==> num_coprime (a, n)
  #|thm LUCAS_WEAK = |- ∀ a n : num, 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ m : num, 0 < m ∧ m < n - 1 ==> ¬`==` (EXP a m) 1 (num_mod n)) ==> prime n
  #|thm LUCAS = |- ∀ a n : num, 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ p : num, prime p ∧ num_divides p (n - 1) ==> ¬`==` (EXP a (DIV (n - 1) p)) 1 (num_mod n)) ==> prime n
  #|thm order = |- ∀ a n : num, order n a = `@` (λ d : num, ∀ k : num, `==` (EXP a k) 1 (num_mod n) <=> num_divides d k)
  #|thm EXP_ITER = |- ∀ x n : num, EXP x n = ITER n (λ y : num, x * y) 1
  #|thm ORDER_DIVIDES = |- ∀ n a d : num, `==` (EXP a d) 1 (num_mod n) <=> num_divides (order n a) d
  #|thm ORDER = |- ∀ n a : num, `==` (EXP a (order n a)) 1 (num_mod n)
  #|thm ORDER_UNIQUE_ALT = |- ∀ n a d : num, order n a = d <=> (∀ k : num, `==` (EXP a k) 1 (num_mod n) <=> num_divides d k)
  #|thm ORDER_MINIMAL = |- ∀ n a m : num, 0 < m ∧ m < order n a ==> ¬`==` (EXP a m) 1 (num_mod n)
  #|thm ORDER_WORKS = |- ∀ n a : num, `==` (EXP a (order n a)) 1 (num_mod n) ∧ (∀ m : num, 0 < m ∧ m < order n a ==> ¬`==` (EXP a m) 1 (num_mod n))
  #|thm ORDER_1 = |- ∀ n : num, order n 1 = 1
  #|thm ORDER_EQ_0 = |- ∀ n a : num, order n a = 0 <=> ¬num_coprime (n, a)
  #|thm ORDER_EQ_1 = |- ∀ n a : num, order n a = 1 <=> `==` a 1 (num_mod n)
  #|thm ORDER_UNIQUE_PRIME = |- ∀ n a p : num, prime p ==> (order n a = p <=> ¬`==` a 1 (num_mod n) ∧ `==` (EXP a p) 1 (num_mod n))
  #|thm ORDER_CONG = |- ∀ n a b : num, `==` a b (num_mod n) ==> order n a = order n b
  #|thm ORDER_MOD = |- ∀ p n : num, order p (MOD n p) = order p n
  #|thm COPRIME_ORDER = |- ∀ n a : num, num_coprime (n, a) ==> order n a > 0 ∧ `==` (EXP a (order n a)) 1 (num_mod n) ∧ (∀ m : num, 0 < m ∧ m < order n a ==> ¬`==` (EXP a m) 1 (num_mod n))
  #|thm ORDER_DIVIDES_PHI = |- ∀ a n : num, num_coprime (n, a) ==> num_divides (order n a) (phi n)
  #|thm ORDER_LE_PHI = [a : num] |- ∀ n : num, ¬(n = 0) ==> order n a <= phi n
  #|thm ORDER_DIVIDES_EXPDIFF = |- ∀ a n d e : num, num_coprime (n, a) ==> (`==` (EXP a d) (EXP a e) (num_mod n) <=> `==` d e (num_mod (order n a)))
  #|thm ORDER_UNIQUE = |- ∀ n a k : num, 0 < k ∧ `==` (EXP a k) 1 (num_mod n) ∧ (∀ m : num, 0 < m ∧ m < k ==> ¬`==` (EXP a m) 1 (num_mod n)) ==> order n a = k
  #|thm ORDER_MUL_LCM = |- ∀ m n a : num, num_coprime (m, n) ==> order (m * n) a = num_lcm (order m a, order n a)
  #|thm ORDER_EXP_GEN = |- ∀ p a k : num, order p (EXP a k) = COND (k = 0) 1 (DIV (order p a) (num_gcd (order p a, k)))
  #|thm ORDER_EXP = |- ∀ p a k : num, ¬(k = 0) ∧ num_divides k (order p a) ==> order p (EXP a k) = DIV (order p a) k
  #|thm ORDER_INVERSE_MOD = |- ∀ n a : num, num_coprime (n, a) ==> order n (inverse_mod n a) = order n a
  #|thm ORDER_MUL_DIVIDES = |- ∀ p a b : num, num_divides (order p (a * b)) (order p a * order p b)
  #|thm ORDER_MUL_EQ = |- ∀ p a b : num, num_coprime (order p a, order p b) ==> order p (a * b) = order p a * order p b
  #|thm ORDER_LCM_EXISTS = |- ∀ p a b : num, ∃ c : num, order p c = num_lcm (order p a, order p b)
  #|thm ORDER_DIVIDES_MAXIMAL = |- ∀ p : num, ¬(p = 1) ==> (∃ n : num, num_coprime (p, n) ∧ (∀ m : num, num_coprime (p, m) ==> num_divides (order p m) (order p n)))
  #|thm POWER_RESIDUE_MODULO_COPRIME = |- ∀ n a k : num, num_coprime (n, a) ∧ num_coprime (k, phi n) ==> (∃ x : num, `==` (EXP x k) a (num_mod n))
  #|thm POWER_RESIDUE_MODULO_PRIME = |- ∀ p a k : num, prime p ∧ ¬num_divides p a ∧ num_coprime (k, p - 1) ==> (∃ x : num, `==` (EXP x k) a (num_mod p))
  #|thm INJECTIVE_EXP_MODULO = |- ∀ n a b k : num, num_coprime (k, phi n) ∧ num_coprime (n, a) ∧ num_coprime (n, b) ∧ `==` (EXP a k) (EXP b k) (num_mod n) ==> `==` a b (num_mod n)
  #|thm PRIMITIVE_ROOT_IMP_COPRIME = |- ∀ n g : num, order n g = phi n ==> n = 0 ∨ num_coprime (n, g)
  #|thm PRIMITIVE_ROOT_IMP_PRIME = |- ∀ p g : num, order p g = p - 1 ==> p = 0 ∨ prime p
  #|thm PRIMITIVE_ROOT_IMAGE = |- ∀ n g : num, order n g = phi n ==> IMAGE (λ i : num, MOD (EXP g i) n) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < phi n) i)) = GSPEC (λ `GEN%PVAR%2` : num, ∃ a : num, SETSPEC `GEN%PVAR%2` (num_coprime (a, n) ∧ a < n) a)
  #|thm PRIMITIVE_ROOT_IMAGE_PRIME = |- ∀ p g : num, order p g = p - 1 ==> IMAGE (λ i : num, MOD (EXP g i) p) (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (i < p - 1) i)) = GSPEC (λ `GEN%PVAR%2` : num, ∃ a : num, SETSPEC `GEN%PVAR%2` (0 < a ∧ a < p) a)
  #|thm PRIMITIVE_ROOT_SURJECTIVE = |- ∀ n g a : num, ¬(n = 0) ∧ order n g = phi n ∧ num_coprime (a, n) ==> (∃ m : num, m < phi n ∧ `==` a (EXP g m) (num_mod n))
  #|thm PRIMITIVE_ROOT_SURJECTIVE_ALT = |- ∀ n g a : num, order n g = phi n ∧ num_coprime (a, n) ==> (∃ m : num, `==` a (EXP g m) (num_mod n))
  #|thm PRIMITIVE_ROOT_SURJECTIVE_PRIME = |- ∀ p g a : num, ¬(p = 0) ∧ order p g = p - 1 ∧ num_coprime (a, p) ==> (∃ m : num, m < p - 1 ∧ `==` a (EXP g m) (num_mod p))
  #|thm PRIMITIVE_ROOT_SURJECTIVE_PRIME_ALT = |- ∀ p g a : num, order p g = p - 1 ∧ num_coprime (a, p) ==> (∃ m : num, `==` a (EXP g m) (num_mod p))
  #|thm PRIME_DIVISOR_SQRT = |- ∀ n : num, prime n <=> ¬(n = 1) ∧ (∀ d : num, num_divides d n ∧ EXP d 2 <= n ==> d = 1)
  #|thm PRIME_PRIME_FACTOR_SQRT = |- ∀ n : num, prime n <=> ¬(n = 0) ∧ ¬(n = 1) ∧ ¬(∃ p : num, prime p ∧ num_divides p n ∧ EXP p 2 <= n)
  #|thm POCKLINGTON_LEMMA = |- ∀ a n q r : num, 2 <= n ∧ n - 1 = q * r ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ p : num, prime p ∧ num_divides p q ==> num_coprime (EXP a (DIV (n - 1) p) - 1, n)) ==> (∀ p : num, prime p ∧ num_divides p n ==> `==` p 1 (num_mod q))
  #|thm POCKLINGTON = |- ∀ a n q r : num, 2 <= n ∧ n - 1 = q * r ∧ n <= EXP q 2 ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ p : num, prime p ∧ num_divides p q ==> num_coprime (EXP a (DIV (n - 1) p) - 1, n)) ==> prime n
  #|thm POCKLINGTON_ALT = |- ∀ a n q r : num, 2 <= n ∧ n - 1 = q * r ∧ n <= EXP q 2 ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ p : num, prime p ∧ num_divides p q ==> (∃ b : num, `==` (EXP a (DIV (n - 1) p)) b (num_mod n) ∧ num_coprime (b - 1, n))) ==> prime n
  #|thm primefact = |- ∀ n : num, ∀ ps : list(num), primefact ps n <=> ITLIST `*` ps 1 = n ∧ (∀ p : num, MEM p ps ==> prime p)
  #|thm PRIMEFACT = |- ∀ n : num, ¬(n = 0) ==> (∃ ps : list(num), primefact ps n)
  #|thm PRIMAFACT_CONTAINS = |- ∀ ps : list(num), ∀ n : num, primefact ps n ==> (∀ p : num, prime p ∧ num_divides p n ==> MEM p ps)
  #|thm PRIMEFACT_VARIANT = |- ∀ ps : list(num), ∀ n : num, primefact ps n <=> ITLIST `*` ps 1 = n ∧ ALL prime ps
  #|thm LUCAS_PRIMEFACT = [a : num, ps : list(num), n : num] |- 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ ITLIST `*` ps 1 = n - 1 ∧ ALL (λ p : num, prime p ∧ ¬`==` (EXP a (DIV (n - 1) p)) 1 (num_mod n)) ps ==> prime n
  #|thm POCKLINGTON_PRIMEFACT = [a : num, r : num, b : num, q : num, ps : list(num), n : num] |- 2 <= n ∧ q * r = n - 1 ∧ n <= q * q ==> MOD (EXP a r) n = b ==> ITLIST `*` ps 1 = q ==> MOD (EXP b q) n = 1 ==> ALL (λ p : num, prime p ∧ num_coprime (MOD (EXP b (DIV q p)) n - 1, n)) ps ==> prime n
  #|
  #|state pair_def inverse_mod
  #|state pair_def squarefree
  #|state pair_def phi
  #|state pair_def order
  #|state pair_def primefact

///|
fn init {
  @theory.register_interface("Library/pocklington", theory_interface)
}
