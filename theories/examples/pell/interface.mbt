// Checked-in human-readable theory interface for Examples/pell.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/pell`.

///|
pub let theory_interface : String =
  #|theory "Examples/pell"
  #|
  #|const X : num -> num -> num
  #|const Y : num -> num -> num
  #|
  #|def X = `@` (λ X : num -> num -> num -> num, ∀ _v1 a n : num, X _v1 a n = COND (n = 0) 1 (COND (n = 1) a (2 * (a * X _v1 a (n - 1)) - X _v1 a (n - 2)))) 88
  #|def Y = `@` (λ Y : num -> num -> num -> num, ∀ _v1 a n : num, Y _v1 a n = COND (n = 0) 0 (COND (n = 1) 1 (2 * (a * Y _v1 a (n - 1)) - Y _v1 a (n - 2)))) 89
  #|
  #|thm PELL_INDUCTION = [P : num -> bool] |- P 0 ∧ P 1 ∧ (∀ n : num, P n ∧ P (n + 1) ==> P (n + 2)) ==> (∀ n : num, P n)
  #|thm ROOT_NONPOWER = |- ∀ p q d n : num, ¬(q = 0) ∧ EXP p n = d * EXP q n ==> (∃ a : num, d = EXP a n)
  #|thm INTEGER_SUB_LEMMA = |- ∀ x y : num, ∃ n : num, real_pow (real_sub (real_of_num x) (real_of_num y)) 2 = real_pow (real_of_num n) 2
  #|thm SQRT_LINEAR_EQ = |- ∀ a u v x y : num, 2 <= a ==> (real_add (real_of_num u) (real_mul (real_of_num v) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) = real_add (real_of_num x) (real_mul (real_of_num y) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) <=> u = x ∧ v = y)
  #|thm X_DEF = |- ∀ a n : num, X a n = COND (n = 0) 1 (COND (n = 1) a (2 * (a * X a (n - 1)) - X a (n - 2)))
  #|thm X_CLAUSES = |- (∀ a : num, X a 0 = 1) ∧ (∀ a : num, X a 1 = a) ∧ (∀ a n : num, X a (n + 2) = 2 * (a * X a (n + 1)) - X a n)
  #|thm Y_DEF = |- ∀ a n : num, Y a n = COND (n = 0) 0 (COND (n = 1) 1 (2 * (a * Y a (n - 1)) - Y a (n - 2)))
  #|thm Y_CLAUSES = |- (∀ a : num, Y a 0 = 0) ∧ (∀ a : num, Y a 1 = 1) ∧ (∀ a n : num, Y a (n + 2) = 2 * (a * Y a (n + 1)) - Y a n)
  #|thm X_INCREASES = |- ∀ a n : num, ¬(a = 0) ==> X a n <= X a (n + 1)
  #|thm Y_INCREASES = |- ∀ a n : num, ¬(a = 0) ==> Y a n <= Y a (n + 1)
  #|thm XY_POWER_POS = |- ∀ a n : num, ¬(a = 0) ==> real_add (real_of_num (X a n)) (real_mul (real_of_num (Y a n)) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) = real_pow (real_add (real_of_num a) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) n
  #|thm XY_POWER_NEG = |- ∀ a n : num, ¬(a = 0) ==> real_sub (real_of_num (X a n)) (real_mul (real_of_num (Y a n)) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) = real_pow (real_sub (real_of_num a) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) n
  #|thm XY_ARE_SOLUTIONS = |- ∀ a n : num, ¬(a = 0) ==> EXP (X a n) 2 = (EXP a 2 - 1) * EXP (Y a n) 2 + 1
  #|thm X_DEGENERATE = |- ∀ n : num, X 1 n = 1
  #|thm Y_DEGENERATE = |- ∀ n : num, Y 1 n = n
  #|thm REAL_ARCH_POW_MINIMAL = |- ∀ x y : real, real_lt (real_of_num 1) x ∧ real_lt (real_of_num 1) y ==> (∃ n : num, real_le (real_pow x n) y ∧ real_lt y (real_pow x (SUC n)))
  #|thm SOLUTIONS_INDUCTION = |- ∀ a x y : num, ¬(a = 0) ∧ ¬(a = 1) ∧ ¬(y = 0) ∧ EXP x 2 = (EXP a 2 - 1) * EXP y 2 + 1 ==> (∃ x' y' : num, x' < x ∧ y' < y ∧ EXP x' 2 = (EXP a 2 - 1) * EXP y' 2 + 1 ∧ real_add (real_of_num x) (real_mul (real_of_num y) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))) = real_mul (real_add (real_of_num x') (real_mul (real_of_num y') (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1))))) (real_add (real_of_num a) (sqrt (real_sub (real_pow (real_of_num a) 2) (real_of_num 1)))))
  #|thm SOLUTIONS_ARE_XY = |- ∀ a x y : num, ¬(a = 0) ∧ EXP x 2 = (EXP a 2 - 1) * EXP y 2 + 1 ==> (∃ n : num, x = X a n ∧ y = Y a n)
  #|thm ADDITION_FORMULA_POS = |- ∀ a m n : num, ¬(a = 0) ==> X a (m + n) = X a m * X a n + (EXP a 2 - 1) * (Y a m * Y a n) ∧ Y a (m + n) = X a m * Y a n + X a n * Y a m
  #|thm ADDITION_FORMULA_NEG = |- ∀ a m n : num, ¬(a = 0) ∧ m <= n ==> X a (n - m) = X a m * X a n - (EXP a 2 - 1) * (Y a m * Y a n) ∧ Y a (n - m) = X a m * Y a n - X a n * Y a m
  #|thm Y_INCREASES_SUC = |- ∀ a n : num, ¬(a = 0) ==> Y a n < Y a (SUC n)
  #|thm Y_INCREASES_LT = |- ∀ a m n : num, ¬(a = 0) ∧ m < n ==> Y a m < Y a n
  #|thm Y_INCREASES_LE = |- ∀ a m n : num, ¬(a = 0) ∧ m <= n ==> Y a m <= Y a n
  #|thm Y_INJ = |- ∀ a m n : num, ¬(a = 0) ==> (Y a m = Y a n <=> m = n)
  #|thm X_INCREASES_LE = |- ∀ a m n : num, ¬(a = 0) ∧ m <= n ==> X a m <= X a n
  #|thm X_INCREASES_LT = |- ∀ a m n : num, ¬(a = 0) ∧ ¬(a = 1) ∧ m < n ==> X a m < X a n
  #|thm X_INCREASES_SUC = |- ∀ a n : num, ¬(a = 0) ∧ ¬(a = 1) ==> X a n < X a (SUC n)
  #|thm X_INJ = |- ∀ a m n : num, ¬(a = 0) ∧ ¬(a = 1) ==> (X a m = X a n <=> m = n)
  #|thm XY_COPRIME = |- ∀ a n : num, ¬(a = 0) ==> num_coprime (X a n, Y a n)
  #|thm Y_DIVIDES_LEMMA = |- ∀ a k n : num, ¬(a = 0) ==> num_divides (Y a n) (Y a (n * k))
  #|thm Y_DIVIDES = |- ∀ a m n : num, ¬(a = 0) ==> (num_divides (Y a m) (Y a n) <=> num_divides m n)
  #|thm BINOMIAL_TRIVIALITY = |- ∀ x y d n : num, ∃ p q : num, real_pow (real_add (real_of_num x) (real_mul (real_of_num y) (sqrt (real_of_num d)))) (n + 2) = real_add (real_pow (real_of_num x) (n + 2)) (real_add (real_mul (real_of_num (n + 2)) (real_mul (real_pow (real_of_num x) (n + 1)) (real_mul (real_of_num y) (sqrt (real_of_num d))))) (real_add (real_mul (real_of_num (DIV ((n + 1) * (n + 2)) 2)) (real_mul (real_pow (real_of_num x) n) (real_mul (real_pow (real_of_num y) 2) (real_of_num d)))) (real_add (real_mul (real_of_num p) (real_pow (real_of_num y) 3)) (real_mul (real_of_num q) (real_mul (real_pow (real_of_num y) 3) (sqrt (real_of_num d)))))))
  #|thm Y_LOWERBOUND = |- ∀ a n : num, EXP (2 * a - 1) n <= Y a (n + 1)
  #|thm Y_UPPERBOUND = |- ∀ a n : num, Y a (n + 1) <= EXP (2 * a) n
  #|thm XY_Y3_CONGRUENCE = |- ∀ a n k : num, ¬(a = 0) ==> (∃ q : num, Y a (n * k) = k * (EXP (X a n) (k - 1) * Y a n) + q * EXP (Y a n) 3)
  #|thm Y2_DIVIDES = |- ∀ a m n : num, ¬(a = 0) ==> (num_divides (EXP (Y a m) 2) (Y a n) <=> num_divides (m * Y a m) n)
  #|thm Y_N_MOD2 = |- ∀ a n : num, ¬(a = 0) ==> (∃ q : num, Y a n = 2 * q + n)
  #|thm Y_N_MODA1 = |- ∀ a n : num, ¬(a = 0) ==> (∃ q : num, Y a n = q * (a - 1) + n)
  #|thm X_CONGRUENT = |- ∀ a b c n : num, ¬(a = 0) ==> (∃ q : num, X (a + b * c) n = X a n + q * c)
  #|thm Y_CONGRUENT = |- ∀ a b c n : num, ¬(a = 0) ==> (∃ q : num, Y (a + b * c) n = Y a n + q * c)
  #|thm X_CONGRUENT_2NJ_POS = |- ∀ a n j : num, ¬(a = 0) ==> (∃ q : num, X a (2 * n + j) + X a j = q * X a n)
  #|thm X_CONGRUENT_4NJ_POS = |- ∀ a n j : num, ¬(a = 0) ==> (∃ q : num, X a (4 * n + j) = q * X a n + X a j)
  #|thm X_CONGRUENT_4MNJ_POS = |- ∀ a m n j : num, ¬(a = 0) ==> (∃ q : num, X a (4 * (m * n) + j) = q * X a n + X a j)
  #|thm X_CONGRUENT_2NJ_NEG_LEMMA = |- ∀ a n j : num, ¬(a = 0) ∧ j <= n ==> (∃ q : num, X a (2 * n - j) + X a j = q * X a n)
  #|thm X_CONGRUENT_2NJ_NEG = |- ∀ a n j : num, ¬(a = 0) ∧ j <= 2 * n ==> (∃ q : num, X a (2 * n - j) + X a j = q * X a n)
  #|thm XY_GCD_LEMMA = |- ∀ a m n : num, ¬(a = 0) ∧ m < n ==> num_gcd (Y a m, Y a n) = Y a (num_gcd (m, n))
  #|thm XY_GCD = |- ∀ a m n : num, ¬(a = 0) ==> num_gcd (Y a m, Y a n) = Y a (num_gcd (m, n))
  #|thm STEP_DOWN_LEMMA = |- ∀ a i j n q : num, ¬(a = 0) ∧ ¬(a = 1) ∧ i <= j ∧ j <= 2 * n ∧ X a j = q * X a n + X a i ==> i = j ∨ a = 2 ∧ n = 1 ∧ i = 0 ∧ j = 2
  #|thm STEP_DOWN_LEMMA_4_ASYM = |- ∀ a i j n q : num, ¬(a = 0) ∧ ¬(a = 1) ∧ 0 < i ∧ i <= n ∧ j < 4 * n ∧ X a i + q * X a n = X a j ==> j = i ∨ j = 4 * n - i
  #|thm STEP_DOWN_LEMMA_4 = |- ∀ a i j n q1 q2 : num, ¬(a = 0) ∧ ¬(a = 1) ∧ 0 < i ∧ i <= n ∧ j < 4 * n ∧ X a i + q1 * X a n = X a j + q2 * X a n ==> j = i ∨ j = 4 * n - i
  #|thm STEP_DOWN_LEMMA_STRONG_ASYM = |- ∀ a i j n c : num, ¬(a = 0) ∧ ¬(a = 1) ∧ 0 < i ∧ i <= n ∧ X a i + c * X a n = X a j ==> (∃ q : num, j = i + 4 * (n * q)) ∨ (∃ q : num, j + i = 4 * (n * q))
  #|thm STEP_DOWN_LEMMA_STRONG = |- ∀ a i j n c1 c2 : num, ¬(a = 0) ∧ ¬(a = 1) ∧ 0 < i ∧ i <= n ∧ X a i + c1 * X a n = X a j + c2 * X a n ==> (∃ q : num, j = i + 4 * (n * q)) ∨ (∃ q : num, j + i = 4 * (n * q))
  #|thm Y_DIOPH = [a : num, k : num, y : num] |- ¬(a = 0) ∧ ¬(a = 1) ∧ ¬(y = 0) ==> (y = Y a k <=> (∃ x u v r b p q s t c d : num, 0 < r ∧ EXP x 2 = (EXP a 2 - 1) * EXP y 2 + 1 ∧ EXP u 2 = (EXP a 2 - 1) * EXP v 2 + 1 ∧ EXP s 2 = (EXP b 2 - 1) * EXP t 2 + 1 ∧ v = r * EXP y 2 ∧ b = 1 + 4 * (p * y) ∧ b = a + q * u ∧ s = x + c * u ∧ t = k + 4 * (d * y) ∧ k <= y))
  #|thm BINOMIALISH_LEMMA = |- ∀ m n : num, EXP m n * (m - n) <= m * EXP (m - 1) n
  #|thm XY_EXP_LEMMA = |- ∀ a k n : num, ¬(a = 0) ∧ 2 * (n * EXP a n) < k ==> real_lt (real_abs (real_sub (real_div (real_of_num (Y (a * k) (n + 1))) (real_of_num (Y k (n + 1)))) (real_pow (real_of_num a) n))) (real_div (real_of_num 1) (real_of_num 2))
  #|thm ABS_LT_REPRESENTATION = |- ∀ x y z : num, ¬(y = 0) ==> (real_lt (real_abs (real_sub (real_div (real_of_num x) (real_of_num y)) (real_of_num z))) (real_div (real_of_num 1) (real_of_num 2)) <=> 4 * EXP x 2 + 4 * EXP (y * z) 2 < 8 * (x * (y * z)) + EXP y 2)
  #|thm Y_EQ_0 = |- ∀ a n : num, ¬(a = 0) ==> (Y a n = 0 <=> n = 0)
  #|thm XY_EXP = [a : num, n : num, p : num] |- ¬(a = 0) ==> (EXP a n = p <=> (∃ k x y z : num, Y (a * k) (n + 1) = x ∧ Y k (n + 1) = y ∧ Y a (n + 1) = z ∧ 2 * (n * z) < k ∧ 4 * EXP x 2 + 4 * EXP (y * p) 2 < 8 * (x * (y * p)) + EXP y 2))
  #|thm REAL_SUM_OF_SQUARES = [x : real, y : real] |- real_add (real_pow x 2) (real_pow y 2) = real_of_num 0 <=> x = real_of_num 0 ∧ y = real_of_num 0
  #|thm DIOPH_CONJ = [x1 : num, x2 : num, y1 : num, y2 : num] |- x1 = x2 ∧ y1 = y2 <=> x1 * x1 + (x2 * x2 + (y1 * y1 + y2 * y2)) = 2 * (x1 * x2) + 2 * (y1 * y2)
  #|thm DIOPH_DISJ = [x1 : real, y2 : real, x2 : real, y1 : real] |- x1 = x2 ∨ y1 = y2 <=> real_add (real_mul x1 y1) (real_mul x2 y2) = real_add (real_mul x1 y2) (real_mul x2 y1)
  #|thm DIOPH_LE = [x : num, y : num] |- x <= y <=> (∃ d : num, x + d = y)
  #|thm DIOPH_LT = [x : num, y : num] |- x < y <=> (∃ d : num, x + (d + 1) = y)
  #|thm DIOPH_NE = [y : num, x : num] |- ¬(x = y) <=> x < y ∨ y < x
  #|thm Y_0 = |- ∀ k : num, Y 0 k = COND (k = 1) 1 0
  #|thm Y_0_TRIV = |- ∀ k : num, Y 0 k = 0 <=> ¬(k = 1)
  #|thm DIOPH_Y = [a : num, k : num, y : num] |- Y a k = y <=> a = 0 ∧ k = 1 ∧ y = 1 ∨ a = 0 ∧ ¬(k = 1) ∧ y = 0 ∨ k = 0 ∧ y = 0 ∨ a = 1 ∧ y = k ∨ ¬(a = 0) ∧ ¬(k = 0) ∧ ¬(a = 1) ∧ ¬(y = 0) ∧ (∃ x u v r b p q s t c d : num, 0 < r ∧ EXP x 2 = (EXP a 2 - 1) * EXP y 2 + 1 ∧ EXP u 2 = (EXP a 2 - 1) * EXP v 2 + 1 ∧ EXP s 2 = (EXP b 2 - 1) * EXP t 2 + 1 ∧ v = r * EXP y 2 ∧ b = 1 + 4 * (p * y) ∧ b = a + q * u ∧ s = x + c * u ∧ t = k + 4 * (d * y) ∧ k <= y)
  #|thm DIOPH_EXP_LEMMA = [m : num, n : num, p : num] |- EXP m n = p <=> m = 0 ∧ n = 0 ∧ p = 1 ∨ m = 0 ∧ ¬(n = 0) ∧ p = 0 ∨ ¬(m = 0) ∧ (∃ k x y z : num, Y (m * k) (n + 1) = x ∧ Y k (n + 1) = y ∧ Y m (n + 1) = z ∧ 2 * (n * z) < k ∧ 4 * EXP x 2 + 4 * EXP (y * p) 2 < 8 * (x * (y * p)) + EXP y 2)
  #|thm DIOPH_EXP = [m : num, n : num, p : num] |- EXP m n = p <=> (∃ d k x y z d' d'' d''' d'''' x' u v r b p' q s t c d''''' d'''''' d''''''' d'''''''' d''''''''' d'''''''''' d''''''''''' x'' u' v' r' b' p'' q' s' t' c' d'''''''''''' d''''''''''''' d'''''''''''''' d''''''''''''''' d'''''''''''''''' d''''''''''''''''' d'''''''''''''''''' x''' u'' v'' r'' b'' p''' q'' s'' t'' c'' d''''''''''''''''''' d'''''''''''''''''''' d''''''''''''''''''''' d'''''''''''''''''''''' d''''''''''''''''''''''' : num, m = 0 ∧ n = 0 ∧ p = 1 ∨ m = 0 ∧ d + 1 = n ∧ p = 0 ∨ d + 1 = m ∧ (m * k = 0 ∧ n = 0 ∧ x = 1 ∨ m * k = 0 ∧ 1 + d' = n ∧ x = 0 ∨ m * k = 1 ∧ x = n + 1 ∨ d' + 1 = m * k ∧ d'' = n ∧ (m * k = 0 ∧ d''' = 0 ∨ 1 + (d''' + 1) = m * k) ∧ d'''' + 1 = x ∧ d'''''' + 1 = r ∧ x' * x' = (m * k * (m * k) - 1) * (x * x) + 1 ∧ u * u = (m * k * (m * k) - 1) * (v * v) + 1 ∧ s * s = (b * b - 1) * (t * t) + 1 ∧ v = r * (x * x) ∧ b = 1 + 4 * (p' * x) ∧ b = m * k + q * u ∧ s = x' + c * u ∧ t = n + (1 + 4 * (d''''' * x)) ∧ n + (1 + d''''''') = x) ∧ (k = 0 ∧ n = 0 ∧ y = 1 ∨ k = 0 ∧ 1 + d'''''''' = n ∧ y = 0 ∨ k = 1 ∧ y = n + 1 ∨ d'''''''' + 1 = k ∧ d''''''''' = n ∧ (k = 0 ∧ d'''''''''' = 0 ∨ 1 + (d'''''''''' + 1) = k) ∧ d''''''''''' + 1 = y ∧ d''''''''''''' + 1 = r' ∧ x'' * x'' = (k * k - 1) * (y * y) + 1 ∧ u' * u' = (k * k - 1) * (v' * v') + 1 ∧ s' * s' = (b' * b' - 1) * (t' * t') + 1 ∧ v' = r' * (y * y) ∧ b' = 1 + 4 * (p'' * y) ∧ b' = k + q' * u' ∧ s' = x'' + c' * u' ∧ t' = n + (1 + 4 * (d'''''''''''' * y)) ∧ n + (1 + d'''''''''''''') = y) ∧ (m = 0 ∧ n = 0 ∧ z = 1 ∨ m = 0 ∧ 1 + d''''''''''''''' = n ∧ z = 0 ∨ m = 1 ∧ z = n + 1 ∨ d''''''''''''''' + 1 = m ∧ d'''''''''''''''' = n ∧ (m = 0 ∧ d''''''''''''''''' = 0 ∨ 1 + (d''''''''''''''''' + 1) = m) ∧ d'''''''''''''''''' + 1 = z ∧ d'''''''''''''''''''' + 1 = r'' ∧ x''' * x''' = (m * m - 1) * (z * z) + 1 ∧ u'' * u'' = (m * m - 1) * (v'' * v'') + 1 ∧ s'' * s'' = (b'' * b'' - 1) * (t'' * t'') + 1 ∧ v'' = r'' * (z * z) ∧ b'' = 1 + 4 * (p''' * z) ∧ b'' = m + q'' * u'' ∧ s'' = x''' + c'' * u'' ∧ t'' = n + (1 + 4 * (d''''''''''''''''''' * z)) ∧ n + (1 + d''''''''''''''''''''') = z) ∧ 2 * (n * z) + (d'''''''''''''''''''''' + 1) = k ∧ 4 * (x * x) + (4 * (y * p * (y * p)) + (d''''''''''''''''''''''' + 1)) = 8 * (x * (y * p)) + y * y)
  #|
  #|state pair_def (|- X = `@` (λ X : num -> num -> num -> num, ∀ _v1 a n : num, X _v1 a n = COND (n = 0) 1 (COND (n = 1) a (2 * (a * X _v1 a (n - 1)) - X _v1 a (n - 2)))) 88)
  #|state pair_def (|- Y = `@` (λ Y : num -> num -> num -> num, ∀ _v1 a n : num, Y _v1 a n = COND (n = 0) 0 (COND (n = 1) 1 (2 * (a * Y _v1 a (n - 1)) - Y _v1 a (n - 2)))) 89)
  #|state spec ["X"] (|- ∃ X : num -> num -> num, ∀ a n : num, X a n = COND (n = 0) 1 (COND (n = 1) a (2 * (a * X a (n - 1)) - X a (n - 2)))) => X_DEF
  #|state spec ["Y"] (|- ∃ Y : num -> num -> num, ∀ a n : num, Y a n = COND (n = 0) 0 (COND (n = 1) 1 (2 * (a * Y a (n - 1)) - Y a (n - 2)))) => Y_DEF

///|
fn init {
  @theory.register_interface("Examples/pell", theory_interface)
}
