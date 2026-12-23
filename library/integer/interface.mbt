// Checked-in human-readable theory interface for Library/integer.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/integer`.

///|
pub let theory_interface : String =
  #|theory "Library/integer"
  #|
  #|const int_prime : int -> bool
  #|
  #|def int_prime = (λ _v1 : int, int_gt (int_abs _v1) (int_of_num 1) ∧ (∀ x : int, int_divides x _v1 ==> int_abs x = int_of_num 1 ∨ int_abs x = int_abs _v1))
  #|
  #|thm INT_DIVIDES_REFL = |- ∀ d : int, int_divides d d
  #|thm INT_DIVIDES_TRANS = |- ∀ x y z : int, int_divides x y ∧ int_divides y z ==> int_divides x z
  #|thm INT_DIVIDES_ADD = |- ∀ d a b : int, int_divides d a ∧ int_divides d b ==> int_divides d (int_add a b)
  #|thm INT_DIVIDES_SUB = |- ∀ d a b : int, int_divides d a ∧ int_divides d b ==> int_divides d (int_sub a b)
  #|thm INT_DIVIDES_0 = |- ∀ d : int, int_divides d (int_of_num 0)
  #|thm INT_DIVIDES_ZERO = |- ∀ x : int, int_divides (int_of_num 0) x <=> x = int_of_num 0
  #|thm INT_DIVIDES_LNEG = |- ∀ d x : int, int_divides (int_neg d) x <=> int_divides d x
  #|thm INT_DIVIDES_RNEG = |- ∀ d x : int, int_divides d (int_neg x) <=> int_divides d x
  #|thm INT_DIVIDES_RMUL = |- ∀ d x y : int, int_divides d x ==> int_divides d (int_mul x y)
  #|thm INT_DIVIDES_LMUL = |- ∀ d x y : int, int_divides d y ==> int_divides d (int_mul x y)
  #|thm INT_DIVIDES_1 = |- ∀ x : int, int_divides (int_of_num 1) x
  #|thm INT_DIVIDES_ADD_REVR = |- ∀ d a b : int, int_divides d a ∧ int_divides d (int_add a b) ==> int_divides d b
  #|thm INT_DIVIDES_ADD_REVL = |- ∀ d a b : int, int_divides d b ∧ int_divides d (int_add a b) ==> int_divides d a
  #|thm INT_DIVIDES_MUL_L = |- ∀ a b c : int, int_divides a b ==> int_divides (int_mul c a) (int_mul c b)
  #|thm INT_DIVIDES_MUL_R = |- ∀ a b c : int, int_divides a b ==> int_divides (int_mul a c) (int_mul b c)
  #|thm INT_DIVIDES_LMUL2 = |- ∀ d a x : int, int_divides (int_mul x d) a ==> int_divides d a
  #|thm INT_DIVIDES_RMUL2 = |- ∀ d a x : int, int_divides (int_mul d x) a ==> int_divides d a
  #|thm INT_DIVIDES_CMUL2 = |- ∀ a b c : int, int_divides (int_mul c a) (int_mul c b) ∧ ¬(c = int_of_num 0) ==> int_divides a b
  #|thm INT_DIVIDES_LMUL2_EQ = |- ∀ a b c : int, ¬(c = int_of_num 0) ==> (int_divides (int_mul c a) (int_mul c b) <=> int_divides a b)
  #|thm INT_DIVIDES_RMUL2_EQ = |- ∀ a b c : int, ¬(c = int_of_num 0) ==> (int_divides (int_mul a c) (int_mul b c) <=> int_divides a b)
  #|thm INT_DIVIDES_MUL2 = |- ∀ a b c d : int, int_divides a b ∧ int_divides c d ==> int_divides (int_mul a c) (int_mul b d)
  #|thm INT_DIVIDES_POW = |- ∀ x y : int, ∀ n : num, int_divides x y ==> int_divides (int_pow x n) (int_pow y n)
  #|thm INT_DIVIDES_POW2 = |- ∀ n : num, ∀ x y : int, ¬(n = 0) ∧ int_divides (int_pow x n) y ==> int_divides x y
  #|thm INT_DIVIDES_RPOW = |- ∀ x y : int, ∀ n : num, int_divides x y ∧ ¬(n = 0) ==> int_divides x (int_pow y n)
  #|thm INT_DIVIDES_RPOW_SUC = |- ∀ x y : int, ∀ n : num, int_divides x y ==> int_divides x (int_pow y (SUC n))
  #|thm INT_DIVIDES_POW_LE_IMP = |- ∀ p : int, ∀ m n : num, m <= n ==> int_divides (int_pow p m) (int_pow p n)
  #|thm INT_DIVIDES_ANTISYM_DIVISORS = |- ∀ a b : int, int_divides a b ∧ int_divides b a <=> (∀ d : int, int_divides d a <=> int_divides d b)
  #|thm INT_DIVIDES_ANTISYM_MULTIPLES = |- ∀ a b : int, int_divides a b ∧ int_divides b a <=> (∀ d : int, int_divides a d <=> int_divides b d)
  #|thm INT_DIVIDES_ONE_POS = |- ∀ x : int, int_le (int_of_num 0) x ==> (int_divides x (int_of_num 1) <=> x = int_of_num 1)
  #|thm INT_DIVIDES_ONE_ABS = |- ∀ d : int, int_divides d (int_of_num 1) <=> int_abs d = int_of_num 1
  #|thm INT_DIVIDES_ONE = |- ∀ d : int, int_divides d (int_of_num 1) <=> d = int_of_num 1 ∨ d = int_neg (int_of_num 1)
  #|thm INT_DIVIDES_ANTISYM_ASSOCIATED = |- ∀ x y : int, int_divides x y ∧ int_divides y x <=> (∃ u : int, int_divides u (int_of_num 1) ∧ x = int_mul y u)
  #|thm INT_DIVIDES_ANTISYM = |- ∀ x y : int, int_divides x y ∧ int_divides y x <=> x = y ∨ x = int_neg y
  #|thm INT_DIVIDES_ANTISYM_ABS = |- ∀ x y : int, int_divides x y ∧ int_divides y x <=> int_abs x = int_abs y
  #|thm INT_DIVIDES_ANTISYM_POS = |- ∀ x y : int, int_le (int_of_num 0) x ∧ int_le (int_of_num 0) y ==> (int_divides x y ∧ int_divides y x <=> x = y)
  #|thm INT_GCD_POS = |- ∀ a b : int, int_le (int_of_num 0) (int_gcd (a, b))
  #|thm INT_ABS_GCD = |- ∀ a b : int, int_abs (int_gcd (a, b)) = int_gcd (a, b)
  #|thm INT_GCD_DIVIDES = |- ∀ a b : int, int_divides (int_gcd (a, b)) a ∧ int_divides (int_gcd (a, b)) b
  #|thm INT_COPRIME_GCD = |- ∀ a b : int, int_coprime (a, b) <=> int_gcd (a, b) = int_of_num 1
  #|thm INT_GCD_BEZOUT = |- ∀ a b : int, ∃ x y : int, int_gcd (a, b) = int_add (int_mul a x) (int_mul b y)
  #|thm INT_DIVIDES_GCD = |- ∀ a b d : int, int_divides d (int_gcd (a, b)) <=> int_divides d a ∧ int_divides d b
  #|thm INT_GCD = |- ∀ a b : int, (int_divides (int_gcd (a, b)) a ∧ int_divides (int_gcd (a, b)) b) ∧ (∀ e : int, int_divides e a ∧ int_divides e b ==> int_divides e (int_gcd (a, b)))
  #|thm INT_GCD_UNIQUE = |- ∀ a b d : int, int_gcd (a, b) = d <=> int_le (int_of_num 0) d ∧ int_divides d a ∧ int_divides d b ∧ (∀ e : int, int_divides e a ∧ int_divides e b ==> int_divides e d)
  #|thm INT_GCD_UNIQUE_ABS = |- ∀ a b d : int, int_gcd (a, b) = int_abs d <=> int_divides d a ∧ int_divides d b ∧ (∀ e : int, int_divides e a ∧ int_divides e b ==> int_divides e d)
  #|thm INT_GCD_REFL = |- ∀ a : int, int_gcd (a, a) = int_abs a
  #|thm INT_GCD_SYM = |- ∀ a b : int, int_gcd (a, b) = int_gcd (b, a)
  #|thm INT_GCD_ASSOC = |- ∀ a b c : int, int_gcd (a, int_gcd (b, c)) = int_gcd (int_gcd (a, b), c)
  #|thm INT_GCD_1 = |- ∀ a : int, int_gcd (a, int_of_num 1) = int_of_num 1 ∧ int_gcd (int_of_num 1, a) = int_of_num 1
  #|thm INT_GCD_0 = |- ∀ a : int, int_gcd (a, int_of_num 0) = int_abs a ∧ int_gcd (int_of_num 0, a) = int_abs a
  #|thm INT_GCD_EQ_0 = |- ∀ a b : int, int_gcd (a, b) = int_of_num 0 <=> a = int_of_num 0 ∧ b = int_of_num 0
  #|thm `INT_GCD_ABS#v1` = |- ∀ a b : int, int_gcd (int_abs a, b) = int_gcd (a, b) ∧ int_gcd (a, int_abs b) = int_gcd (a, b)
  #|thm INT_GCD_ADD = |- (∀ a b : int, int_gcd (int_add a b, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (int_add b a, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_add a b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_add b a) = int_gcd (a, b))
  #|thm INT_GCD_SUB = |- (∀ a b : int, int_gcd (int_sub a b, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (int_sub b a, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_sub a b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_sub b a) = int_gcd (a, b))
  #|thm INT_DIVIDES_GCD_LEFT = |- ∀ m n : int, int_divides m n <=> int_gcd (m, n) = int_abs m
  #|thm INT_DIVIDES_GCD_RIGHT = |- ∀ m n : int, int_divides n m <=> int_gcd (m, n) = int_abs n
  #|thm INT_GCD_EQ = |- ∀ x y u v : int, (∀ d : int, int_divides d x ∧ int_divides d y <=> int_divides d u ∧ int_divides d v) ==> int_gcd (x, y) = int_gcd (u, v)
  #|thm INT_GCD_LNEG = |- ∀ a b : int, int_gcd (int_neg a, b) = int_gcd (a, b)
  #|thm INT_GCD_RNEG = |- ∀ a b : int, int_gcd (a, int_neg b) = int_gcd (a, b)
  #|thm INT_GCD_NEG = |- (∀ a b : int, int_gcd (int_neg a, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_neg b) = int_gcd (a, b))
  #|thm INT_GCD_LABS = |- ∀ a b : int, int_gcd (int_abs a, b) = int_gcd (a, b)
  #|thm INT_GCD_RABS = |- ∀ a b : int, int_gcd (a, int_abs b) = int_gcd (a, b)
  #|thm INT_GCD_ABS = |- (∀ a b : int, int_gcd (int_abs a, b) = int_gcd (a, b)) ∧ (∀ a b : int, int_gcd (a, int_abs b) = int_gcd (a, b))
  #|thm INT_GCD_LMUL = |- ∀ a b c : int, int_gcd (int_mul c a, int_mul c b) = int_mul (int_abs c) (int_gcd (a, b))
  #|thm INT_GCD_RMUL = |- ∀ a b c : int, int_gcd (int_mul a c, int_mul b c) = int_mul (int_gcd (a, b)) (int_abs c)
  #|thm INT_GCD_COPRIME_LMUL = |- ∀ a b c : int, int_coprime (a, b) ==> int_gcd (int_mul a b, c) = int_mul (int_gcd (a, c)) (int_gcd (b, c))
  #|thm INT_GCD_COPRIME_RMUL = |- ∀ a b c : int, int_coprime (b, c) ==> int_gcd (a, int_mul b c) = int_mul (int_gcd (a, b)) (int_gcd (a, c))
  #|thm INT_GCD_COPRIME_DIVIDES_LMUL = |- ∀ a b c : int, int_coprime (a, b) ∧ int_divides a c ==> int_gcd (int_mul a b, c) = int_mul (int_abs a) (int_gcd (b, c))
  #|thm INT_GCD_COPRIME_DIVIDES_RMUL = |- ∀ a b c : int, int_coprime (b, c) ∧ int_divides b a ==> int_gcd (a, int_mul b c) = int_mul (int_abs b) (int_gcd (a, c))
  #|thm INT_GCD_COPRIME_EXISTS = |- ∀ a b : int, ∃ a' b' : int, a = int_mul a' (int_gcd (a, b)) ∧ b = int_mul b' (int_gcd (a, b)) ∧ int_coprime (a', b')
  #|thm INT_ABS_LCM = |- ∀ a b : int, int_abs (int_lcm (a, b)) = int_lcm (a, b)
  #|thm INT_LCM_EQ_0 = |- ∀ m n : int, int_lcm (m, n) = int_of_num 0 <=> m = int_of_num 0 ∨ n = int_of_num 0
  #|thm INT_DIVIDES_LCM = |- ∀ m n r : int, int_divides r m ∨ int_divides r n ==> int_divides r (int_lcm (m, n))
  #|thm INT_LCM_0 = |- (∀ n : int, int_lcm (int_of_num 0, n) = int_of_num 0) ∧ (∀ n : int, int_lcm (n, int_of_num 0) = int_of_num 0)
  #|thm INT_LCM_1 = |- (∀ n : int, int_lcm (int_of_num 1, n) = int_abs n) ∧ (∀ n : int, int_lcm (n, int_of_num 1) = int_abs n)
  #|thm INT_LCM_UNIQUE_ABS = |- ∀ a b m : int, int_lcm (a, b) = int_abs m <=> int_divides a m ∧ int_divides b m ∧ (∀ n : int, int_divides a n ∧ int_divides b n ==> int_divides m n)
  #|thm INT_LCM_UNIQUE = |- ∀ a b m : int, int_lcm (a, b) = m <=> int_le (int_of_num 0) m ∧ int_divides a m ∧ int_divides b m ∧ (∀ n : int, int_divides a n ∧ int_divides b n ==> int_divides m n)
  #|thm INT_LCM_EQ = |- ∀ x y u v : int, (∀ m : int, int_divides x m ∧ int_divides y m <=> int_divides u m ∧ int_divides v m) ==> int_lcm (x, y) = int_lcm (u, v)
  #|thm INT_LCM_REFL = |- ∀ n : int, int_lcm (n, n) = int_abs n
  #|thm INT_LCM_SYM = |- ∀ m n : int, int_lcm (m, n) = int_lcm (n, m)
  #|thm INT_LCM_ASSOC = |- ∀ m n p : int, int_lcm (m, int_lcm (n, p)) = int_lcm (int_lcm (m, n), p)
  #|thm INT_LCM_LNEG = |- ∀ a b : int, int_lcm (int_neg a, b) = int_lcm (a, b)
  #|thm INT_LCM_RNEG = |- ∀ a b : int, int_lcm (a, int_neg b) = int_lcm (a, b)
  #|thm INT_LCM_NEG = |- (∀ a b : int, int_lcm (int_neg a, b) = int_lcm (a, b)) ∧ (∀ a b : int, int_lcm (a, int_neg b) = int_lcm (a, b))
  #|thm INT_LCM_LABS = |- ∀ a b : int, int_lcm (int_abs a, b) = int_lcm (a, b)
  #|thm INT_LCM_RABS = |- ∀ a b : int, int_lcm (a, int_abs b) = int_lcm (a, b)
  #|thm INT_LCM_ABS = |- (∀ a b : int, int_lcm (int_abs a, b) = int_lcm (a, b)) ∧ (∀ a b : int, int_lcm (a, int_abs b) = int_lcm (a, b))
  #|thm INT_LCM_LMUL = |- ∀ a b c : int, int_lcm (int_mul c a, int_mul c b) = int_mul (int_abs c) (int_lcm (a, b))
  #|thm INT_LCM_RMUL = |- ∀ a b c : int, int_lcm (int_mul a c, int_mul b c) = int_mul (int_lcm (a, b)) (int_abs c)
  #|thm INT_COPRIME = |- ∀ a b : int, int_coprime (a, b) <=> (∀ d : int, int_divides d a ∧ int_divides d b ==> int_divides d (int_of_num 1))
  #|thm INT_COPRIME_ALT = |- ∀ a b : int, int_coprime (a, b) <=> (∀ d : int, int_divides d a ∧ int_divides d b <=> int_divides d (int_of_num 1))
  #|thm INT_COPRIME_SYM = |- ∀ a b : int, int_coprime (a, b) <=> int_coprime (b, a)
  #|thm INT_COPRIME_DIVPROD = |- ∀ d a b : int, int_divides d (int_mul a b) ∧ int_coprime (d, a) ==> int_divides d b
  #|thm INT_COPRIME_1 = |- ∀ a : int, int_coprime (a, int_of_num 1) ∧ int_coprime (int_of_num 1, a)
  #|thm INT_GCD_COPRIME = |- ∀ a b a' b' : int, ¬(int_gcd (a, b) = int_of_num 0) ∧ a = int_mul a' (int_gcd (a, b)) ∧ b = int_mul b' (int_gcd (a, b)) ==> int_coprime (a', b')
  #|thm INT_COPRIME_0 = |- (∀ a : int, int_coprime (a, int_of_num 0) <=> int_divides a (int_of_num 1)) ∧ (∀ a : int, int_coprime (int_of_num 0, a) <=> int_divides a (int_of_num 1))
  #|thm INT_COPRIME_MUL = |- ∀ d a b : int, int_coprime (d, a) ∧ int_coprime (d, b) ==> int_coprime (d, int_mul a b)
  #|thm INT_COPRIME_LMUL2 = |- ∀ d a b : int, int_coprime (d, int_mul a b) ==> int_coprime (d, b)
  #|thm INT_COPRIME_RMUL2 = |- ∀ d a b : int, int_coprime (d, int_mul a b) ==> int_coprime (d, a)
  #|thm INT_COPRIME_LMUL = |- ∀ d a b : int, int_coprime (int_mul a b, d) <=> int_coprime (a, d) ∧ int_coprime (b, d)
  #|thm INT_COPRIME_RMUL = |- ∀ d a b : int, int_coprime (d, int_mul a b) <=> int_coprime (d, a) ∧ int_coprime (d, b)
  #|thm INT_COPRIME_REFL = |- ∀ n : int, int_coprime (n, n) <=> int_divides n (int_of_num 1)
  #|thm INT_COPRIME_PLUS1 = |- ∀ n : int, int_coprime (int_add n (int_of_num 1), n) ∧ int_coprime (n, int_add n (int_of_num 1))
  #|thm INT_COPRIME_MINUS1 = |- ∀ n : int, int_coprime (int_sub n (int_of_num 1), n) ∧ int_coprime (n, int_sub n (int_of_num 1))
  #|thm INT_COPRIME_RPOW = |- ∀ m n : int, ∀ k : num, int_coprime (m, int_pow n k) <=> int_coprime (m, n) ∨ k = 0
  #|thm INT_COPRIME_LPOW = |- ∀ m n : int, ∀ k : num, int_coprime (int_pow m k, n) <=> int_coprime (m, n) ∨ k = 0
  #|thm INT_COPRIME_POW2 = |- ∀ m n : int, ∀ k : num, int_coprime (int_pow m k, int_pow n k) <=> int_coprime (m, n) ∨ k = 0
  #|thm INT_COPRIME_POW = |- ∀ n : num, ∀ a d : int, int_coprime (d, a) ==> int_coprime (d, int_pow a n)
  #|thm INT_COPRIME_POW_IMP = |- ∀ n : num, ∀ a b : int, int_coprime (a, b) ==> int_coprime (int_pow a n, int_pow b n)
  #|thm INT_GCD_POW = |- ∀ a b : int, ∀ n : num, int_gcd (int_pow a n, int_pow b n) = int_pow (int_gcd (a, b)) n
  #|thm INT_LCM_POW = |- ∀ a b : int, ∀ n : num, int_lcm (int_pow a n, int_pow b n) = int_pow (int_lcm (a, b)) n
  #|thm INT_DIVISION_DECOMP = |- ∀ a b c : int, int_divides a (int_mul b c) ==> (∃ b' c' : int, a = int_mul b' c' ∧ int_divides b' b ∧ int_divides c' c)
  #|thm INT_DIVIDES_MUL = |- ∀ m n r : int, int_divides m r ∧ int_divides n r ∧ int_coprime (m, n) ==> int_divides (int_mul m n) r
  #|thm INT_CHINESE_REMAINDER = |- ∀ a b u v : int, int_coprime (a, b) ∧ ¬(a = int_of_num 0) ∧ ¬(b = int_of_num 0) ==> (∃ x q1 q2 : int, x = int_add u (int_mul q1 a) ∧ x = int_add v (int_mul q2 b))
  #|thm INT_CHINESE_REMAINDER_USUAL = |- ∀ a b u v : int, int_coprime (a, b) ==> (∃ x : int, `==` x u (int_mod a) ∧ `==` x v (int_mod b))
  #|thm INT_COPRIME_DIVISORS = |- ∀ a b d e : int, int_divides d a ∧ int_divides e b ∧ int_coprime (a, b) ==> int_coprime (d, e)
  #|thm INT_COPRIME_LNEG = |- ∀ a b : int, int_coprime (int_neg a, b) <=> int_coprime (a, b)
  #|thm INT_COPRIME_RNEG = |- ∀ a b : int, int_coprime (a, int_neg b) <=> int_coprime (a, b)
  #|thm INT_COPRIME_NEG = |- (∀ a b : int, int_coprime (int_neg a, b) <=> int_coprime (a, b)) ∧ (∀ a b : int, int_coprime (a, int_neg b) <=> int_coprime (a, b))
  #|thm INT_COPRIME_LABS = |- ∀ a b : int, int_coprime (int_abs a, b) <=> int_coprime (a, b)
  #|thm INT_COPRIME_RABS = |- ∀ a b : int, int_coprime (a, int_abs b) <=> int_coprime (a, b)
  #|thm INT_COPRIME_ABS = |- (∀ a b : int, int_coprime (int_abs a, b) <=> int_coprime (a, b)) ∧ (∀ a b : int, int_coprime (a, int_abs b) <=> int_coprime (a, b))
  #|thm INT_CONG_MOD_0 = |- ∀ x y : int, `==` x y (int_mod (int_of_num 0)) <=> x = y
  #|thm INT_CONG_MOD_1 = |- ∀ x y : int, `==` x y (int_mod (int_of_num 1))
  #|thm INT_CONG = |- ∀ x y n : int, `==` x y (int_mod n) <=> int_divides n (int_sub x y)
  #|thm INT_CONG_MOD_ABS = |- ∀ a b n : int, `==` a b (int_mod (int_abs n)) <=> `==` a b (int_mod n)
  #|thm INT_CONG_MUL_LCANCEL = |- ∀ a n x y : int, int_coprime (a, n) ∧ `==` (int_mul a x) (int_mul a y) (int_mod n) ==> `==` x y (int_mod n)
  #|thm INT_CONG_MUL_RCANCEL = |- ∀ a n x y : int, int_coprime (a, n) ∧ `==` (int_mul x a) (int_mul y a) (int_mod n) ==> `==` x y (int_mod n)
  #|thm INT_CONG_MULT_LCANCEL_ALL = |- ∀ a x y n : int, `==` (int_mul a x) (int_mul a y) (int_mod (int_mul a n)) <=> a = int_of_num 0 ∨ `==` x y (int_mod n)
  #|thm INT_CONG_LMUL = |- ∀ a x y n : int, `==` x y (int_mod n) ==> `==` (int_mul a x) (int_mul a y) (int_mod n)
  #|thm INT_CONG_RMUL = |- ∀ x y a n : int, `==` x y (int_mod n) ==> `==` (int_mul x a) (int_mul y a) (int_mod n)
  #|thm INT_CONG_REFL = |- ∀ x n : int, `==` x x (int_mod n)
  #|thm INT_EQ_IMP_CONG = |- ∀ a b n : int, a = b ==> `==` a b (int_mod n)
  #|thm INT_CONG_SYM = |- ∀ x y n : int, `==` x y (int_mod n) <=> `==` y x (int_mod n)
  #|thm INT_CONG_TRANS = |- ∀ x y z n : int, `==` x y (int_mod n) ∧ `==` y z (int_mod n) ==> `==` x z (int_mod n)
  #|thm INT_CONG_ADD = [n : int] |- ∀ x x' y y' : int, `==` x x' (int_mod n) ∧ `==` y y' (int_mod n) ==> `==` (int_add x y) (int_add x' y') (int_mod n)
  #|thm INT_CONG_SUB = [n : int] |- ∀ x x' y y' : int, `==` x x' (int_mod n) ∧ `==` y y' (int_mod n) ==> `==` (int_sub x y) (int_sub x' y') (int_mod n)
  #|thm INT_CONG_MUL = [n : int] |- ∀ x x' y y' : int, `==` x x' (int_mod n) ∧ `==` y y' (int_mod n) ==> `==` (int_mul x y) (int_mul x' y') (int_mod n)
  #|thm INT_CONG_POW = |- ∀ n : int, ∀ k : num, ∀ x y : int, `==` x y (int_mod n) ==> `==` (int_pow x k) (int_pow y k) (int_mod n)
  #|thm INT_CONG_MUL_1 = |- ∀ n x y : int, `==` x (int_of_num 1) (int_mod n) ∧ `==` y (int_of_num 1) (int_mod n) ==> `==` (int_mul x y) (int_of_num 1) (int_mod n)
  #|thm INT_CONG_POW_1 = |- ∀ a : int, ∀ k : num, ∀ n : int, `==` a (int_of_num 1) (int_mod n) ==> `==` (int_pow a k) (int_of_num 1) (int_mod n)
  #|thm INT_CONG_MUL_LCANCEL_EQ = |- ∀ a n x y : int, int_coprime (a, n) ==> (`==` (int_mul a x) (int_mul a y) (int_mod n) <=> `==` x y (int_mod n))
  #|thm INT_CONG_MUL_RCANCEL_EQ = |- ∀ a n x y : int, int_coprime (a, n) ==> (`==` (int_mul x a) (int_mul y a) (int_mod n) <=> `==` x y (int_mod n))
  #|thm INT_CONG_ADD_LCANCEL_EQ = |- ∀ a n x y : int, `==` (int_add a x) (int_add a y) (int_mod n) <=> `==` x y (int_mod n)
  #|thm INT_CONG_ADD_RCANCEL_EQ = |- ∀ a n x y : int, `==` (int_add x a) (int_add y a) (int_mod n) <=> `==` x y (int_mod n)
  #|thm INT_CONG_ADD_RCANCEL = |- ∀ a n x y : int, `==` (int_add x a) (int_add y a) (int_mod n) ==> `==` x y (int_mod n)
  #|thm INT_CONG_ADD_LCANCEL = |- ∀ a n x y : int, `==` (int_add a x) (int_add a y) (int_mod n) ==> `==` x y (int_mod n)
  #|thm INT_CONG_ADD_LCANCEL_EQ_0 = |- ∀ a n x : int, ∀ y : '?1, `==` (int_add a x) a (int_mod n) <=> `==` x (int_of_num 0) (int_mod n)
  #|thm INT_CONG_ADD_RCANCEL_EQ_0 = |- ∀ a n x : int, ∀ y : '?1, `==` (int_add x a) a (int_mod n) <=> `==` x (int_of_num 0) (int_mod n)
  #|thm INT_CONG_INT_DIVIDES_MODULUS = |- ∀ x y m n : int, `==` x y (int_mod m) ∧ int_divides n m ==> `==` x y (int_mod n)
  #|thm INT_CONG_0_DIVIDES = |- ∀ n x : int, `==` x (int_of_num 0) (int_mod n) <=> int_divides n x
  #|thm INT_CONG_1_DIVIDES = |- ∀ n x : int, `==` x (int_of_num 1) (int_mod n) ==> int_divides n (int_sub x (int_of_num 1))
  #|thm INT_CONG_DIVIDES = |- ∀ x y n : int, `==` x y (int_mod n) ==> (int_divides n x <=> int_divides n y)
  #|thm INT_CONG_COPRIME = |- ∀ x y n : int, `==` x y (int_mod n) ==> (int_coprime (n, x) <=> int_coprime (n, y))
  #|thm INT_COPRIME_RREM = |- ∀ m n : int, int_coprime (m, rem n m) <=> int_coprime (m, n)
  #|thm INT_COPRIME_LREM = [n : int] |- ∀ a : int, ∀ b : '?1, int_coprime (rem a n, n) <=> int_coprime (a, n)
  #|thm INT_CONG_GCD_RIGHT = |- ∀ x y n : int, `==` x y (int_mod n) ==> int_gcd (n, x) = int_gcd (n, y)
  #|thm INT_CONG_GCD_LEFT = |- ∀ x y n : int, `==` x y (int_mod n) ==> int_gcd (x, n) = int_gcd (y, n)
  #|thm INT_CONG_TO_1 = |- ∀ a n : int, `==` a (int_of_num 1) (int_mod n) <=> (∃ m : int, a = int_add (int_of_num 1) (int_mul m n))
  #|thm INT_CONG_SOLVE = |- ∀ a b n : int, int_coprime (a, n) ==> (∃ x : int, `==` (int_mul a x) b (int_mod n))
  #|thm INT_CONG_SOLVE_EQ = |- ∀ n a b : int, (∃ x : int, `==` (int_mul a x) b (int_mod n)) <=> int_divides (int_gcd (a, n)) b
  #|thm INT_CONG_SOLVE_UNIQUE = |- ∀ a b n : int, int_coprime (a, n) ==> (∀ x y : int, `==` (int_mul a x) b (int_mod n) ∧ `==` (int_mul a y) b (int_mod n) ==> `==` x y (int_mod n))
  #|thm INT_CONG_CHINESE = [x : int, y : int, a : int, b : int] |- int_coprime (a, b) ∧ `==` x y (int_mod a) ∧ `==` x y (int_mod b) ==> `==` x y (int_mod (int_mul a b))
  #|thm INT_CHINESE_REMAINDER_COPRIME = |- ∀ a b m n : int, int_coprime (a, b) ∧ ¬(a = int_of_num 0) ∧ ¬(b = int_of_num 0) ∧ int_coprime (m, a) ∧ int_coprime (n, b) ==> (∃ x : int, int_coprime (x, int_mul a b) ∧ `==` x m (int_mod a) ∧ `==` x n (int_mod b))
  #|thm INT_CHINESE_REMAINDER_COPRIME_UNIQUE = |- ∀ a b m n x y : int, int_coprime (a, b) ∧ `==` x m (int_mod a) ∧ `==` x n (int_mod b) ∧ `==` y m (int_mod a) ∧ `==` y n (int_mod b) ==> `==` x y (int_mod (int_mul a b))
  #|thm SOLVABLE_GCD = |- ∀ a b n : int, int_divides (int_gcd (a, n)) b ==> (∃ x : int, `==` (int_mul a x) b (int_mod n))
  #|thm INT_LINEAR_CONG_POS = |- ∀ n a x : int, ¬(n = int_of_num 0) ==> (∃ y : int, int_le (int_of_num 0) y ∧ `==` (int_mul a x) (int_mul a y) (int_mod n))
  #|thm INT_CONG_SOLVE_POS = |- ∀ a b n : int, int_coprime (a, n) ∧ ¬(n = int_of_num 0 ∧ int_abs a = int_of_num 1) ==> (∃ x : int, int_le (int_of_num 0) x ∧ `==` (int_mul a x) b (int_mod n))
  #|thm INT_CONG_IMP_EQ = |- ∀ x y n : int, int_lt (int_abs (int_sub x y)) n ∧ `==` x y (int_mod n) ==> x = y
  #|thm INT_CONG_DIV = |- ∀ m n a b : int, ¬(m = int_of_num 0) ∧ `==` a (int_mul m b) (int_mod (int_mul m n)) ==> `==` (div a m) b (int_mod n)
  #|thm INT_CONG_DIV_COPRIME = |- ∀ m n a b : int, int_coprime (m, n) ∧ int_divides m a ∧ `==` a (int_mul m b) (int_mod n) ==> `==` (div a m) b (int_mod n)
  #|thm INT_CRT_STRONG = |- ∀ a1 a2 n1 n2 : int, `==` a1 a2 (int_mod (int_gcd (n1, n2))) ==> (∃ x : int, `==` x a1 (int_mod n1) ∧ `==` x a2 (int_mod n2))
  #|thm INT_CRT_STRONG_IFF = |- ∀ a1 a2 n1 n2 : int, (∃ x : int, `==` x a1 (int_mod n1) ∧ `==` x a2 (int_mod n2)) <=> `==` a1 a2 (int_mod (int_gcd (n1, n2)))
  #|thm EVEN_SQUARE_MOD4 = [n : int] |- `==` (int_pow (int_mul (int_of_num 2) n) 2) (int_of_num 0) (int_mod (int_of_num 4))
  #|thm ODD_SQUARE_MOD4 = [n : int] |- `==` (int_pow (int_add (int_mul (int_of_num 2) n) (int_of_num 1)) 2) (int_of_num 1) (int_mod (int_of_num 4))
  #|thm INT_DIVIDES_LE = |- ∀ x y : int, int_divides x y ==> int_le (int_abs x) (int_abs y) ∨ y = int_of_num 0
  #|thm INT_DIVIDES_POW_LE = |- ∀ p : int, ∀ m n : num, int_le (int_of_num 2) (int_abs p) ==> (int_divides (int_pow p m) (int_pow p n) <=> m <= n)
  #|thm int_prime = |- ∀ p : int, int_prime p <=> int_gt (int_abs p) (int_of_num 1) ∧ (∀ x : int, int_divides x p ==> int_abs x = int_of_num 1 ∨ int_abs x = int_abs p)
  #|thm INT_PRIME_NEG = |- ∀ p : int, int_prime (int_neg p) <=> int_prime p
  #|thm INT_PRIME_ABS = |- ∀ p : int, int_prime (int_abs p) <=> int_prime p
  #|thm INT_PRIME_GE_2 = |- ∀ p : int, int_prime p ==> int_le (int_of_num 2) (int_abs p)
  #|thm INT_PRIME_0 = |- ¬int_prime (int_of_num 0)
  #|thm INT_PRIME_1 = |- ¬int_prime (int_of_num 1)
  #|thm INT_PRIME_2 = |- int_prime (int_of_num 2)
  #|thm INT_PRIME_FACTOR = |- ∀ x : int, ¬(int_abs x = int_of_num 1) ==> (∃ p : int, int_prime p ∧ int_divides p x)
  #|thm INT_PRIME_FACTOR_LT = |- ∀ n m p : int, int_prime p ∧ ¬(n = int_of_num 0) ∧ n = int_mul p m ==> int_lt (int_abs m) (int_abs n)
  #|thm INT_PRIME_FACTOR_INDUCT = |- ∀ P : int -> bool, P (int_of_num 0) ∧ P (int_of_num 1) ∧ P (int_neg (int_of_num 1)) ∧ (∀ p n : int, int_prime p ∧ ¬(n = int_of_num 0) ∧ P n ==> P (int_mul p n)) ==> (∀ n : int, P n)
  #|thm INT_DIVIDES_FACT = |- ∀ n : num, ∀ x : int, int_le (int_of_num 1) (int_abs x) ∧ int_le (int_abs x) (int_of_num n) ==> int_divides x (int_of_num (FACT n))
  #|thm INT_EUCLID_BOUND = |- ∀ n : num, ∃ p : int, int_prime p ∧ int_lt (int_of_num n) p ∧ int_le p (int_add (int_of_num (FACT n)) (int_of_num 1))
  #|thm INT_EUCLID = |- ∀ n : int, ∃ p : int, int_prime p ∧ int_gt p n
  #|thm INT_PRIMES_INFINITE = |- INFINITE (GSPEC (λ `GEN%PVAR%1` : int, ∃ p : int, SETSPEC `GEN%PVAR%1` (int_prime p) p))
  #|thm INT_COPRIME_PRIME = |- ∀ p a b : int, int_coprime (a, b) ==> ¬(int_prime p ∧ int_divides p a ∧ int_divides p b)
  #|thm INT_COPRIME_PRIME_EQ = |- ∀ a b : int, int_coprime (a, b) <=> (∀ p : int, ¬(int_prime p ∧ int_divides p a ∧ int_divides p b))
  #|thm INT_PRIME_COPRIME = |- ∀ x p : int, int_prime p ==> int_divides p x ∨ int_coprime (p, x)
  #|thm INT_PRIME_COPRIME_EQ = |- ∀ p n : int, int_prime p ==> (int_coprime (p, n) <=> ¬int_divides p n)
  #|thm INT_COPRIME_PRIMEPOW = |- ∀ p : int, ∀ k : num, ∀ m : int, int_prime p ∧ ¬(k = 0) ==> (int_coprime (m, int_pow p k) <=> ¬int_divides p m)
  #|thm INT_COPRIME_BEZOUT = |- ∀ a b : int, int_coprime (a, b) <=> (∃ x y : int, int_add (int_mul a x) (int_mul b y) = int_of_num 1)
  #|thm INT_COPRIME_BEZOUT_ALT = |- ∀ a b : int, int_coprime (a, b) ==> (∃ x y : int, int_mul a x = int_add (int_mul b y) (int_of_num 1))
  #|thm INT_BEZOUT_PRIME = |- ∀ a p : int, int_prime p ∧ ¬int_divides p a ==> (∃ x y : int, int_mul a x = int_add (int_mul p y) (int_of_num 1))
  #|thm INT_PRIME_DIVPROD = |- ∀ p a b : int, int_prime p ∧ int_divides p (int_mul a b) ==> int_divides p a ∨ int_divides p b
  #|thm INT_PRIME_DIVPROD_EQ = |- ∀ p a b : int, int_prime p ==> (int_divides p (int_mul a b) <=> int_divides p a ∨ int_divides p b)
  #|thm INT_PRIME_DIVPOW = |- ∀ n : num, ∀ p x : int, int_prime p ∧ int_divides p (int_pow x n) ==> int_divides p x
  #|thm INT_PRIME_DIVPOW_N = |- ∀ n : num, ∀ p x : int, int_prime p ∧ int_divides p (int_pow x n) ==> int_divides (int_pow p n) (int_pow x n)
  #|thm INT_COPRIME_SOS = |- ∀ x y : int, int_coprime (x, y) ==> int_coprime (int_mul x y, int_add (int_pow x 2) (int_pow y 2))
  #|thm INT_PRIME_IMP_NZ = |- ∀ p : int, int_prime p ==> ¬(p = int_of_num 0)
  #|thm INT_DISTINCT_PRIME_COPRIME = |- ∀ p q : int, int_prime p ∧ int_prime q ∧ ¬(int_abs p = int_abs q) ==> int_coprime (p, q)
  #|thm INT_PRIME_COPRIME_LT = |- ∀ x p : int, int_prime p ∧ int_lt (int_of_num 0) (int_abs x) ∧ int_lt (int_abs x) (int_abs p) ==> int_coprime (x, p)
  #|thm INT_DIVIDES_PRIME_PRIME = |- ∀ p q : int, int_prime p ∧ int_prime q ==> (int_divides p q <=> int_abs p = int_abs q)
  #|thm INT_COPRIME_POW_DIVPROD = [n : num] |- ∀ d a b : int, int_divides (int_pow d n) (int_mul a b) ∧ int_coprime (d, a) ==> int_divides (int_pow d n) b
  #|thm INT_PRIME_COPRIME_CASES = |- ∀ p a b : int, int_prime p ∧ int_coprime (a, b) ==> int_coprime (p, a) ∨ int_coprime (p, b)
  #|thm INT_PRIME_DIVPROD_POW = |- ∀ n : num, ∀ p a b : int, int_prime p ∧ int_coprime (a, b) ∧ int_divides (int_pow p n) (int_mul a b) ==> int_divides (int_pow p n) a ∨ int_divides (int_pow p n) b
  #|thm INT_DIVIDES_POW2_REV = |- ∀ n : num, ∀ a b : int, int_divides (int_pow a n) (int_pow b n) ∧ ¬(n = 0) ==> int_divides a b
  #|thm INT_DIVIDES_POW2_EQ = |- ∀ n : num, ∀ a b : int, ¬(n = 0) ==> (int_divides (int_pow a n) (int_pow b n) <=> int_divides a b)
  #|thm INT_POW_MUL_EXISTS = |- ∀ m n p : int, ∀ k : num, ¬(m = int_of_num 0) ∧ int_mul (int_pow m k) n = int_pow p k ==> (∃ q : int, n = int_pow q k)
  #|thm INT_COPRIME_POW_ABS = |- ∀ n : num, ∀ a b c : int, int_coprime (a, b) ∧ int_mul a b = int_pow c n ==> (∃ r s : int, int_abs a = int_pow r n ∧ int_abs b = int_pow s n)
  #|thm INT_COPRIME_POW_ODD = |- ∀ n : num, ∀ a b c : int, ODD n ∧ int_coprime (a, b) ∧ int_mul a b = int_pow c n ==> (∃ r s : int, a = int_pow r n ∧ b = int_pow s n)
  #|thm INT_DIVIDES_PRIME_POW_LE = |- ∀ p q : int, ∀ m n : num, int_prime p ∧ int_prime q ==> (int_divides (int_pow p m) (int_pow q n) <=> m = 0 ∨ int_abs p = int_abs q ∧ m <= n)
  #|thm INT_EQ_PRIME_POW_ABS = |- ∀ p q : int, ∀ m n : num, int_prime p ∧ int_prime q ==> (int_pow (int_abs p) m = int_pow (int_abs q) n <=> m = 0 ∧ n = 0 ∨ int_abs p = int_abs q ∧ m = n)
  #|thm INT_EQ_PRIME_POW_POS = |- ∀ p q : int, ∀ m n : num, int_prime p ∧ int_prime q ∧ int_le (int_of_num 0) p ∧ int_le (int_of_num 0) q ==> (int_pow p m = int_pow q n <=> m = 0 ∧ n = 0 ∨ p = q ∧ m = n)
  #|thm INT_DIVIDES_FACT_PRIME = |- ∀ p : int, int_prime p ==> (∀ n : num, int_divides p (int_of_num (FACT n)) <=> int_le (int_abs p) (int_of_num n))
  #|
  #|state pair_def int_prime

///|
fn init {
  @theory.register_interface("Library/integer", theory_interface)
}
