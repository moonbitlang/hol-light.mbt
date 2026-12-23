// Checked-in human-readable theory interface for Library/floor.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/floor`.

///|
pub let theory_interface : String =
  #|theory "Library/floor"
  #|
  #|const rational : real -> bool
  #|const floor : real -> real
  #|const frac : real -> real
  #|
  #|def rational = (λ _v1 : real, ∃ m n : real, integer m ∧ integer n ∧ ¬(n = real_of_num 0) ∧ _v1 = real_div m n)
  #|def floor = `@` (λ n : prod(num, prod(num, prod(num, prod(num, num)))) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∃ r : real -> real, ∀ x : real, integer (n _v1 x) ∧ real_le (real_of_num 0) (r x) ∧ real_lt (r x) (real_of_num 1) ∧ x = real_add (n _v1 x) (r x)) (102, 108, 111, 111, 114)
  #|def frac = `@` (λ r : prod(num, prod(num, prod(num, num))) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ x : real, integer (floor x) ∧ real_le (real_of_num 0) (r _v1 x) ∧ real_lt (r _v1 x) (real_of_num 1) ∧ x = real_add (floor x) (r _v1 x)) (102, 114, 97, 99)
  #|
  #|thm INTEGER_CASES = [x : real] |- integer x <=> (∃ n : num, x = real_of_num n) ∨ (∃ n : num, x = real_neg (real_of_num n))
  #|thm REAL_ABS_INTEGER_LEMMA = |- ∀ x : real, integer x ∧ ¬(x = real_of_num 0) ==> real_le (real_of_num 1) (real_abs x)
  #|thm INTEGER_CLOSED = |- (∀ n : num, integer (real_of_num n)) ∧ (∀ x y : real, integer x ∧ integer y ==> integer (real_add x y)) ∧ (∀ x y : real, integer x ∧ integer y ==> integer (real_sub x y)) ∧ (∀ x y : real, integer x ∧ integer y ==> integer (real_mul x y)) ∧ (∀ x : real, ∀ r : num, integer x ==> integer (real_pow x r)) ∧ (∀ x : real, integer x ==> integer (real_neg x)) ∧ (∀ x : real, integer x ==> integer (real_abs x)) ∧ (∀ x y : real, integer x ∧ integer y ==> integer (real_max x y)) ∧ (∀ x y : real, integer x ∧ integer y ==> integer (real_min x y))
  #|thm INTEGER_ADD = |- ∀ x y : real, integer x ∧ integer y ==> integer (real_add x y)
  #|thm INTEGER_SUB = |- ∀ x y : real, integer x ∧ integer y ==> integer (real_sub x y)
  #|thm INTEGER_MUL = |- ∀ x y : real, integer x ∧ integer y ==> integer (real_mul x y)
  #|thm INTEGER_POW = |- ∀ x : real, ∀ n : num, integer x ==> integer (real_pow x n)
  #|thm REAL_LE_INTEGERS = |- ∀ x y : real, integer x ∧ integer y ==> (real_le x y <=> x = y ∨ real_le (real_add x (real_of_num 1)) y)
  #|thm REAL_LE_CASES_INTEGERS = |- ∀ x y : real, integer x ∧ integer y ==> real_le x y ∨ real_le (real_add y (real_of_num 1)) x
  #|thm REAL_LE_REVERSE_INTEGERS = |- ∀ x y : real, integer x ∧ integer y ∧ ¬real_le (real_add y (real_of_num 1)) x ==> real_le x y
  #|thm REAL_LT_INTEGERS = |- ∀ x y : real, integer x ∧ integer y ==> (real_lt x y <=> real_le (real_add x (real_of_num 1)) y)
  #|thm REAL_EQ_INTEGERS = |- ∀ x y : real, integer x ∧ integer y ==> (x = y <=> real_lt (real_abs (real_sub x y)) (real_of_num 1))
  #|thm REAL_EQ_INTEGERS_IMP = |- ∀ x y : real, integer x ∧ integer y ∧ real_lt (real_abs (real_sub x y)) (real_of_num 1) ==> x = y
  #|thm INTEGER_NEG = |- ∀ x : real, integer (real_neg x) <=> integer x
  #|thm INTEGER_ABS = |- ∀ x : real, integer (real_abs x) <=> integer x
  #|thm INTEGER_POS = |- ∀ x : real, real_le (real_of_num 0) x ==> (integer x <=> (∃ n : num, x = real_of_num n))
  #|thm NONNEGATIVE_INTEGER = |- ∀ x : real, integer x ∧ real_le (real_of_num 0) x <=> (∃ n : num, x = real_of_num n)
  #|thm NONPOSITIVE_INTEGER = |- ∀ x : real, integer x ∧ real_le x (real_of_num 0) <=> (∃ n : num, x = real_neg (real_of_num n))
  #|thm NONPOSITIVE_INTEGER_ALT = |- ∀ x : real, integer x ∧ real_le x (real_of_num 0) <=> (∃ n : num, real_add x (real_of_num n) = real_of_num 0)
  #|thm INTEGER_ADD_EQ = |- (∀ x y : real, integer x ==> (integer (real_add x y) <=> integer y)) ∧ (∀ x y : real, integer y ==> (integer (real_add x y) <=> integer x))
  #|thm INTEGER_SUB_EQ = |- (∀ x y : real, integer x ==> (integer (real_sub x y) <=> integer y)) ∧ (∀ x y : real, integer y ==> (integer (real_sub x y) <=> integer x))
  #|thm FORALL_INTEGER = |- ∀ P : real -> bool, (∀ n : num, P (real_of_num n)) ∧ (∀ x : real, P x ==> P (real_neg x)) ==> (∀ x : real, integer x ==> P x)
  #|thm INTEGER_SUM = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> integer (f x)) ==> integer (sum s f)
  #|thm INTEGER_ABS_MUL_EQ_1 = |- ∀ x y : real, integer x ∧ integer y ==> (real_abs (real_mul x y) = real_of_num 1 <=> real_abs x = real_of_num 1 ∧ real_abs y = real_of_num 1)
  #|thm INTEGER_DIV = |- ∀ m n : num, integer (real_div (real_of_num m) (real_of_num n)) <=> n = 0 ∨ num_divides n m
  #|thm rational = |- ∀ x : real, rational x <=> (∃ m n : real, integer m ∧ integer n ∧ ¬(n = real_of_num 0) ∧ x = real_div m n)
  #|thm RATIONAL_INTEGER = |- ∀ x : real, integer x ==> rational x
  #|thm RATIONAL_NUM = |- ∀ n : num, rational (real_of_num n)
  #|thm RATIONAL_NEG = |- ∀ x : real, rational x ==> rational (real_neg x)
  #|thm RATIONAL_ABS = |- ∀ x : real, rational x ==> rational (real_abs x)
  #|thm RATIONAL_INV = |- ∀ x : real, rational x ==> rational (real_inv x)
  #|thm RATIONAL_ADD = |- ∀ x y : real, rational x ∧ rational y ==> rational (real_add x y)
  #|thm RATIONAL_SUB = |- ∀ x y : real, rational x ∧ rational y ==> rational (real_sub x y)
  #|thm RATIONAL_MUL = |- ∀ x y : real, rational x ∧ rational y ==> rational (real_mul x y)
  #|thm RATIONAL_DIV = |- ∀ x y : real, rational x ∧ rational y ==> rational (real_div x y)
  #|thm RATIONAL_POW = |- ∀ x : real, ∀ n : num, rational x ==> rational (real_pow x n)
  #|thm RATIONAL_CLOSED = |- (∀ n : num, rational (real_of_num n)) ∧ (∀ x : real, integer x ==> rational x) ∧ (∀ x y : real, rational x ∧ rational y ==> rational (real_add x y)) ∧ (∀ x y : real, rational x ∧ rational y ==> rational (real_sub x y)) ∧ (∀ x y : real, rational x ∧ rational y ==> rational (real_mul x y)) ∧ (∀ x y : real, rational x ∧ rational y ==> rational (real_div x y)) ∧ (∀ x : real, ∀ r : num, rational x ==> rational (real_pow x r)) ∧ (∀ x : real, rational x ==> rational (real_neg x)) ∧ (∀ x : real, rational x ==> rational (real_inv x)) ∧ (∀ x : real, rational x ==> rational (real_abs x))
  #|thm RATIONAL_NEG_EQ = |- ∀ x : real, rational (real_neg x) <=> rational x
  #|thm RATIONAL_ABS_EQ = |- ∀ x : real, rational (real_abs x) <=> rational x
  #|thm RATIONAL_INV_EQ = |- ∀ x : real, rational (real_inv x) <=> rational x
  #|thm RATIONAL_SUM = |- ∀ s : '?1 -> bool, ∀ x : '?1 -> real, (∀ i : '?1, IN i s ==> rational (x i)) ==> rational (sum s x)
  #|thm RATIONAL_ALT = |- ∀ x : real, rational x <=> (∃ p q : num, ¬(q = 0) ∧ real_abs x = real_div (real_of_num p) (real_of_num q))
  #|thm REAL_TRUNCATE_POS = |- ∀ x : real, real_le (real_of_num 0) x ==> (∃ n : num, ∃ r : real, real_le (real_of_num 0) r ∧ real_lt r (real_of_num 1) ∧ x = real_add (real_of_num n) r)
  #|thm REAL_TRUNCATE = |- ∀ x : real, ∃ n r : real, integer n ∧ real_le (real_of_num 0) r ∧ real_lt r (real_of_num 1) ∧ x = real_add n r
  #|thm FLOOR_FRAC = |- ∀ x : real, integer (floor x) ∧ real_le (real_of_num 0) (frac x) ∧ real_lt (frac x) (real_of_num 1) ∧ x = real_add (floor x) (frac x)
  #|thm FLOOR_UNIQUE = |- ∀ x a : real, integer a ∧ real_le a x ∧ real_lt x (real_add a (real_of_num 1)) <=> floor x = a
  #|thm FLOOR_EQ_0 = |- ∀ x : real, floor x = real_of_num 0 <=> real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1)
  #|thm FLOOR = |- ∀ x : real, integer (floor x) ∧ real_le (floor x) x ∧ real_lt x (real_add (floor x) (real_of_num 1))
  #|thm FLOOR_DOUBLE = |- ∀ u : real, real_le (real_mul (real_of_num 2) (floor u)) (floor (real_mul (real_of_num 2) u)) ∧ real_le (floor (real_mul (real_of_num 2) u)) (real_add (real_mul (real_of_num 2) (floor u)) (real_of_num 1))
  #|thm FRAC_FLOOR = |- ∀ x : real, frac x = real_sub x (floor x)
  #|thm FLOOR_NUM = |- ∀ n : num, floor (real_of_num n) = real_of_num n
  #|thm REAL_LE_FLOOR = |- ∀ x n : real, integer n ==> (real_le n (floor x) <=> real_le n x)
  #|thm REAL_FLOOR_LE = |- ∀ x n : real, integer n ==> (real_le (floor x) n <=> real_lt (real_sub x (real_of_num 1)) n)
  #|thm REAL_FLOOR_LT = |- ∀ x n : real, integer n ==> (real_lt (floor x) n <=> real_lt x n)
  #|thm REAL_LT_FLOOR = |- ∀ x n : real, integer n ==> (real_lt n (floor x) <=> real_le n (real_sub x (real_of_num 1)))
  #|thm FLOOR_POS = |- ∀ x : real, real_le (real_of_num 0) x ==> (∃ n : num, floor x = real_of_num n)
  #|thm FLOOR_DIV_DIV = |- ∀ m n : num, ¬(m = 0) ==> floor (real_div (real_of_num n) (real_of_num m)) = real_of_num (DIV n m)
  #|thm FLOOR_MONO = |- ∀ x y : real, real_le x y ==> real_le (floor x) (floor y)
  #|thm REAL_FLOOR_EQ = |- ∀ x : real, floor x = x <=> integer x
  #|thm REAL_FLOOR_LT_REFL = |- ∀ x : real, real_lt (floor x) x <=> ¬integer x
  #|thm REAL_FRAC_EQ_0 = |- ∀ x : real, frac x = real_of_num 0 <=> integer x
  #|thm REAL_FRAC_POS_LT = |- ∀ x : real, real_lt (real_of_num 0) (frac x) <=> ¬integer x
  #|thm FRAC_NUM = |- ∀ n : num, frac (real_of_num n) = real_of_num 0
  #|thm REAL_FLOOR_REFL = |- ∀ x : real, integer x ==> floor x = x
  #|thm REAL_FRAC_ZERO = |- ∀ x : real, integer x ==> frac x = real_of_num 0
  #|thm REAL_FLOOR_ADD = |- ∀ x y : real, floor (real_add x y) = COND (real_lt (real_add (frac x) (frac y)) (real_of_num 1)) (real_add (floor x) (floor y)) (real_add (real_add (floor x) (floor y)) (real_of_num 1))
  #|thm REAL_FLOOR_TRIANGLE = |- ∀ x y : real, real_le (real_add (floor x) (floor y)) (floor (real_add x y)) ∧ real_le (floor (real_add x y)) (real_add (real_add (floor x) (floor y)) (real_of_num 1))
  #|thm REAL_FLOOR_NEG = |- ∀ x : real, floor (real_neg x) = COND (integer x) (real_neg x) (real_neg (real_add (floor x) (real_of_num 1)))
  #|thm REAL_FRAC_ADD = |- ∀ x y : real, frac (real_add x y) = COND (real_lt (real_add (frac x) (frac y)) (real_of_num 1)) (real_add (frac x) (frac y)) (real_sub (real_add (frac x) (frac y)) (real_of_num 1))
  #|thm FLOOR_POS_LE = |- ∀ x : real, real_le (real_of_num 0) (floor x) <=> real_le (real_of_num 0) x
  #|thm FRAC_UNIQUE = |- ∀ x a : real, integer (real_sub x a) ∧ real_le (real_of_num 0) a ∧ real_lt a (real_of_num 1) <=> frac x = a
  #|thm REAL_FRAC_EQ = |- ∀ x : real, frac x = x <=> real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1)
  #|thm INTEGER_ROUND = |- ∀ x : real, ∃ n : real, integer n ∧ real_le (real_abs (real_sub x n)) (real_div (real_of_num 1) (real_of_num 2))
  #|thm FRAC_DIV_MOD = |- ∀ m n : num, ¬(n = 0) ==> frac (real_div (real_of_num m) (real_of_num n)) = real_div (real_of_num (MOD m n)) (real_of_num n)
  #|thm FRAC_NEG = |- ∀ x : real, frac (real_neg x) = COND (integer x) (real_of_num 0) (real_sub (real_of_num 1) (frac x))
  #|thm REAL_FLOOR_FLOOR_DIV = |- ∀ x : real, ∀ n : num, floor (real_div (floor x) (real_of_num n)) = floor (real_div x (real_of_num n))
  #|thm INTEGER_EXISTS_BETWEEN_ALT = |- ∀ x y : real, real_le (real_add x (real_of_num 1)) y ==> (∃ n : real, integer n ∧ real_lt x n ∧ real_le n y)
  #|thm INTEGER_EXISTS_BETWEEN_LT = |- ∀ x y : real, real_lt (real_add x (real_of_num 1)) y ==> (∃ n : real, integer n ∧ real_lt x n ∧ real_lt n y)
  #|thm INTEGER_EXISTS_BETWEEN = |- ∀ x y : real, real_le (real_add x (real_of_num 1)) y ==> (∃ n : real, integer n ∧ real_le x n ∧ real_lt n y)
  #|thm INTEGER_EXISTS_BETWEEN_ABS = |- ∀ x y : real, real_le (real_of_num 1) (real_abs (real_sub x y)) ==> (∃ n : real, integer n ∧ (real_le x n ∧ real_lt n y ∨ real_le y n ∧ real_lt n x))
  #|thm INTEGER_EXISTS_BETWEEN_ABS_LT = |- ∀ x y : real, real_lt (real_of_num 1) (real_abs (real_sub x y)) ==> (∃ n : real, integer n ∧ (real_lt x n ∧ real_lt n y ∨ real_lt y n ∧ real_lt n x))
  #|thm REAL_OF_INT_OF_REAL = |- ∀ x : real, integer x ==> real_of_int (int_of_real x) = x
  #|thm IMAGE_REAL_OF_INT_UNIV = |- IMAGE real_of_int UNIV[int] = integer
  #|thm HAS_SIZE_INTSEG_NUM = |- ∀ m n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (integer x ∧ real_le (real_of_num m) x ∧ real_le x (real_of_num n)) x)) (n + 1 - m)
  #|thm FINITE_INTSEG = |- ∀ a b : real, FINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (integer x ∧ real_le a x ∧ real_le x b) x))
  #|thm HAS_SIZE_INTSEG_INT = |- ∀ a b : real, integer a ∧ integer b ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (integer x ∧ real_le a x ∧ real_le x b) x)) (COND (real_lt b a) 0 (num_of_int (int_of_real (real_add (real_sub b a) (real_of_num 1)))))
  #|thm CARD_INTSEG_INT = |- ∀ a b : real, integer a ∧ integer b ==> CARD (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (integer x ∧ real_le a x ∧ real_le x b) x)) = COND (real_lt b a) 0 (num_of_int (int_of_real (real_add (real_sub b a) (real_of_num 1))))
  #|thm REAL_CARD_INTSEG_INT = |- ∀ a b : real, integer a ∧ integer b ==> real_of_num (CARD (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (integer x ∧ real_le a x ∧ real_le x b) x))) = COND (real_lt b a) (real_of_num 0) (real_add (real_sub b a) (real_of_num 1))
  #|thm INFINITE_INTEGER = |- INFINITE integer
  #|thm INFINITE_RATIONAL = |- INFINITE rational
  #|thm PADIC_RATIONAL_APPROXIMATION_STRADDLE = |- ∀ p x e : real, real_lt (real_of_num 0) e ∧ real_lt (real_of_num 1) p ==> (∃ n : num, ∃ q r : real, integer q ∧ integer r ∧ real_lt (real_div q (real_pow p n)) x ∧ real_lt x (real_div r (real_pow p n)) ∧ real_lt (real_abs (real_sub (real_div q (real_pow p n)) (real_div r (real_pow p n)))) e)
  #|thm PADIC_RATIONAL_APPROXIMATION_STRADDLE_POS = |- ∀ p x e : real, real_lt (real_of_num 0) e ∧ real_lt (real_of_num 1) p ∧ real_lt (real_of_num 0) x ==> (∃ n q r : num, real_lt (real_div (real_of_num q) (real_pow p n)) x ∧ real_lt x (real_div (real_of_num r) (real_pow p n)) ∧ real_lt (real_abs (real_sub (real_div (real_of_num q) (real_pow p n)) (real_div (real_of_num r) (real_pow p n)))) e)
  #|thm PADIC_RATIONAL_APPROXIMATION_STRADDLE_POS_LE = |- ∀ p x e : real, real_lt (real_of_num 0) e ∧ real_lt (real_of_num 1) p ∧ real_le (real_of_num 0) x ==> (∃ n q r : num, real_le (real_div (real_of_num q) (real_pow p n)) x ∧ real_lt x (real_div (real_of_num r) (real_pow p n)) ∧ real_lt (real_abs (real_sub (real_div (real_of_num q) (real_pow p n)) (real_div (real_of_num r) (real_pow p n)))) e)
  #|thm RATIONAL_APPROXIMATION = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ r : real, rational r ∧ real_lt (real_abs (real_sub r x)) e)
  #|thm RATIONAL_BETWEEN = |- ∀ a b : real, real_lt a b ==> (∃ q : real, rational q ∧ real_lt a q ∧ real_lt q b)
  #|thm RATIONAL_BETWEEN_EQ = |- ∀ a b : real, (∃ q : real, rational q ∧ real_lt a q ∧ real_lt q b) <=> real_lt a b
  #|thm RATIONAL_APPROXIMATION_STRADDLE = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ a b : real, rational a ∧ rational b ∧ real_lt a x ∧ real_lt x b ∧ real_lt (real_abs (real_sub b a)) e)
  #|thm RATIONAL_APPROXIMATION_ABOVE = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ q : real, rational q ∧ real_lt x q ∧ real_lt q (real_add x e))
  #|thm RATIONAL_APPROXIMATION_BELOW = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ q : real, rational q ∧ real_lt (real_sub x e) q ∧ real_lt q x)
  #|thm INFINITE_RATIONAL_IN_RANGE = |- ∀ a b : real, real_lt a b ==> INFINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ q : real, SETSPEC `GEN%PVAR%1` (rational q ∧ real_lt a q ∧ real_lt q b) q))
  #|thm REAL_CONGRUENCE = |- ∀ a b n : num, `==` a b (num_mod n) <=> COND (n = 0) (real_of_num a = real_of_num b) (integer (real_div (real_sub (real_of_num a) (real_of_num b)) (real_of_num n)))
  #|thm REAL_INT_CONGRUENCE = |- ∀ a b n : int, `==` a b (int_mod n) <=> COND (n = int_of_num 0) (real_of_int a = real_of_int b) (integer (real_div (real_sub (real_of_int a) (real_of_int b)) (real_of_int n)))
  #|
  #|state pair_def rational
  #|state pair_def (|- floor = `@` (λ n : prod(num, prod(num, prod(num, prod(num, num)))) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∃ r : real -> real, ∀ x : real, integer (n _v1 x) ∧ real_le (real_of_num 0) (r x) ∧ real_lt (r x) (real_of_num 1) ∧ x = real_add (n _v1 x) (r x)) (102, 108, 111, 111, 114))
  #|state pair_def (|- frac = `@` (λ r : prod(num, prod(num, prod(num, num))) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ x : real, integer (floor x) ∧ real_le (real_of_num 0) (r _v1 x) ∧ real_lt (r _v1 x) (real_of_num 1) ∧ x = real_add (floor x) (r _v1 x)) (102, 114, 97, 99))
  #|state spec ["floor", "frac"] (|- ∃ n r : real -> real, ∀ x : real, integer (n x) ∧ real_le (real_of_num 0) (r x) ∧ real_lt (r x) (real_of_num 1) ∧ x = real_add (n x) (r x)) => FLOOR_FRAC

///|
fn init {
  @theory.register_interface("Library/floor", theory_interface)
}
