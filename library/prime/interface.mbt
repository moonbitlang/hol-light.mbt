// Checked-in human-readable theory interface for Library/prime.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/prime`.

///|
pub let theory_interface : String =
  #|theory "Library/prime"
  #|
  #|const index : num -> num -> num
  #|
  #|def index = (λ _v1 _v2 : num, COND (_v1 <= 1 ∨ _v2 = 0) 0 (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (1 <= j ∧ num_divides (EXP _v1 j) _v2) j))))
  #|
  #|thm DIVIDES_0 = |- ∀ x : num, num_divides x 0
  #|thm DIVIDES_ZERO = |- ∀ x : num, num_divides 0 x <=> x = 0
  #|thm DIVIDES_1 = |- ∀ x : num, num_divides 1 x
  #|thm DIVIDES_REFL = |- ∀ x : num, num_divides x x
  #|thm DIVIDES_TRANS = |- ∀ a b c : num, num_divides a b ∧ num_divides b c ==> num_divides a c
  #|thm DIVIDES_ADD = |- ∀ d a b : num, num_divides d a ∧ num_divides d b ==> num_divides d (a + b)
  #|thm DIVIDES_SUB_EQ = |- ∀ d a b : num, num_divides d (a - b) <=> a < b ∨ `==` a b (num_mod d)
  #|thm DIVIDES_SUB = |- ∀ d a b : num, num_divides d a ∧ num_divides d b ==> num_divides d (a - b)
  #|thm DIVIDES_SUB_1 = |- ∀ d n : num, num_divides d (n - 1) <=> n = 0 ∨ `==` n 1 (num_mod d)
  #|thm DIVIDES_LMUL = |- ∀ d a x : num, num_divides d a ==> num_divides d (x * a)
  #|thm DIVIDES_RMUL = |- ∀ d a x : num, num_divides d a ==> num_divides d (a * x)
  #|thm DIVIDES_ADD_REVR = |- ∀ d a b : num, num_divides d a ∧ num_divides d (a + b) ==> num_divides d b
  #|thm DIVIDES_ADD_REVL = |- ∀ d a b : num, num_divides d b ∧ num_divides d (a + b) ==> num_divides d a
  #|thm DIVIDES_MUL_L = |- ∀ a b c : num, num_divides a b ==> num_divides (c * a) (c * b)
  #|thm DIVIDES_MUL_R = |- ∀ a b c : num, num_divides a b ==> num_divides (a * c) (b * c)
  #|thm DIVIDES_LMUL2 = |- ∀ d a x : num, num_divides (x * d) a ==> num_divides d a
  #|thm DIVIDES_RMUL2 = |- ∀ d a x : num, num_divides (d * x) a ==> num_divides d a
  #|thm DIVIDES_CMUL2 = |- ∀ a b c : num, num_divides (c * a) (c * b) ∧ ¬(c = 0) ==> num_divides a b
  #|thm DIVIDES_LMUL2_EQ = |- ∀ a b c : num, ¬(c = 0) ==> (num_divides (c * a) (c * b) <=> num_divides a b)
  #|thm DIVIDES_RMUL2_EQ = |- ∀ a b c : num, ¬(c = 0) ==> (num_divides (a * c) (b * c) <=> num_divides a b)
  #|thm DIVIDES_EQ_ZERO = |- ∀ p n : num, n < p ==> (num_divides p n <=> n = 0)
  #|thm DIVIDES_CASES = |- ∀ m n : num, num_divides n m ==> m = 0 ∨ m = n ∨ 2 * n <= m
  #|thm DIVIDES_DIV_NOT = |- ∀ n x q r : num, x = q * n + r ∧ 0 < r ∧ r < n ==> ¬num_divides n x
  #|thm DIVIDES_MUL2 = |- ∀ a b c d : num, num_divides a b ∧ num_divides c d ==> num_divides (a * c) (b * d)
  #|thm DIVIDES_EXP = |- ∀ x y n : num, num_divides x y ==> num_divides (EXP x n) (EXP y n)
  #|thm DIVIDES_EXP2 = |- ∀ n x y : num, ¬(n = 0) ∧ num_divides (EXP x n) y ==> num_divides x y
  #|thm DIVIDES_EXP_LE_IMP = |- ∀ p m n : num, m <= n ==> num_divides (EXP p m) (EXP p n)
  #|thm DIVIDES_EXP_LE = |- ∀ p m n : num, 2 <= p ==> (num_divides (EXP p m) (EXP p n) <=> m <= n)
  #|thm DIVIDES_TRIVIAL_UPPERBOUND = |- ∀ p n : num, ¬(n = 0) ∧ 2 <= p ==> ¬num_divides (EXP p n) n
  #|thm DIVIDES_FACT = |- ∀ n p : num, 1 <= p ∧ p <= n ==> num_divides p (FACT n)
  #|thm DIVIDES_2 = |- ∀ n : num, num_divides 2 n <=> EVEN n
  #|thm DIVIDES_REXP_SUC = |- ∀ x y n : num, num_divides x y ==> num_divides x (EXP y (SUC n))
  #|thm DIVIDES_REXP = |- ∀ x y n : num, num_divides x y ∧ ¬(n = 0) ==> num_divides x (EXP y n)
  #|thm FINITE_DIVISORS = |- ∀ n : num, ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d))
  #|thm FINITE_SPECIAL_DIVISORS = [P : num -> bool] |- ∀ n : num, ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (P d ∧ num_divides d n) d))
  #|thm DIVISORS_EQ = |- ∀ m n : num, m = n <=> (∀ d : num, num_divides d m <=> num_divides d n)
  #|thm MULTIPLES_EQ = |- ∀ m n : num, m = n <=> (∀ d : num, num_divides m d <=> num_divides n d)
  #|thm DIVIDES_NSUM = |- ∀ n : num, ∀ f : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ i : '?1, IN i s ==> num_divides n (f i)) ==> num_divides n (nsum s f)
  #|thm DIVIDES_GCD = |- ∀ a b d : num, num_divides d (num_gcd (a, b)) <=> num_divides d a ∧ num_divides d b
  #|thm GCD_0 = |- (∀ a : num, num_gcd (0, a) = a) ∧ (∀ a : num, num_gcd (a, 0) = a)
  #|thm GCD_ZERO = |- ∀ a b : num, num_gcd (a, b) = 0 <=> a = 0 ∧ b = 0
  #|thm GCD_REFL = |- ∀ a : num, num_gcd (a, a) = a
  #|thm GCD_1 = |- (∀ a : num, num_gcd (1, a) = 1) ∧ (∀ a : num, num_gcd (a, 1) = 1)
  #|thm GCD_MULTIPLE = |- ∀ a b : num, num_gcd (b, a * b) = b
  #|thm GCD_ADD = |- (∀ a b : num, num_gcd (a + b, b) = num_gcd (a, b)) ∧ (∀ a b : num, num_gcd (b + a, b) = num_gcd (a, b)) ∧ (∀ a b : num, num_gcd (a, a + b) = num_gcd (a, b)) ∧ (∀ a b : num, num_gcd (a, b + a) = num_gcd (a, b))
  #|thm GCD_SUB = |- (∀ a b : num, b <= a ==> num_gcd (a - b, b) = num_gcd (a, b)) ∧ (∀ a b : num, a <= b ==> num_gcd (a, b - a) = num_gcd (a, b))
  #|thm DIVIDES_GCD_LEFT = |- ∀ m n : num, num_divides m n <=> num_gcd (m, n) = m
  #|thm DIVIDES_GCD_RIGHT = |- ∀ m n : num, num_divides n m <=> num_gcd (m, n) = n
  #|thm GCD_COPRIME_LMUL = |- ∀ a b c : num, num_coprime (a, b) ==> num_gcd (a * b, c) = num_gcd (a, c) * num_gcd (b, c)
  #|thm GCD_COPRIME_RMUL = |- ∀ a b c : num, num_coprime (a, b) ==> num_gcd (c, a * b) = num_gcd (c, a) * num_gcd (c, b)
  #|thm DIVIDES_LMUL_GCD = |- (∀ d a b : num, num_divides d (num_gcd (d, a) * b) <=> num_divides d (a * b)) ∧ (∀ d a b : num, num_divides d (num_gcd (a, d) * b) <=> num_divides d (a * b))
  #|thm DIVIDES_RMUL_GCD = |- (∀ d a b : num, num_divides d (a * num_gcd (d, b)) <=> num_divides d (a * b)) ∧ (∀ d a b : num, num_divides d (a * num_gcd (b, d)) <=> num_divides d (a * b))
  #|thm GCD_MUL_COPRIME = |- (∀ a b c : num, num_coprime (a, b) ==> num_gcd (a, b * c) = num_gcd (a, c)) ∧ (∀ a b c : num, num_coprime (a, c) ==> num_gcd (a, b * c) = num_gcd (a, b)) ∧ (∀ a b c : num, num_coprime (b, c) ==> num_gcd (a, b * c) = num_gcd (a, b) * num_gcd (a, c)) ∧ (∀ a b c : num, num_coprime (a, c) ==> num_gcd (a * b, c) = num_gcd (b, c)) ∧ (∀ a b c : num, num_coprime (b, c) ==> num_gcd (a * b, c) = num_gcd (a, c)) ∧ (∀ a b c : num, num_coprime (a, b) ==> num_gcd (a * b, c) = num_gcd (a, c) * num_gcd (b, c))
  #|thm GCD_SYM = |- ∀ a b : num, num_gcd (a, b) = num_gcd (b, a)
  #|thm GCD_ASSOC = |- ∀ a b c : num, num_gcd (a, num_gcd (b, c)) = num_gcd (num_gcd (a, b), c)
  #|thm GCD_LMUL = |- ∀ a b c : num, num_gcd (c * a, c * b) = c * num_gcd (a, b)
  #|thm GCD_RMUL = |- ∀ a b c : num, num_gcd (a * c, b * c) = c * num_gcd (a, b)
  #|thm GCD_BEZOUT_SUM = |- ∀ a b d x y : num, a * x + b * y = d ==> num_divides (num_gcd (a, b)) d
  #|thm GCD_COPRIME_DIVIDES_LMUL = |- ∀ a b c : num, num_coprime (a, b) ∧ num_divides a c ==> num_gcd (a * b, c) = a * num_gcd (b, c)
  #|thm GCD_COPRIME_DIVIDES_RMUL = |- ∀ a b c : num, num_coprime (b, c) ∧ num_divides b a ==> num_gcd (a, b * c) = b * num_gcd (a, c)
  #|thm GCD_UNIQUE = |- ∀ d a b : num, (num_divides d a ∧ num_divides d b) ∧ (∀ e : num, num_divides e a ∧ num_divides e b ==> num_divides e d) <=> d = num_gcd (a, b)
  #|thm GCD_EQ = [x : num, y : num, u : num, v : num] |- (∀ d : num, num_divides d x ∧ num_divides d y <=> num_divides d u ∧ num_divides d v) ==> num_gcd (x, y) = num_gcd (u, v)
  #|thm BEZOUT_GCD_STRONG = |- ∀ a b : num, ¬(a = 0) ==> (∃ x y : num, a * x = b * y + num_gcd (a, b))
  #|thm BEZOUT_ADD_STRONG = |- ∀ a b : num, ¬(a = 0) ==> (∃ d x y : num, num_divides d a ∧ num_divides d b ∧ a * x = b * y + d)
  #|thm BEZOUT_GCD = |- ∀ a b : num, ∃ x y : num, a * x - b * y = num_gcd (a, b) ∨ b * x - a * y = num_gcd (a, b)
  #|thm BEZOUT_ADD = |- ∀ a b : num, ∃ d x y : num, (num_divides d a ∧ num_divides d b) ∧ (a * x = b * y + d ∨ b * x = a * y + d)
  #|thm BEZOUT = |- ∀ a b : num, ∃ d x y : num, (num_divides d a ∧ num_divides d b) ∧ (a * x - b * y = d ∨ b * x - a * y = d)
  #|thm GCD_BEZOUT = |- ∀ a b d : num, (∃ x y : num, a * x - b * y = d ∨ b * x - a * y = d) <=> num_divides (num_gcd (a, b)) d
  #|thm GCD_LE = |- (∀ m n : num, num_gcd (m, n) <= m <=> m = 0 ==> n = 0) ∧ (∀ m n : num, num_gcd (m, n) <= n <=> n = 0 ==> m = 0)
  #|thm GCD_LE_MIN_EQ = |- ∀ m n : num, num_gcd (m, n) <= MIN m n <=> m = 0 <=> n = 0
  #|thm GCD_LE_MIN = |- ∀ m n : num, (m = 0 <=> n = 0) ==> num_gcd (m, n) <= MIN m n
  #|thm GCD_LE_MAX = |- ∀ m n : num, num_gcd (m, n) <= MAX m n
  #|thm COPRIME = |- ∀ a b : num, num_coprime (a, b) <=> (∀ d : num, num_divides d a ∧ num_divides d b <=> d = 1)
  #|thm COPRIME_GCD = |- ∀ a b : num, num_coprime (a, b) <=> num_gcd (a, b) = 1
  #|thm GCD_ONE = |- ∀ a b : num, num_coprime (a, b) ==> num_gcd (a, b) = 1
  #|thm COPRIME_SYM = |- ∀ a b : num, num_coprime (a, b) <=> num_coprime (b, a)
  #|thm COPRIME_BEZOUT = |- ∀ a b : num, num_coprime (a, b) <=> (∃ x y : num, a * x - b * y = 1 ∨ b * x - a * y = 1)
  #|thm COPRIME_DIVPROD = |- ∀ d a b : num, num_divides d (a * b) ∧ num_coprime (d, a) ==> num_divides d b
  #|thm COPRIME_1 = |- (∀ a : num, num_coprime (a, 1)) ∧ (∀ a : num, num_coprime (1, a))
  #|thm GCD_COPRIME = |- ∀ a b a' b' : num, ¬(num_gcd (a, b) = 0) ∧ a = a' * num_gcd (a, b) ∧ b = b' * num_gcd (a, b) ==> num_coprime (a', b')
  #|thm GCD_COPRIME_EXISTS = |- ∀ a b : num, ∃ a' b' : num, a = a' * num_gcd (a, b) ∧ b = b' * num_gcd (a, b) ∧ num_coprime (a', b')
  #|thm COPRIME_DIVPROD_IFF = |- ∀ d a : num, ¬(d = 0) ==> ((∀ b : num, num_divides d (a * b) ==> num_divides d b) <=> num_coprime (d, a))
  #|thm CONG_MULT_LCANCEL_IFF = |- ∀ a n : num, ¬(n = 0) ==> ((∀ x y : num, `==` (a * x) (a * y) (num_mod n) ==> `==` x y (num_mod n)) <=> num_coprime (a, n))
  #|thm CONG_MULT_RCANCEL_IFF = |- ∀ a n : num, ¬(n = 0) ==> ((∀ x y : num, `==` (x * a) (y * a) (num_mod n) ==> `==` x y (num_mod n)) <=> num_coprime (a, n))
  #|thm COPRIME_0 = |- (∀ d : num, num_coprime (d, 0) <=> d = 1) ∧ (∀ d : num, num_coprime (0, d) <=> d = 1)
  #|thm COPRIME_MUL = |- ∀ d a b : num, num_coprime (d, a) ∧ num_coprime (d, b) ==> num_coprime (d, a * b)
  #|thm COPRIME_LMUL2 = |- ∀ d a b : num, num_coprime (d, a * b) ==> num_coprime (d, b)
  #|thm COPRIME_RMUL2 = |- ∀ d a b : num, num_coprime (d, a * b) ==> num_coprime (d, a)
  #|thm COPRIME_LMUL = |- ∀ d a b : num, num_coprime (a * b, d) <=> num_coprime (a, d) ∧ num_coprime (b, d)
  #|thm COPRIME_RMUL = |- ∀ d a b : num, num_coprime (d, a * b) <=> num_coprime (d, a) ∧ num_coprime (d, b)
  #|thm COPRIME_EXP = |- ∀ n a d : num, num_coprime (d, a) ==> num_coprime (d, EXP a n)
  #|thm COPRIME_EXP_IMP = |- ∀ n a b : num, num_coprime (a, b) ==> num_coprime (EXP a n, EXP b n)
  #|thm COPRIME_REXP = |- ∀ m n k : num, num_coprime (m, EXP n k) <=> num_coprime (m, n) ∨ k = 0
  #|thm COPRIME_LEXP = |- ∀ m n k : num, num_coprime (EXP m k, n) <=> num_coprime (m, n) ∨ k = 0
  #|thm COPRIME_EXP2 = |- ∀ m n k : num, num_coprime (EXP m k, EXP n k) <=> num_coprime (m, n) ∨ k = 0
  #|thm COPRIME_EXP2_SUC = |- ∀ n a b : num, num_coprime (EXP a (SUC n), EXP b (SUC n)) <=> num_coprime (a, b)
  #|thm COPRIME_NPRODUCT_EQ = |- (∀ f : 'A -> num, ∀ a : num, ∀ s : 'A -> bool, FINITE s ==> (num_coprime (a, nproduct s f) <=> (∀ i : 'A, IN i s ==> num_coprime (a, f i)))) ∧ (∀ f : 'A -> num, ∀ b : num, ∀ s : 'A -> bool, FINITE s ==> (num_coprime (nproduct s f, b) <=> (∀ i : 'A, IN i s ==> num_coprime (f i, b))))
  #|thm COPRIME_NPRODUCT = [a : '?1 -> num] |- ∀ s : '?1 -> bool, ∀ n : num, FINITE s ∧ (∀ x : '?1, IN x s ==> num_coprime (n, a x)) ==> num_coprime (n, nproduct s a)
  #|thm COPRIME_DIVISORS = |- ∀ a b d e : num, num_divides d a ∧ num_divides e b ∧ num_coprime (a, b) ==> num_coprime (d, e)
  #|thm COPRIME_REFL = |- ∀ n : num, num_coprime (n, n) <=> n = 1
  #|thm COPRIME_PLUS1 = |- ∀ n : num, num_coprime (n + 1, n)
  #|thm COPRIME_MINUS1 = |- ∀ n : num, ¬(n = 0) ==> num_coprime (n - 1, n)
  #|thm GCD_EXP = |- ∀ n a b : num, num_gcd (EXP a n, EXP b n) = EXP (num_gcd (a, b)) n
  #|thm DIVIDES_EXP2_REV = |- ∀ n a b : num, num_divides (EXP a n) (EXP b n) ∧ ¬(n = 0) ==> num_divides a b
  #|thm DIVIDES_EXP2_EQ = |- ∀ n a b : num, ¬(n = 0) ==> (num_divides (EXP a n) (EXP b n) <=> num_divides a b)
  #|thm DIVIDES_MUL = |- ∀ m n r : num, num_divides m r ∧ num_divides n r ∧ num_coprime (m, n) ==> num_divides (m * n) r
  #|thm DIVISION_DECOMP = |- ∀ a b c : num, num_divides a (b * c) ==> (∃ b' c' : num, a = b' * c' ∧ num_divides b' b ∧ num_divides c' c)
  #|thm PRIME_0 = |- ¬prime 0
  #|thm PRIME_1 = |- ¬prime 1
  #|thm PRIME_ALT = |- ∀ p : num, prime p <=> ¬(p = 0) ∧ ¬(p = 1) ∧ (∀ n : num, 1 < n ∧ n < p ==> ¬num_divides n p)
  #|thm PRIME_2 = |- prime 2
  #|thm PRIME_COPRIME_STRONG = |- ∀ n p : num, prime p ==> num_divides p n ∨ num_coprime (p, n)
  #|thm PRIME_COPRIME = |- ∀ n p : num, prime p ==> n = 1 ∨ num_divides p n ∨ num_coprime (p, n)
  #|thm PRIME_COPRIME_EQ = |- ∀ p n : num, prime p ==> (num_coprime (p, n) <=> ¬num_divides p n)
  #|thm COPRIME_PRIME = |- ∀ p a b : num, num_coprime (a, b) ==> ¬(prime p ∧ num_divides p a ∧ num_divides p b)
  #|thm PRIME_DIVPROD = |- ∀ p a b : num, prime p ∧ num_divides p (a * b) ==> num_divides p a ∨ num_divides p b
  #|thm PRIME_DIVPROD_EQ = |- ∀ p a b : num, prime p ==> (num_divides p (a * b) <=> num_divides p a ∨ num_divides p b)
  #|thm PRIME_INT_DIVPROD_EQ = |- ∀ p : num, ∀ a b : int, prime p ==> (int_divides (int_of_num p) (int_mul a b) <=> int_divides (int_of_num p) a ∨ int_divides (int_of_num p) b)
  #|thm PRIME_GE_2 = |- ∀ p : num, prime p ==> 2 <= p
  #|thm PRIME_FACTOR = |- ∀ n : num, ¬(n = 1) ==> (∃ p : num, prime p ∧ num_divides p n)
  #|thm PRIME = |- ∀ p : num, prime p <=> ¬(p = 0) ∧ ¬(p = 1) ∧ (∀ m : num, 0 < m ∧ m < p ==> num_coprime (p, m))
  #|thm PRIME_PRIME_FACTOR = |- ∀ n : num, prime n <=> ¬(n = 1) ∧ (∀ p : num, prime p ∧ num_divides p n ==> p = n)
  #|thm PRIME_FACTOR_LT = |- ∀ n m p : num, prime p ∧ ¬(n = 0) ∧ n = p * m ==> m < n
  #|thm COPRIME_PRIME_EQ = |- ∀ a b : num, num_coprime (a, b) <=> (∀ p : num, ¬(prime p ∧ num_divides p a ∧ num_divides p b))
  #|thm GCD_PRIME_CASES = |- (∀ p n : num, prime p ==> num_gcd (p, n) = COND (num_divides p n) p 1) ∧ (∀ p n : num, prime p ==> num_gcd (n, p) = COND (num_divides p n) p 1)
  #|thm GCD_2_CASES = |- (∀ n : num, num_gcd (2, n) = COND (EVEN n) 2 1) ∧ (∀ n : num, num_gcd (n, 2) = COND (EVEN n) 2 1)
  #|thm COPRIME_PRIMEPOW = |- ∀ p k m : num, prime p ∧ ¬(k = 0) ==> (num_coprime (m, EXP p k) <=> ¬num_divides p m)
  #|thm COPRIME_BEZOUT_STRONG = |- ∀ a b : num, num_coprime (a, b) ∧ ¬(b = 1) ==> (∃ x y : num, a * x = b * y + 1)
  #|thm COPRIME_BEZOUT_ALT = |- ∀ a b : num, num_coprime (a, b) ∧ ¬(a = 0) ==> (∃ x y : num, a * x = b * y + 1)
  #|thm BEZOUT_PRIME = |- ∀ a p : num, prime p ∧ ¬num_divides p a ==> (∃ x y : num, a * x = p * y + 1)
  #|thm PRIME_DIVEXP = |- ∀ n p x : num, prime p ∧ num_divides p (EXP x n) ==> num_divides p x
  #|thm PRIME_DIVEXP_N = |- ∀ n p x : num, prime p ∧ num_divides p (EXP x n) ==> num_divides (EXP p n) (EXP x n)
  #|thm PRIME_DIVEXP_EQ = |- ∀ n p x : num, prime p ==> (num_divides p (EXP x n) <=> num_divides p x ∧ ¬(n = 0))
  #|thm COPRIME_SOS = |- ∀ x y : num, num_coprime (x, y) ==> num_coprime (x * y, EXP x 2 + EXP y 2)
  #|thm PRIME_IMP_NZ = |- ∀ p : num, prime p ==> ¬(p = 0)
  #|thm DISTINCT_PRIME_COPRIME = |- ∀ p q : num, prime p ∧ prime q ∧ ¬(p = q) ==> num_coprime (p, q)
  #|thm PRIME_COPRIME_LT = |- ∀ x p : num, prime p ∧ 0 < x ∧ x < p ==> num_coprime (x, p)
  #|thm DIVIDES_PRIME_PRIME = |- ∀ p q : num, prime p ∧ prime q ==> (num_divides p q <=> p = q)
  #|thm COPRIME_PRIME_PRIME = |- ∀ p q : num, prime p ∧ prime q ==> (num_coprime (p, q) <=> ¬(p = q))
  #|thm DIVIDES_PRIME_EXP_LE = |- ∀ p q m n : num, prime p ∧ prime q ==> (num_divides (EXP p m) (EXP q n) <=> m = 0 ∨ p = q ∧ m <= n)
  #|thm EQ_PRIME_EXP = |- ∀ p q m n : num, prime p ∧ prime q ==> (EXP p m = EXP q n <=> m = 0 ∧ n = 0 ∨ p = q ∧ m = n)
  #|thm PRIME_ODD = |- ∀ p : num, prime p ==> p = 2 ∨ ODD p
  #|thm ODD_PRIME = |- ∀ p : num, prime p ==> (ODD p <=> 3 <= p)
  #|thm DIVIDES_FACT_PRIME = |- ∀ p : num, prime p ==> (∀ n : num, num_divides p (FACT n) <=> p <= n)
  #|thm EQ_PRIMEPOW = |- ∀ p m n : num, prime p ==> (EXP p m = EXP p n <=> m = n)
  #|thm COPRIME_2 = |- (∀ n : num, num_coprime (2, n) <=> ODD n) ∧ (∀ n : num, num_coprime (n, 2) <=> ODD n)
  #|thm DIVIDES_EXP_PLUS1 = |- ∀ n k : num, ODD k ==> num_divides (n + 1) (EXP n k + 1)
  #|thm DIVIDES_EXP_MINUS1 = |- ∀ k n : num, num_divides (n - 1) (EXP n k - 1)
  #|thm PRIME_IRREDUCIBLE = |- ∀ p : num, prime p <=> p > 1 ∧ (∀ a b : num, num_divides p (a * b) ==> num_divides p a ∨ num_divides p b)
  #|thm COPRIME_EXP_DIVPROD = |- ∀ d n a b : num, num_divides (EXP d n) (a * b) ∧ num_coprime (d, a) ==> num_divides (EXP d n) b
  #|thm PRIME_COPRIME_CASES = |- ∀ p a b : num, prime p ∧ num_coprime (a, b) ==> num_coprime (p, a) ∨ num_coprime (p, b)
  #|thm PRIME_DIVPROD_POW_GEN = |- ∀ n p a b : num, prime p ∧ ¬num_divides p (num_gcd (a, b)) ∧ num_divides (EXP p n) (a * b) ==> num_divides (EXP p n) a ∨ num_divides (EXP p n) b
  #|thm PRIME_DIVPROD_POW_GEN_EQ = |- ∀ n p a b : num, prime p ∧ ¬num_divides p (num_gcd (a, b)) ==> (num_divides (EXP p n) (a * b) <=> num_divides (EXP p n) a ∨ num_divides (EXP p n) b)
  #|thm PRIME_DIVPROD_POW = |- ∀ n p a b : num, prime p ∧ num_coprime (a, b) ∧ num_divides (EXP p n) (a * b) ==> num_divides (EXP p n) a ∨ num_divides (EXP p n) b
  #|thm PRIME_DIVPROD_POW_EQ = |- ∀ n p a b : num, prime p ∧ num_coprime (a, b) ==> (num_divides (EXP p n) (a * b) <=> num_divides (EXP p n) a ∨ num_divides (EXP p n) b)
  #|thm PRIME_FACTOR_INDUCT = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ p n : num, prime p ∧ ¬(n = 0) ∧ P n ==> P (p * n)) ==> (∀ n : num, P n)
  #|thm COMPLETE_FACTOR_INDUCT = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ p : num, prime p ==> P p) ∧ (∀ m n : num, P m ∧ P n ==> P (m * n)) ==> (∀ n : num, P n)
  #|thm PRIME_FACTOR_PARTITION = |- ∀ Q : num -> bool, ∀ n : num, ¬(n = 0) ==> (∃ n1 n2 : num, n1 * n2 = n ∧ (∀ p : num, prime p ∧ num_divides p n1 ==> Q p) ∧ (∀ p : num, prime p ∧ num_divides p n2 ==> ¬Q p))
  #|thm COPRIME_PAIR_DECOMP = |- ∀ n1 n2 m : num, num_coprime (n1, n2) ∧ ¬(m = 0) ==> (∃ m1 m2 : num, num_coprime (m1, n1) ∧ num_coprime (m2, n2) ∧ num_coprime (m1, m2) ∧ m1 * m2 = m)
  #|thm EXP_MULT_EXISTS = |- ∀ m n p k : num, ¬(m = 0) ∧ EXP m k * n = EXP p k ==> (∃ q : num, n = EXP q k)
  #|thm COPRIME_POW = |- ∀ n a b c : num, num_coprime (a, b) ∧ a * b = EXP c n ==> (∃ r s : num, a = EXP r n ∧ b = EXP s n)
  #|thm PRIME_EXP = |- ∀ p n : num, prime (EXP p n) <=> prime p ∧ n = 1
  #|thm PRIME_POWER_MULT = |- ∀ k x y p : num, prime p ∧ x * y = EXP p k ==> (∃ i j : num, x = EXP p i ∧ y = EXP p j)
  #|thm PRIME_POWER_EXP = |- ∀ n x p k : num, prime p ∧ ¬(n = 0) ∧ EXP x n = EXP p k ==> (∃ i : num, x = EXP p i)
  #|thm DIVIDES_PRIMEPOW = [k : num] |- ∀ p : num, prime p ==> (∀ d : num, num_divides d (EXP p k) <=> (∃ i : num, i <= k ∧ d = EXP p i))
  #|thm PRIMEPOW_DIVIDES_PROD = |- ∀ p k m n : num, prime p ∧ num_divides (EXP p k) (m * n) ==> (∃ i j : num, num_divides (EXP p i) m ∧ num_divides (EXP p j) n ∧ k = i + j)
  #|thm EUCLID_BOUND = |- ∀ n : num, ∃ p : num, prime p ∧ n < p ∧ p <= SUC (FACT n)
  #|thm EUCLID = |- ∀ n : num, ∃ p : num, prime p ∧ p > n
  #|thm PRIMES_INFINITE = |- INFINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p) p))
  #|thm FACTORIZATION_INDEX = |- ∀ n p : num, ¬(n = 0) ∧ 2 <= p ==> (∃ k : num, num_divides (EXP p k) n ∧ (∀ l : num, k < l ==> ¬num_divides (EXP p l) n))
  #|thm PRIMEPOW_FACTOR = |- ∀ n : num, 2 <= n ==> (∃ p k m : num, prime p ∧ 1 <= k ∧ num_coprime (p, m) ∧ n = EXP p k * m)
  #|thm PRIMEPOW_DIVISORS_DIVIDES = |- ∀ m n : num, num_divides m n <=> (∀ p k : num, prime p ∧ num_divides (EXP p k) m ==> num_divides (EXP p k) n)
  #|thm PRIMEPOW_DIVISORS_EQ = |- ∀ m n : num, m = n <=> (∀ p k : num, prime p ==> (num_divides (EXP p k) m <=> num_divides (EXP p k) n))
  #|thm CHINESE_REMAINDER = |- ∀ a b u v : num, num_coprime (a, b) ∧ ¬(a = 0) ∧ ¬(b = 0) ==> (∃ x q1 q2 : num, x = u + q1 * a ∧ x = v + q2 * b)
  #|thm FINITE_EXP_LE = |- ∀ P : num -> bool, ∀ p n : num, 2 <= p ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (P j ∧ EXP p j <= n) j))
  #|thm FINITE_INDICES = |- ∀ P : num -> bool, ∀ p n : num, 2 <= p ∧ ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (P j ∧ num_divides (EXP p j) n) j))
  #|thm index_def = |- ∀ p n : num, index p n = COND (p <= 1 ∨ n = 0) 0 (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (1 <= j ∧ num_divides (EXP p j) n) j)))
  #|thm INDEX_0 = |- ∀ p : num, index p 0 = 0
  #|thm PRIMEPOW_DIVIDES_INDEX = |- ∀ n p k : num, num_divides (EXP p k) n <=> n = 0 ∨ p = 1 ∨ k <= index p n
  #|thm LE_INDEX = |- ∀ n p k : num, k <= index p n <=> (n = 0 ∨ p = 1 ==> k = 0) ∧ num_divides (EXP p k) n
  #|thm EXP_INDEX_DIVIDES = |- ∀ p n : num, num_divides (EXP p (index p n)) n
  #|thm INDEX_LT = |- ∀ n p k : num, (¬(n = 0) ∨ ¬(k = 0)) ∧ n < EXP p k ==> index p n < k
  #|thm INDEX_1 = |- ∀ p : num, index p 1 = 0
  #|thm INDEX_MUL = [p : num] |- ∀ m n : num, prime p ∧ ¬(m = 0) ∧ ¬(n = 0) ==> index p (m * n) = index p m + index p n
  #|thm INDEX_EXP = |- ∀ p n k : num, prime p ==> index p (EXP n k) = k * index p n
  #|thm INDEX_FACT = |- ∀ p n : num, prime p ==> index p (FACT n) = nsum (`..` 1 n) (λ m : num, index p m)
  #|thm INDEX_FACT_ALT = |- ∀ p n : num, prime p ==> index p (FACT n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (1 <= j ∧ EXP p j <= n) j)) (λ j : num, DIV n (EXP p j))
  #|thm INDEX_FACT_UNBOUNDED = |- ∀ p n : num, prime p ==> index p (FACT n) = nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (1 <= j) j)) (λ j : num, DIV n (EXP p j))
  #|thm PRIMEPOW_DIVIDES_FACT = |- ∀ p n k : num, prime p ==> (num_divides (EXP p k) (FACT n) <=> k <= nsum (GSPEC (λ `GEN%PVAR%1` : num, ∃ j : num, SETSPEC `GEN%PVAR%1` (1 <= j ∧ EXP p j <= n) j)) (λ j : num, DIV n (EXP p j)))
  #|thm INDEX_REFL = |- ∀ n : num, index n n = COND (n <= 1) 0 1
  #|thm INDEX_EQ_0 = |- ∀ p n : num, index p n = 0 <=> n = 0 ∨ p = 1 ∨ ¬num_divides p n
  #|thm INDEX_ZERO = |- ∀ p n : num, ¬num_divides p n ==> index p n = 0
  #|thm INDEX_POW = |- ∀ p n k : num, index (EXP p k) n = DIV (index p n) k
  #|thm INDEX_PRIME = |- ∀ p a : num, prime p ==> index a p = COND (p = a) 1 0
  #|thm INDEX_TRIVIAL_BOUND = |- ∀ n p : num, index p n <= n
  #|thm INDEX_DECOMPOSITION = |- ∀ n p : num, ∃ m : num, EXP p (index p n) * m = n ∧ (n = 0 ∨ p = 1 ∨ ¬num_divides p m)
  #|thm INDEX_DECOMPOSITION_PRIME = |- ∀ n p : num, prime p ==> (∃ m : num, EXP p (index p n) * m = n ∧ (n = 0 ∨ num_coprime (p, m)))
  #|thm INDEX_DECOMPOSITION_LE = |- ∀ p e1 m1 e2 m2 : num, EXP p e1 * m1 = EXP p e2 * m2 ∧ ¬(p = 0) ∧ ¬num_divides p m2 ==> e1 <= e2
  #|thm INDEX_DECOMPOSITION_UNIQUE = |- ∀ p e1 m1 e2 m2 : num, EXP p e1 * m1 = EXP p e2 * m2 ∧ ¬(p = 0) ∧ ¬num_divides p m1 ∧ ¬num_divides p m2 ==> e1 = e2
  #|thm INDEX_UNIQUE = |- ∀ p m n e : num, EXP p e * m = n ∧ (p = 0 ==> e = 0) ∧ ¬num_divides p m ==> index p n = e
  #|thm INDEX_UNIQUE_EQ = |- ∀ n p k : num, index p n = k <=> COND (p = 1 ∨ n = 0) (k = 0) (∀ j : num, num_divides (EXP p j) n <=> j <= k)
  #|thm INDEX_UNIQUE_ALT = |- ∀ n p k : num, index p n = k <=> COND (p = 1 ∨ n = 0) (k = 0) (num_divides (EXP p k) n ∧ ¬num_divides (EXP p (k + 1)) n)
  #|thm INDEX_ADD_MIN = |- ∀ p m n : num, MIN (index p m) (index p n) <= index p (m + n)
  #|thm INDEX_SUB_MIN = |- ∀ p m n : num, n < m ==> MIN (index p m) (index p n) <= index p (m - n)
  #|thm INDEX_ADD = |- ∀ p n m : num, ¬(n = 0) ∧ (¬(m = 0) ==> index p n < index p m) ==> index p (m + n) = index p n
  #|thm INDEX_MULT_BASE = |- (∀ p n : num, index p (p * n) = COND (p <= 1 ∨ n = 0) 0 (index p n + 1)) ∧ (∀ p n : num, index p (n * p) = COND (p <= 1 ∨ n = 0) 0 (index p n + 1))
  #|thm INDEX_MULT_EXP = |- (∀ p n k : num, index p (EXP p k * n) = COND (p <= 1 ∨ n = 0) 0 (k + index p n)) ∧ (∀ p n k : num, index p (n * EXP p k) = COND (n = 0 ∨ p <= 1) 0 (index p n + k))
  #|thm INDEX_MULT_ADD = |- (∀ p m n k : num, ¬(n = 0) ∧ index p n < k ==> index p (EXP p k * m + n) = index p n) ∧ (∀ p m n k : num, ¬(n = 0) ∧ index p n < k ==> index p (m * EXP p k + n) = index p n) ∧ (∀ p m n k : num, ¬(n = 0) ∧ index p n < k ==> index p (n + m * EXP p k) = index p n) ∧ (∀ p m n k : num, ¬(n = 0) ∧ index p n < k ==> index p (n + EXP p k * m) = index p n)
  #|thm INDEX_NSUM_LE = |- ∀ f : 'A -> num, ∀ p n : num, ∀ k : 'A -> bool, FINITE k ∧ ¬(k = EMPTY['A]) ∧ (∀ a : 'A, IN a k ==> n <= index p (f a)) ==> n <= index p (nsum k f)
  #|thm DIVIDES_INDEX = |- ∀ m n : num, num_divides m n <=> n = 0 ∨ ¬(m = 0) ∧ (∀ p : num, prime p ==> index p m <= index p n)
  #|thm EQ_INDEX = |- ∀ m n : num, m = n <=> (m = 0 <=> n = 0) ∧ (∀ p : num, prime p ==> index p m = index p n)
  #|thm COPRIME_INDEX = |- ∀ m n : num, num_coprime (m, n) <=> (m = 0 ==> n = 1) ∧ (n = 0 ==> m = 1) ∧ (∀ p : num, prime p ==> index p m = 0 ∨ index p n = 0)
  #|thm INDEX_GCD = |- ∀ m n p : num, prime p ==> index p (num_gcd (m, n)) = COND (m = 0) (index p n) (COND (n = 0) (index p m) (MIN (index p m) (index p n)))
  #|thm FORALL_PRIME_INDEX = |- (∀ p : num, prime p ==> (∀ P : num -> bool, (∀ x : num, P (index p x)) <=> (∀ k : num, P k))) ∧ (∀ p : num, prime p ==> (∀ P : num -> bool, (∀ x : num, ¬(x = 0) ==> P (index p x)) <=> (∀ k : num, P k)))
  #|thm INDEX_FACT_PRIME_MULT = |- ∀ p n : num, prime p ==> index p (FACT (p * n)) = n + index p (FACT n)
  #|thm PRIME_FACTORIZATION_INDEX = |- ∀ k : num -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ ¬(k p = 0)) p)) ==> (∃ n : num, ¬(n = 0) ∧ (∀ p : num, prime p ==> index p n = k p))
  #|thm PRIME_POWER_EXISTS = |- ∀ n q : num, prime q ==> ((∃ i : num, n = EXP q i) <=> (∀ p : num, prime p ∧ num_divides p n ==> p = q))
  #|thm PRIME_POWER_EXISTS_ALT = |- ∀ n p : num, prime p ==> ((∃ i : num, n = EXP p i) <=> (∀ d : num, num_divides d n ==> d = 1 ∨ num_divides p d))
  #|thm PRIME_FACTORIZATION_ALT = |- ∀ n : num, ¬(n = 0) ==> nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p) p)) (λ p : num, EXP p (index p n)) = n
  #|thm PRIME_FACTORIZATION = |- ∀ n : num, ¬(n = 0) ==> nproduct (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ num_divides p n) p)) (λ p : num, EXP p (index p n)) = n
  #|thm lcm = [m : num, n : num] |- num_lcm (m, n) = COND (m * n = 0) 0 (DIV (m * n) (num_gcd (m, n)))
  #|thm LCM_DIVIDES = |- ∀ m n d : num, num_divides (num_lcm (m, n)) d <=> num_divides m d ∧ num_divides n d
  #|thm LCM = |- ∀ m n : num, num_divides m (num_lcm (m, n)) ∧ num_divides n (num_lcm (m, n)) ∧ (∀ d : num, num_divides m d ∧ num_divides n d ==> num_divides (num_lcm (m, n)) d)
  #|thm LCM_DIVIDES_MUL = |- ∀ m n : num, num_divides (num_lcm (m, n)) (m * n)
  #|thm DIVIDES_LCM = |- ∀ m n r : num, num_divides r m ∨ num_divides r n ==> num_divides r (num_lcm (m, n))
  #|thm LCM_0 = |- (∀ n : num, num_lcm (0, n) = 0) ∧ (∀ n : num, num_lcm (n, 0) = 0)
  #|thm LCM_1 = |- (∀ n : num, num_lcm (1, n) = n) ∧ (∀ n : num, num_lcm (n, 1) = n)
  #|thm LCM_SYM = |- ∀ m n : num, num_lcm (m, n) = num_lcm (n, m)
  #|thm DIVIDES_LCM_GCD = |- ∀ m n d : num, num_divides d (num_lcm (m, n)) <=> num_divides (d * num_gcd (m, n)) (m * n)
  #|thm PRIMEPOW_DIVIDES_LCM = |- ∀ m n p k : num, prime p ==> (num_divides (EXP p k) (num_lcm (m, n)) <=> num_divides (EXP p k) m ∨ num_divides (EXP p k) n)
  #|thm PRIME_DIVIDES_LCM = |- ∀ m n p : num, prime p ==> (num_divides p (num_lcm (m, n)) <=> num_divides p m ∨ num_divides p n)
  #|thm LCM_ZERO = |- ∀ m n : num, num_lcm (m, n) = 0 <=> m = 0 ∨ n = 0
  #|thm INDEX_LCM = |- ∀ m n p : num, prime p ==> index p (num_lcm (m, n)) = COND (m = 0 ∨ n = 0) 0 (MAX (index p m) (index p n))
  #|thm LCM_ASSOC = |- ∀ m n p : num, num_lcm (m, num_lcm (n, p)) = num_lcm (num_lcm (m, n), p)
  #|thm LCM_REFL = |- ∀ n : num, num_lcm (n, n) = n
  #|thm LCM_MULTIPLE = |- ∀ a b : num, num_lcm (b, a * b) = a * b
  #|thm LCM_GCD_DISTRIB = |- ∀ a b c : num, num_lcm (a, num_gcd (b, c)) = num_gcd (num_lcm (a, b), num_lcm (a, c))
  #|thm GCD_LCM_DISTRIB = |- ∀ a b c : num, num_gcd (a, num_lcm (b, c)) = num_lcm (num_gcd (a, b), num_gcd (a, c))
  #|thm LCM_UNIQUE = |- ∀ d m n : num, num_divides m d ∧ num_divides n d ∧ (∀ e : num, num_divides m e ∧ num_divides n e ==> num_divides d e) <=> d = num_lcm (m, n)
  #|thm LCM_EQ = |- ∀ x y u v : num, (∀ d : num, num_divides x d ∧ num_divides y d <=> num_divides u d ∧ num_divides v d) ==> num_lcm (x, y) = num_lcm (u, v)
  #|thm LCM_EQ_1 = |- ∀ m n : num, num_lcm (m, n) = 1 <=> m = 1 ∧ n = 1
  #|thm DIVIDES_LCM_LEFT = |- ∀ m n : num, num_divides n m <=> num_lcm (m, n) = m
  #|thm DIVIDES_LCM_RIGHT = |- ∀ m n : num, num_divides m n <=> num_lcm (m, n) = n
  #|thm MULT_LCM_GCD = |- ∀ m n : num, num_lcm (m, n) * num_gcd (m, n) = m * n
  #|thm MULT_GCD_LCM = |- ∀ m n : num, num_gcd (m, n) * num_lcm (m, n) = m * n
  #|thm LCM_LMUL = |- ∀ a b c : num, num_lcm (c * a, c * b) = c * num_lcm (a, b)
  #|thm LCM_RMUL = |- ∀ a b c : num, num_lcm (a * c, b * c) = c * num_lcm (a, b)
  #|thm LCM_EXP = |- ∀ n a b : num, num_lcm (EXP a n, EXP b n) = EXP (num_lcm (a, b)) n
  #|thm LCM_COPRIME_DECOMP = |- ∀ m n : num, ∃ m' n' : num, num_divides m' m ∧ num_divides n' n ∧ num_coprime (m', n') ∧ m' * n' = num_lcm (m, n)
  #|thm LE_LCM = |- (∀ m n : num, m <= num_lcm (m, n) <=> n = 0 ==> m = 0) ∧ (∀ m n : num, n <= num_lcm (m, n) <=> m = 0 ==> n = 0)
  #|thm LCM_LE_MULT = |- ∀ m n : num, num_lcm (m, n) <= m * n
  #|thm LCM_EQ_MULT = |- ∀ m n : num, num_lcm (m, n) = m * n <=> m = 0 ∨ n = 0 ∨ num_coprime (m, n)
  #|thm MAX_LE_LCM_EQ = |- ∀ m n : num, MAX m n <= num_lcm (m, n) <=> m = 0 <=> n = 0
  #|thm MAX_LE_LCM = |- ∀ m n : num, (m = 0 <=> n = 0) ==> MAX m n <= num_lcm (m, n)
  #|thm NEUTRAL_GCD = |- neutral (λ m n : num, num_gcd (m, n)) = 0
  #|thm MONOIDAL_GCD = |- monoidal (λ m n : num, num_gcd (m, n))
  #|thm NEUTRAL_LCM = |- neutral (λ m n : num, num_lcm (m, n)) = 1
  #|thm MONOIDAL_LCM = |- monoidal (λ m n : num, num_lcm (m, n))
  #|thm ITERATE_GCD_DIVIDES = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ i : 'K, FINITE k ∧ IN i k ==> num_divides (iterate (λ m n : num, num_gcd (m, n)) k f) (f i)
  #|thm ITERATE_GCD_DIVIDES_EQ = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ i : 'K, IN i k ==> (num_divides (iterate (λ m n : num, num_gcd (m, n)) k f) (f i) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 0)) j)) ∨ f i = 0)
  #|thm DIVIDES_ITERATE_GCD = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ d : num, FINITE k ==> (num_divides d (iterate (λ m n : num, num_gcd (m, n)) k f) <=> (∀ i : 'K, IN i k ==> num_divides d (f i)))
  #|thm DIVIDES_ITERATE_GCD_GEN = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ d : num, num_divides d (iterate (λ m n : num, num_gcd (m, n)) k f) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 0)) j)) ==> (∀ i : 'K, IN i k ==> num_divides d (f i))
  #|thm DIVIDES_ITERATE_LCM = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ i : 'K, FINITE k ∧ IN i k ==> num_divides (f i) (iterate (λ m n : num, num_lcm (m, n)) k f)
  #|thm DIVIDES_ITERATE_LCM_GEN = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ i : 'K, IN i k ==> (num_divides (f i) (iterate (λ m n : num, num_lcm (m, n)) k f) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ∨ f i = 1)
  #|thm ITERATE_LCM_DIVIDES = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ n : num, FINITE k ==> (num_divides (iterate (λ m n : num, num_lcm (m, n)) k f) n <=> (∀ i : 'K, IN i k ==> num_divides (f i) n))
  #|thm ITERATE_LCM_DIVIDES_GEN = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ n : num, num_divides (iterate (λ m n : num, num_lcm (m, n)) k f) n <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ==> (∀ i : 'K, IN i k ==> num_divides (f i) n)
  #|thm PRIMEPOW_DIVIDES_ITERATE_LCM = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ p m : num, FINITE k ∧ prime p ==> (num_divides (EXP p m) (iterate (λ m n : num, num_lcm (m, n)) k f) <=> m = 0 ∨ (∃ i : 'K, IN i k ∧ num_divides (EXP p m) (f i)))
  #|thm PRIMEPOW_DIVIDES_ITERATE_LCM_GEN = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ p m : num, prime p ==> (num_divides (EXP p m) (iterate (λ m n : num, num_lcm (m, n)) k f) <=> m = 0 ∨ FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ∧ (∃ i : 'K, IN i k ∧ num_divides (EXP p m) (f i)))
  #|thm PRIME_DIVIDES_ITERATE_LCM_GEN = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ p : num, prime p ==> (num_divides p (iterate (λ m n : num, num_lcm (m, n)) k f) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ∧ (∃ i : 'K, IN i k ∧ num_divides p (f i)))
  #|thm PRIME_DIVIDES_ITERATE_LCM = |- ∀ f : 'K -> num, ∀ k : 'K -> bool, ∀ p : num, FINITE k ∧ prime p ==> (num_divides p (iterate (λ m n : num, num_lcm (m, n)) k f) <=> (∃ i : 'K, IN i k ∧ num_divides p (f i)))
  #|thm ITERATE_LCM_EQ_0_GEN = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, iterate (λ m n : num, num_lcm (m, n)) k f = 0 <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ∧ (∃ j : 'K, IN j k ∧ f j = 0)
  #|thm ITERATE_LCM_EQ_0 = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, FINITE k ==> (iterate (λ m n : num, num_lcm (m, n)) k f = 0 <=> (∃ j : 'K, IN j k ∧ f j = 0))
  #|thm ITERATE_LCM_EQ_1_GEN = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, iterate (λ m n : num, num_lcm (m, n)) k f = 1 <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 1)) j)) ==> (∀ j : 'K, IN j k ==> f j = 1)
  #|thm ITERATE_LCM_EQ_1 = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, FINITE k ==> (iterate (λ m n : num, num_lcm (m, n)) k f = 1 <=> (∀ j : 'K, IN j k ==> f j = 1))
  #|thm ITERATE_GCD_EQ_0_GEN = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, iterate (λ m n : num, num_gcd (m, n)) k f = 0 <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ j : 'K, SETSPEC `GEN%PVAR%1` (IN j k ∧ ¬(f j = 0)) j)) ==> (∀ j : 'K, IN j k ==> f j = 0)
  #|thm ITERATE_GCD_EQ_0 = |- ∀ k : 'K -> bool, ∀ f : 'K -> num, FINITE k ==> (iterate (λ m n : num, num_gcd (m, n)) k f = 0 <=> (∀ j : 'K, IN j k ==> f j = 0))
  #|thm INDUCT_COPRIME = |- ∀ P : num -> bool, (∀ a b : num, 1 < a ∧ 1 < b ∧ num_coprime (a, b) ∧ P a ∧ P b ==> P (a * b)) ∧ (∀ p k : num, prime p ==> P (EXP p k)) ==> (∀ n : num, 1 < n ==> P n)
  #|thm INDUCT_COPRIME_STRONG = |- ∀ P : num -> bool, (∀ a b : num, 1 < a ∧ 1 < b ∧ num_coprime (a, b) ∧ P a ∧ P b ==> P (a * b)) ∧ (∀ p k : num, prime p ∧ ¬(k = 0) ==> P (EXP p k)) ==> (∀ n : num, 1 < n ==> P n)
  #|thm INDUCT_COPRIME_ALT = |- ∀ P : num -> bool, P 0 ∧ (∀ a b : num, 1 < a ∧ 1 < b ∧ num_coprime (a, b) ∧ P a ∧ P b ==> P (a * b)) ∧ (∀ p k : num, prime p ==> P (EXP p k)) ==> (∀ n : num, P n)
  #|
  #|state pair_def index_def

///|
fn init {
  @theory.register_interface("Library/prime", theory_interface)
}
