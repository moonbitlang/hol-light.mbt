// Checked-in human-readable theory interface for Library/transc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/transc`.

///|
pub let theory_interface : String =
  #|theory "Library/transc"
  #|
  #|const diffs : (num -> real) -> num -> real
  #|const exp : real -> real
  #|const sin : real -> real
  #|const cos : real -> real
  #|const ln : real -> real
  #|const root : num -> real -> real
  #|const pi : real
  #|const tan : real -> real
  #|const asn : real -> real
  #|const acs : real -> real
  #|const atn : real -> real
  #|const division : prod(real, real) -> (num -> real) -> bool
  #|const dsize : (num -> real) -> num
  #|const tdiv : prod(real, real) -> prod(num -> real, num -> real) -> bool
  #|const gauge : (real -> bool) -> (real -> real) -> bool
  #|const fine : (real -> real) -> prod(num -> real, num -> real) -> bool
  #|const rsum : prod(num -> real, num -> real) -> (real -> real) -> real
  #|const defint : prod(real, real) -> (real -> real) -> real -> bool
  #|const integrable : prod(real, real) -> (real -> real) -> bool
  #|const integral : prod(real, real) -> (real -> real) -> real
  #|
  #|def diffs = (λ _v1 : num -> real, λ n : num, real_mul (real_of_num (SUC n)) (_v1 (SUC n)))
  #|def exp = (λ _v1 : real, suminf (λ n : num, real_mul ((λ n : num, real_inv (real_of_num (FACT n))) n) (real_pow _v1 n)))
  #|def sin = (λ _v1 : real, suminf (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) n) (real_pow _v1 n)))
  #|def cos = (λ _v1 : real, suminf (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_div (real_pow (real_neg (real_of_num 1)) (DIV n 2)) (real_of_num (FACT n))) (real_of_num 0)) n) (real_pow _v1 n)))
  #|def ln = (λ _v1 : real, `@` (λ u : real, exp u = _v1))
  #|def root = (λ _v1 : num, λ _v2 : real, `@` (λ u : real, (real_lt (real_of_num 0) _v2 ==> real_lt (real_of_num 0) u) ∧ real_pow u _v1 = _v2))
  #|def pi = real_mul (real_of_num 2) (`@` (λ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 2) ∧ cos x = real_of_num 0))
  #|def tan = (λ _v1 : real, real_div (sin _v1) (cos _v1))
  #|def asn = (λ _v1 : real, `@` (λ x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ sin x = _v1))
  #|def acs = (λ _v1 : real, `@` (λ x : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ cos x = _v1))
  #|def atn = (λ _v1 : real, `@` (λ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = _v1))
  #|def division = (λ _v1 : prod(real, real), λ _v2 : num -> real, _v2 0 = FST _v1 ∧ (∃ N : num, (∀ n : num, n < N ==> real_lt (_v2 n) (_v2 (SUC n))) ∧ (∀ n : num, n >= N ==> _v2 n = SND _v1)))
  #|def dsize = (λ _v1 : num -> real, `@` (λ N : num, (∀ n : num, n < N ==> real_lt (_v1 n) (_v1 (SUC n))) ∧ (∀ n : num, n >= N ==> _v1 n = _v1 N)))
  #|def tdiv = (λ _v1 : prod(real, real), λ _v2 : prod(num -> real, num -> real), division (FST _v1, SND _v1) (FST _v2) ∧ (∀ n : num, real_le (FST _v2 n) (SND _v2 n) ∧ real_le (SND _v2 n) (FST _v2 (SUC n))))
  #|def gauge = (λ _v1 : real -> bool, λ _v2 : real -> real, ∀ x : real, _v1 x ==> real_lt (real_of_num 0) (_v2 x))
  #|def fine = (λ _v1 : real -> real, λ _v2 : prod(num -> real, num -> real), ∀ n : num, n < dsize (FST _v2) ==> real_lt (real_sub (FST _v2 (SUC n)) (FST _v2 n)) (_v1 (SND _v2 n)))
  #|def rsum = (λ _v1 : prod(num -> real, num -> real), λ _v2 : real -> real, psum (0, dsize (FST _v1)) (λ n : num, real_mul (_v2 (SND _v1 n)) (real_sub (FST _v1 (SUC n)) (FST _v1 n))))
  #|def defint = (λ _v1 : prod(real, real), λ _v2 : real -> real, λ _v3 : real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ g : real -> real, gauge (λ x : real, real_le (FST _v1) x ∧ real_le x (SND _v1)) g ∧ (∀ D p : num -> real, tdiv (FST _v1, SND _v1) (D, p) ∧ fine g (D, p) ==> real_lt (real_abs (real_sub (rsum (D, p) _v2) _v3)) e)))
  #|def integrable = (λ _v1 : prod(real, real), λ _v2 : real -> real, ∃ i : real, defint (FST _v1, SND _v1) _v2 i)
  #|def integral = (λ _v1 : prod(real, real), λ _v2 : real -> real, `@` (λ i : real, defint (FST _v1, SND _v1) _v2 i))
  #|
  #|thm POWDIFF_LEMMA = |- ∀ n : num, ∀ x y : real, psum (0, SUC n) (λ p : num, real_mul (real_pow x p) (real_pow y (SUC n - p))) = real_mul y (psum (0, SUC n) (λ p : num, real_mul (real_pow x p) (real_pow y (n - p))))
  #|thm POWDIFF = |- ∀ n : num, ∀ x y : real, real_sub (real_pow x (SUC n)) (real_pow y (SUC n)) = real_mul (real_sub x y) (psum (0, SUC n) (λ p : num, real_mul (real_pow x p) (real_pow y (n - p))))
  #|thm POWREV = |- ∀ n : num, ∀ x y : real, psum (0, SUC n) (λ p : num, real_mul (real_pow x p) (real_pow y (n - p))) = psum (0, SUC n) (λ p : num, real_mul (real_pow x (n - p)) (real_pow y p))
  #|thm POWSER_INSIDEA = |- ∀ f : num -> real, ∀ x z : real, summable (λ n : num, real_mul (f n) (real_pow x n)) ∧ real_lt (real_abs z) (real_abs x) ==> summable (λ n : num, real_mul (real_abs (f n)) (real_pow z n))
  #|thm POWSER_INSIDE = |- ∀ f : num -> real, ∀ x z : real, summable (λ n : num, real_mul (f n) (real_pow x n)) ∧ real_lt (real_abs z) (real_abs x) ==> summable (λ n : num, real_mul (f n) (real_pow z n))
  #|thm diffs = |- ∀ c : num -> real, diffs c = (λ n : num, real_mul (real_of_num (SUC n)) (c (SUC n)))
  #|thm DIFFS_NEG = |- ∀ c : num -> real, diffs (λ n : num, real_neg (c n)) = (λ n : num, real_neg (diffs c n))
  #|thm DIFFS_LEMMA = |- ∀ n : num, ∀ c : num -> real, ∀ x : real, psum (0, n) (λ n : num, real_mul (diffs c n) (real_pow x n)) = real_add (psum (0, n) (λ n : num, real_mul (real_of_num n) (real_mul (c n) (real_pow x (n - 1))))) (real_mul (real_of_num n) (real_mul (c n) (real_pow x (n - 1))))
  #|thm DIFFS_LEMMA2 = |- ∀ n : num, ∀ c : num -> real, ∀ x : real, psum (0, n) (λ n : num, real_mul (real_of_num n) (real_mul (c n) (real_pow x (n - 1)))) = real_sub (psum (0, n) (λ n : num, real_mul (diffs c n) (real_pow x n))) (real_mul (real_of_num n) (real_mul (c n) (real_pow x (n - 1))))
  #|thm DIFFS_EQUIV = |- ∀ c : num -> real, ∀ x : real, summable (λ n : num, real_mul (diffs c n) (real_pow x n)) ==> sums (λ n : num, real_mul (real_of_num n) (real_mul (c n) (real_pow x (n - 1)))) (suminf (λ n : num, real_mul (diffs c n) (real_pow x n)))
  #|thm TERMDIFF_LEMMA1 = |- ∀ m : num, ∀ z h : real, psum (0, m) (λ p : num, real_sub (real_mul (real_pow (real_add z h) (m - p)) (real_pow z p)) (real_pow z m)) = psum (0, m) (λ p : num, real_mul (real_pow z p) (real_sub (real_pow (real_add z h) (m - p)) (real_pow z (m - p))))
  #|thm TERMDIFF_LEMMA2 = [n : num] |- ∀ z h : real, ¬(h = real_of_num 0) ==> real_sub (real_div (real_sub (real_pow (real_add z h) n) (real_pow z n)) h) (real_mul (real_of_num n) (real_pow z (n - 1))) = real_mul h (psum (0, n - 1) (λ p : num, real_mul (real_pow z p) (psum (0, n - 1 - p) (λ q : num, real_mul (real_pow (real_add z h) q) (real_pow z (n - 2 - p - q))))))
  #|thm TERMDIFF_LEMMA3 = |- ∀ z h : real, ∀ n : num, ∀ K : real, ¬(h = real_of_num 0) ∧ real_le (real_abs z) K ∧ real_le (real_abs (real_add z h)) K ==> real_le (real_abs (real_sub (real_div (real_sub (real_pow (real_add z h) n) (real_pow z n)) h) (real_mul (real_of_num n) (real_pow z (n - 1))))) (real_mul (real_of_num n) (real_mul (real_of_num (n - 1)) (real_mul (real_pow K (n - 2)) (real_abs h))))
  #|thm TERMDIFF_LEMMA4 = |- ∀ f : real -> real, ∀ K k : real, real_lt (real_of_num 0) k ∧ (∀ h : real, real_lt (real_of_num 0) (real_abs h) ∧ real_lt (real_abs h) k ==> real_le (real_abs (f h)) (real_mul K (real_abs h))) ==> tends_real_real f (real_of_num 0) (real_of_num 0)
  #|thm TERMDIFF_LEMMA5 = |- ∀ f : num -> real, ∀ g : real -> num -> real, ∀ k : real, real_lt (real_of_num 0) k ∧ summable f ∧ (∀ h : real, real_lt (real_of_num 0) (real_abs h) ∧ real_lt (real_abs h) k ==> (∀ n : num, real_le (real_abs (g h n)) (real_mul (f n) (real_abs h)))) ==> tends_real_real (λ h : real, suminf (g h)) (real_of_num 0) (real_of_num 0)
  #|thm TERMDIFF = [x : real] |- ∀ c : num -> real, ∀ K : real, summable (λ n : num, real_mul (c n) (real_pow K n)) ∧ summable (λ n : num, real_mul (diffs c n) (real_pow K n)) ∧ summable (λ n : num, real_mul (diffs (diffs c) n) (real_pow K n)) ∧ real_lt (real_abs x) (real_abs K) ==> diffl (λ x : real, suminf (λ n : num, real_mul (c n) (real_pow x n))) (suminf (λ n : num, real_mul (diffs c n) (real_pow x n))) x
  #|thm SEQ_NPOW = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> tends_num_real (λ n : num, real_mul (real_of_num n) (real_pow x n)) (real_of_num 0)
  #|thm TERMDIFF_CONVERGES = [c : num -> real] |- ∀ K : real, (∀ x : real, real_lt (real_abs x) K ==> summable (λ n : num, real_mul (c n) (real_pow x n))) ==> (∀ x : real, real_lt (real_abs x) K ==> summable (λ n : num, real_mul (diffs c n) (real_pow x n)))
  #|thm TERMDIFF_STRONG = |- ∀ c : num -> real, ∀ K x : real, summable (λ n : num, real_mul (c n) (real_pow K n)) ∧ real_lt (real_abs x) (real_abs K) ==> diffl (λ x : real, suminf (λ n : num, real_mul (c n) (real_pow x n))) (suminf (λ n : num, real_mul (diffs c n) (real_pow x n))) x
  #|thm POWSER_0 = |- ∀ a : num -> real, sums (λ n : num, real_mul (a n) (real_pow (real_of_num 0) n)) (a 0)
  #|thm POWSER_LIMIT_0 = |- ∀ f : real -> real, ∀ a : num -> real, ∀ s : real, real_lt (real_of_num 0) s ∧ (∀ x : real, real_lt (real_abs x) s ==> sums (λ n : num, real_mul (a n) (real_pow x n)) (f x)) ==> tends_real_real f (a 0) (real_of_num 0)
  #|thm POWSER_LIMIT_0_STRONG = |- ∀ f : real -> real, ∀ a : num -> real, ∀ s : real, real_lt (real_of_num 0) s ∧ (∀ x : real, real_lt (real_of_num 0) (real_abs x) ∧ real_lt (real_abs x) s ==> sums (λ n : num, real_mul (a n) (real_pow x n)) (f x)) ==> tends_real_real f (a 0) (real_of_num 0)
  #|thm POWSER_EQUAL_0 = |- ∀ f : real -> real, ∀ a b : num -> real, ∀ P : real -> bool, (∀ e : real, real_lt (real_of_num 0) e ==> (∃ x : real, P x ∧ real_lt (real_of_num 0) (real_abs x) ∧ real_lt (real_abs x) e)) ∧ (∀ x : real, real_lt (real_of_num 0) (real_abs x) ∧ P x ==> sums (λ n : num, real_mul (a n) (real_pow x n)) (f x) ∧ sums (λ n : num, real_mul (b n) (real_pow x n)) (f x)) ==> a 0 = b 0
  #|thm POWSER_EQUAL = |- ∀ f : real -> real, ∀ a b : num -> real, ∀ P : real -> bool, (∀ e : real, real_lt (real_of_num 0) e ==> (∃ x : real, P x ∧ real_lt (real_of_num 0) (real_abs x) ∧ real_lt (real_abs x) e)) ∧ (∀ x : real, P x ==> sums (λ n : num, real_mul (a n) (real_pow x n)) (f x) ∧ sums (λ n : num, real_mul (b n) (real_pow x n)) (f x)) ==> a = b
  #|thm MULT_DIV_2 = |- ∀ n : num, DIV (2 * n) 2 = n
  #|thm EVEN_DIV2 = |- ∀ n : num, ¬EVEN n ==> DIV (SUC n) 2 = SUC (DIV (n - 1) 2)
  #|thm POW_ZERO = |- ∀ n : num, ∀ x : real, real_pow x n = real_of_num 0 ==> x = real_of_num 0
  #|thm POW_ZERO_EQ = |- ∀ n : num, ∀ x : real, real_pow x (SUC n) = real_of_num 0 <=> x = real_of_num 0
  #|thm POW_LT = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_lt x y ==> real_lt (real_pow x (SUC n)) (real_pow y (SUC n))
  #|thm POW_EQ = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_pow x (SUC n) = real_pow y (SUC n) ==> x = y
  #|thm exp = |- ∀ x : real, exp x = suminf (λ n : num, real_mul ((λ n : num, real_inv (real_of_num (FACT n))) n) (real_pow x n))
  #|thm sin = |- ∀ x : real, sin x = suminf (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) n) (real_pow x n))
  #|thm cos = |- ∀ x : real, cos x = suminf (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_div (real_pow (real_neg (real_of_num 1)) (DIV n 2)) (real_of_num (FACT n))) (real_of_num 0)) n) (real_pow x n))
  #|thm REAL_EXP_CONVERGES = |- ∀ x : real, sums (λ n : num, real_mul ((λ n : num, real_inv (real_of_num (FACT n))) n) (real_pow x n)) (exp x)
  #|thm SIN_CONVERGES = |- ∀ x : real, sums (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) n) (real_pow x n)) (sin x)
  #|thm COS_CONVERGES = |- ∀ x : real, sums (λ n : num, real_mul ((λ n : num, COND (EVEN n) (real_div (real_pow (real_neg (real_of_num 1)) (DIV n 2)) (real_of_num (FACT n))) (real_of_num 0)) n) (real_pow x n)) (cos x)
  #|thm REAL_EXP_FDIFF = |- diffs (λ n : num, real_inv (real_of_num (FACT n))) = (λ n : num, real_inv (real_of_num (FACT n)))
  #|thm SIN_FDIFF = |- diffs (λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) = (λ n : num, COND (EVEN n) (real_div (real_pow (real_neg (real_of_num 1)) (DIV n 2)) (real_of_num (FACT n))) (real_of_num 0))
  #|thm COS_FDIFF = |- diffs (λ n : num, COND (EVEN n) (real_div (real_pow (real_neg (real_of_num 1)) (DIV n 2)) (real_of_num (FACT n))) (real_of_num 0)) = (λ n : num, real_neg ((λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) n))
  #|thm SIN_NEGLEMMA = |- ∀ x : real, real_neg (sin x) = suminf (λ n : num, real_neg (real_mul ((λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num (FACT n)))) n) (real_pow x n)))
  #|thm DIFF_EXP = |- ∀ x : real, diffl exp (exp x) x
  #|thm DIFF_SIN = |- ∀ x : real, diffl sin (cos x) x
  #|thm DIFF_COS = |- ∀ x : real, diffl cos (real_neg (sin x)) x
  #|thm DIFF_COMPOSITE = [f : real -> real, l : real, n : num, g : real -> real, m : real, x : real] |- (diffl f l x ∧ ¬(f x = real_of_num 0) ==> diffl (λ x : real, real_inv (f x)) (real_neg (real_div l (real_pow (f x) 2))) x) ∧ (diffl f l x ∧ diffl g m x ∧ ¬(g x = real_of_num 0) ==> diffl (λ x : real, real_div (f x) (g x)) (real_div (real_sub (real_mul l (g x)) (real_mul m (f x))) (real_pow (g x) 2)) x) ∧ (diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_add (f x) (g x)) (real_add l m) x) ∧ (diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_mul (f x) (g x)) (real_add (real_mul l (g x)) (real_mul m (f x))) x) ∧ (diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_sub (f x) (g x)) (real_sub l m) x) ∧ (diffl f l x ==> diffl (λ x : real, real_neg (f x)) (real_neg l) x) ∧ (diffl g m x ==> diffl (λ x : real, real_pow (g x) n) (real_mul (real_mul (real_of_num n) (real_pow (g x) (n - 1))) m) x) ∧ (diffl g m x ==> diffl (λ x : real, exp (g x)) (real_mul (exp (g x)) m) x) ∧ (diffl g m x ==> diffl (λ x : real, sin (g x)) (real_mul (cos (g x)) m) x) ∧ (diffl g m x ==> diffl (λ x : real, cos (g x)) (real_mul (real_neg (sin (g x))) m) x)
  #|thm REAL_EXP_0 = |- exp (real_of_num 0) = real_of_num 1
  #|thm REAL_EXP_LE_X = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_add (real_of_num 1) x) (exp x)
  #|thm REAL_EXP_LT_1 = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 1) (exp x)
  #|thm REAL_EXP_ADD_MUL = |- ∀ x y : real, real_mul (exp (real_add x y)) (exp (real_neg x)) = exp y
  #|thm REAL_EXP_NEG_MUL = |- ∀ x : real, real_mul (exp x) (exp (real_neg x)) = real_of_num 1
  #|thm REAL_EXP_NEG_MUL2 = |- ∀ x : real, real_mul (exp (real_neg x)) (exp x) = real_of_num 1
  #|thm REAL_EXP_NEG = |- ∀ x : real, exp (real_neg x) = real_inv (exp x)
  #|thm REAL_EXP_ADD = |- ∀ x y : real, exp (real_add x y) = real_mul (exp x) (exp y)
  #|thm REAL_EXP_POS_LE = |- ∀ x : real, real_le (real_of_num 0) (exp x)
  #|thm REAL_EXP_NZ = |- ∀ x : real, ¬(exp x = real_of_num 0)
  #|thm REAL_EXP_POS_LT = |- ∀ x : real, real_lt (real_of_num 0) (exp x)
  #|thm REAL_EXP_N = |- ∀ n : num, ∀ x : real, exp (real_mul (real_of_num n) x) = real_pow (exp x) n
  #|thm REAL_EXP_SUB = |- ∀ x y : real, exp (real_sub x y) = real_div (exp x) (exp y)
  #|thm REAL_EXP_MONO_IMP = |- ∀ x y : real, real_lt x y ==> real_lt (exp x) (exp y)
  #|thm REAL_EXP_MONO_LT = |- ∀ x y : real, real_lt (exp x) (exp y) <=> real_lt x y
  #|thm REAL_EXP_MONO_LE = |- ∀ x y : real, real_le (exp x) (exp y) <=> real_le x y
  #|thm REAL_EXP_INJ = |- ∀ x y : real, exp x = exp y <=> x = y
  #|thm REAL_EXP_TOTAL_LEMMA = |- ∀ y : real, real_le (real_of_num 1) y ==> (∃ x : real, real_le (real_of_num 0) x ∧ real_le x (real_sub y (real_of_num 1)) ∧ exp x = y)
  #|thm REAL_EXP_TOTAL = |- ∀ y : real, real_lt (real_of_num 0) y ==> (∃ x : real, exp x = y)
  #|thm REAL_EXP_BOUND_LEMMA = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_inv (real_of_num 2)) ==> real_le (exp x) (real_add (real_of_num 1) (real_mul (real_of_num 2) x))
  #|thm ln = |- ∀ x : real, ln x = `@` (λ u : real, exp u = x)
  #|thm LN_EXP = |- ∀ x : real, ln (exp x) = x
  #|thm REAL_EXP_LN = |- ∀ x : real, exp (ln x) = x <=> real_lt (real_of_num 0) x
  #|thm EXP_LN = |- ∀ x : real, real_lt (real_of_num 0) x ==> exp (ln x) = x
  #|thm LN_MUL = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> ln (real_mul x y) = real_add (ln x) (ln y)
  #|thm LN_INJ = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (ln x = ln y <=> x = y)
  #|thm LN_1 = |- ln (real_of_num 1) = real_of_num 0
  #|thm LN_INV = |- ∀ x : real, real_lt (real_of_num 0) x ==> ln (real_inv x) = real_neg (ln x)
  #|thm LN_DIV = [y : real] |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> ln (real_div x y) = real_sub (ln x) (ln y)
  #|thm LN_MONO_LT = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (real_lt (ln x) (ln y) <=> real_lt x y)
  #|thm LN_MONO_LE = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (real_le (ln x) (ln y) <=> real_le x y)
  #|thm LN_POW = |- ∀ n : num, ∀ x : real, real_lt (real_of_num 0) x ==> ln (real_pow x n) = real_mul (real_of_num n) (ln x)
  #|thm LN_LE = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (ln (real_add (real_of_num 1) x)) x
  #|thm LN_LT_X = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (ln x) x
  #|thm LN_POS = |- ∀ x : real, real_le (real_of_num 1) x ==> real_le (real_of_num 0) (ln x)
  #|thm LN_POS_LT = |- ∀ x : real, real_lt (real_of_num 1) x ==> real_lt (real_of_num 0) (ln x)
  #|thm DIFF_LN = |- ∀ x : real, real_lt (real_of_num 0) x ==> diffl ln (real_inv x) x
  #|thm root = |- ∀ n : num, ∀ x : real, root n x = `@` (λ u : real, (real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) u) ∧ real_pow u n = x)
  #|thm ROOT_LT_LEMMA = |- ∀ n : num, ∀ x : real, real_lt (real_of_num 0) x ==> real_pow (exp (real_div (ln x) (real_of_num (SUC n)))) (SUC n) = x
  #|thm ROOT_LN = |- ∀ x : real, real_lt (real_of_num 0) x ==> (∀ n : num, root (SUC n) x = exp (real_div (ln x) (real_of_num (SUC n))))
  #|thm ROOT_0 = |- ∀ n : num, root (SUC n) (real_of_num 0) = real_of_num 0
  #|thm ROOT_1 = |- ∀ n : num, root (SUC n) (real_of_num 1) = real_of_num 1
  #|thm ROOT_POW_POS = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) x ==> real_pow (root (SUC n) x) (SUC n) = x
  #|thm POW_ROOT_POS = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) x ==> root (SUC n) (real_pow x (SUC n)) = x
  #|thm ROOT_POS_POSITIVE = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (root (SUC n) x)
  #|thm ROOT_POS_UNIQ = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_pow y (SUC n) = x ==> root (SUC n) x = y
  #|thm ROOT_MUL = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> root (SUC n) (real_mul x y) = real_mul (root (SUC n) x) (root (SUC n) y)
  #|thm ROOT_INV = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) x ==> root (SUC n) (real_inv x) = real_inv (root (SUC n) x)
  #|thm ROOT_DIV = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> root (SUC n) (real_div x y) = real_div (root (SUC n) x) (root (SUC n) y)
  #|thm ROOT_MONO_LT = [n : num] |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_lt x y ==> real_lt (root (SUC n) x) (root (SUC n) y)
  #|thm ROOT_MONO_LE = [n : num] |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x y ==> real_le (root (SUC n) x) (root (SUC n) y)
  #|thm ROOT_MONO_LT_EQ = [n : num] |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> (real_lt (root (SUC n) x) (root (SUC n) y) <=> real_lt x y)
  #|thm ROOT_MONO_LE_EQ = [n : num] |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> (real_le (root (SUC n) x) (root (SUC n) y) <=> real_le x y)
  #|thm ROOT_INJ = [n : num] |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> (root (SUC n) x = root (SUC n) y <=> x = y)
  #|thm SQRT_EVEN_POW2 = |- ∀ n : num, EVEN n ==> sqrt (real_pow (real_of_num 2) n) = real_pow (real_of_num 2) (DIV n 2)
  #|thm REAL_DIV_SQRT = |- ∀ x : real, real_le (real_of_num 0) x ==> real_div x (sqrt x) = sqrt x
  #|thm DIFF_SQRT = |- ∀ x : real, real_lt (real_of_num 0) x ==> diffl sqrt (real_inv (real_mul (real_of_num 2) (sqrt x))) x
  #|thm SIN_0 = |- sin (real_of_num 0) = real_of_num 0
  #|thm COS_0 = |- cos (real_of_num 0) = real_of_num 1
  #|thm SIN_CIRCLE = |- ∀ x : real, real_add (real_pow (sin x) 2) (real_pow (cos x) 2) = real_of_num 1
  #|thm SIN_BOUND = |- ∀ x : real, real_le (real_abs (sin x)) (real_of_num 1)
  #|thm SIN_BOUNDS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) (sin x) ∧ real_le (sin x) (real_of_num 1)
  #|thm COS_BOUND = |- ∀ x : real, real_le (real_abs (cos x)) (real_of_num 1)
  #|thm COS_BOUNDS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) (cos x) ∧ real_le (cos x) (real_of_num 1)
  #|thm SIN_COS_ADD = |- ∀ x y : real, real_add (real_pow (real_sub (sin (real_add x y)) (real_add (real_mul (sin x) (cos y)) (real_mul (cos x) (sin y)))) 2) (real_pow (real_sub (cos (real_add x y)) (real_sub (real_mul (cos x) (cos y)) (real_mul (sin x) (sin y)))) 2) = real_of_num 0
  #|thm SIN_COS_NEG = |- ∀ x : real, real_add (real_pow (real_add (sin (real_neg x)) (sin x)) 2) (real_pow (real_sub (cos (real_neg x)) (cos x)) 2) = real_of_num 0
  #|thm SIN_ADD = |- ∀ x y : real, sin (real_add x y) = real_add (real_mul (sin x) (cos y)) (real_mul (cos x) (sin y))
  #|thm COS_ADD = |- ∀ x y : real, cos (real_add x y) = real_sub (real_mul (cos x) (cos y)) (real_mul (sin x) (sin y))
  #|thm SIN_NEG = |- ∀ x : real, sin (real_neg x) = real_neg (sin x)
  #|thm COS_NEG = |- ∀ x : real, cos (real_neg x) = cos x
  #|thm SIN_DOUBLE = |- ∀ x : real, sin (real_mul (real_of_num 2) x) = real_mul (real_of_num 2) (real_mul (sin x) (cos x))
  #|thm COS_DOUBLE = |- ∀ x : real, cos (real_mul (real_of_num 2) x) = real_sub (real_pow (cos x) 2) (real_pow (sin x) 2)
  #|thm COS_ABS = |- ∀ x : real, cos (real_abs x) = cos x
  #|thm SIN_PAIRED = |- ∀ x : real, sums (λ n : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (FACT (2 * n + 1)))) (real_pow x (2 * n + 1))) (sin x)
  #|thm SIN_POS = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_of_num 2) ==> real_lt (real_of_num 0) (sin x)
  #|thm COS_PAIRED = |- ∀ x : real, sums (λ n : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (FACT (2 * n)))) (real_pow x (2 * n))) (cos x)
  #|thm COS_2 = |- real_lt (cos (real_of_num 2)) (real_of_num 0)
  #|thm COS_ISZERO = |- ∃! x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 2) ∧ cos x = real_of_num 0
  #|thm pi = |- pi = real_mul (real_of_num 2) (`@` (λ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 2) ∧ cos x = real_of_num 0))
  #|thm PI2 = |- real_div pi (real_of_num 2) = `@` (λ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 2) ∧ cos x = real_of_num 0)
  #|thm COS_PI2 = |- cos (real_div pi (real_of_num 2)) = real_of_num 0
  #|thm PI2_BOUNDS = |- real_lt (real_of_num 0) (real_div pi (real_of_num 2)) ∧ real_lt (real_div pi (real_of_num 2)) (real_of_num 2)
  #|thm PI_POS = |- real_lt (real_of_num 0) pi
  #|thm SIN_PI2 = |- sin (real_div pi (real_of_num 2)) = real_of_num 1
  #|thm COS_PI = |- cos pi = real_neg (real_of_num 1)
  #|thm SIN_PI = |- sin pi = real_of_num 0
  #|thm SIN_COS = |- ∀ x : real, sin x = cos (real_sub (real_div pi (real_of_num 2)) x)
  #|thm COS_SIN = |- ∀ x : real, cos x = sin (real_sub (real_div pi (real_of_num 2)) x)
  #|thm SIN_PERIODIC_PI = |- ∀ x : real, sin (real_add x pi) = real_neg (sin x)
  #|thm COS_PERIODIC_PI = |- ∀ x : real, cos (real_add x pi) = real_neg (cos x)
  #|thm SIN_PERIODIC = |- ∀ x : real, sin (real_add x (real_mul (real_of_num 2) pi)) = sin x
  #|thm COS_PERIODIC = |- ∀ x : real, cos (real_add x (real_mul (real_of_num 2) pi)) = cos x
  #|thm COS_NPI = |- ∀ n : num, cos (real_mul (real_of_num n) pi) = real_pow (real_neg (real_of_num 1)) n
  #|thm SIN_NPI = |- ∀ n : num, sin (real_mul (real_of_num n) pi) = real_of_num 0
  #|thm SIN_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (sin x)
  #|thm COS_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (cos x)
  #|thm COS_POS_PI = |- ∀ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (cos x)
  #|thm SIN_POS_PI = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x pi ==> real_lt (real_of_num 0) (sin x)
  #|thm SIN_POS_PI_LE = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x pi ==> real_le (real_of_num 0) (sin x)
  #|thm COS_TOTAL = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> (∃! x : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ cos x = y)
  #|thm SIN_TOTAL = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> (∃! x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ sin x = y)
  #|thm COS_ZERO_LEMMA = |- ∀ x : real, real_le (real_of_num 0) x ∧ cos x = real_of_num 0 ==> (∃ n : num, ¬EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2)))
  #|thm SIN_ZERO_LEMMA = |- ∀ x : real, real_le (real_of_num 0) x ∧ sin x = real_of_num 0 ==> (∃ n : num, EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2)))
  #|thm COS_ZERO = |- ∀ x : real, cos x = real_of_num 0 <=> (∃ n : num, ¬EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2))) ∨ (∃ n : num, ¬EVEN n ∧ x = real_neg (real_mul (real_of_num n) (real_div pi (real_of_num 2))))
  #|thm SIN_ZERO = |- ∀ x : real, sin x = real_of_num 0 <=> (∃ n : num, EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2))) ∨ (∃ n : num, EVEN n ∧ x = real_neg (real_mul (real_of_num n) (real_div pi (real_of_num 2))))
  #|thm SIN_ZERO_PI = |- ∀ x : real, sin x = real_of_num 0 <=> (∃ n : num, x = real_mul (real_of_num n) pi) ∨ (∃ n : num, x = real_neg (real_mul (real_of_num n) pi))
  #|thm COS_ONE_2PI = |- ∀ x : real, cos x = real_of_num 1 <=> (∃ n : num, x = real_mul (real_of_num n) (real_mul (real_of_num 2) pi)) ∨ (∃ n : num, x = real_neg (real_mul (real_of_num n) (real_mul (real_of_num 2) pi)))
  #|thm tan = |- ∀ x : real, tan x = real_div (sin x) (cos x)
  #|thm TAN_0 = |- tan (real_of_num 0) = real_of_num 0
  #|thm TAN_PI = |- tan pi = real_of_num 0
  #|thm TAN_NPI = |- ∀ n : num, tan (real_mul (real_of_num n) pi) = real_of_num 0
  #|thm TAN_NEG = |- ∀ x : real, tan (real_neg x) = real_neg (tan x)
  #|thm TAN_PERIODIC = |- ∀ x : real, tan (real_add x (real_mul (real_of_num 2) pi)) = tan x
  #|thm TAN_PERIODIC_PI = |- ∀ x : real, tan (real_add x pi) = tan x
  #|thm TAN_PERIODIC_NPI = |- ∀ x : real, ∀ n : num, tan (real_add x (real_mul (real_of_num n) pi)) = tan x
  #|thm TAN_ADD = |- ∀ x y : real, ¬(cos x = real_of_num 0) ∧ ¬(cos y = real_of_num 0) ∧ ¬(cos (real_add x y) = real_of_num 0) ==> tan (real_add x y) = real_div (real_add (tan x) (tan y)) (real_sub (real_of_num 1) (real_mul (tan x) (tan y)))
  #|thm TAN_DOUBLE = |- ∀ x : real, ¬(cos x = real_of_num 0) ∧ ¬(cos (real_mul (real_of_num 2) x) = real_of_num 0) ==> tan (real_mul (real_of_num 2) x) = real_div (real_mul (real_of_num 2) (tan x)) (real_sub (real_of_num 1) (real_pow (tan x) 2))
  #|thm TAN_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (tan x)
  #|thm DIFF_TAN = |- ∀ x : real, ¬(cos x = real_of_num 0) ==> diffl tan (real_inv (real_pow (cos x) 2)) x
  #|thm TAN_TOTAL_LEMMA = |- ∀ y : real, real_lt (real_of_num 0) y ==> (∃ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ real_lt y (tan x))
  #|thm TAN_TOTAL_POS = |- ∀ y : real, real_le (real_of_num 0) y ==> (∃ x : real, real_le (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = y)
  #|thm TAN_TOTAL = |- ∀ y : real, ∃! x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = y
  #|thm PI2_PI4 = |- real_div pi (real_of_num 2) = real_mul (real_of_num 2) (real_div pi (real_of_num 4))
  #|thm TAN_PI4 = |- tan (real_div pi (real_of_num 4)) = real_of_num 1
  #|thm TAN_COT = |- ∀ x : real, tan (real_sub (real_div pi (real_of_num 2)) x) = real_inv (tan x)
  #|thm TAN_BOUND_PI2 = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 4)) ==> real_lt (real_abs (tan x)) (real_of_num 1)
  #|thm TAN_ABS_GE_X = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 2)) ==> real_le (real_abs x) (real_abs (tan x))
  #|thm asn = |- ∀ y : real, asn y = `@` (λ x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ sin x = y)
  #|thm acs = |- ∀ y : real, acs y = `@` (λ x : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ cos x = y)
  #|thm atn = |- ∀ y : real, atn y = `@` (λ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = y)
  #|thm ASN = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_neg (real_div pi (real_of_num 2))) (asn y) ∧ real_le (asn y) (real_div pi (real_of_num 2)) ∧ sin (asn y) = y
  #|thm ASN_SIN = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> sin (asn y) = y
  #|thm ASN_BOUNDS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_neg (real_div pi (real_of_num 2))) (asn y) ∧ real_le (asn y) (real_div pi (real_of_num 2))
  #|thm ASN_BOUNDS_LT = |- ∀ y : real, real_lt (real_neg (real_of_num 1)) y ∧ real_lt y (real_of_num 1) ==> real_lt (real_neg (real_div pi (real_of_num 2))) (asn y) ∧ real_lt (asn y) (real_div pi (real_of_num 2))
  #|thm SIN_ASN = |- ∀ x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ==> asn (sin x) = x
  #|thm ACS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_of_num 0) (acs y) ∧ real_le (acs y) pi ∧ cos (acs y) = y
  #|thm ACS_COS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> cos (acs y) = y
  #|thm ACS_BOUNDS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_of_num 0) (acs y) ∧ real_le (acs y) pi
  #|thm ACS_BOUNDS_LT = |- ∀ y : real, real_lt (real_neg (real_of_num 1)) y ∧ real_lt y (real_of_num 1) ==> real_lt (real_of_num 0) (acs y) ∧ real_lt (acs y) pi
  #|thm COS_ACS = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x pi ==> acs (cos x) = x
  #|thm ATN = |- ∀ y : real, real_lt (real_neg (real_div pi (real_of_num 2))) (atn y) ∧ real_lt (atn y) (real_div pi (real_of_num 2)) ∧ tan (atn y) = y
  #|thm ATN_TAN = |- ∀ y : real, tan (atn y) = y
  #|thm ATN_BOUNDS = |- ∀ y : real, real_lt (real_neg (real_div pi (real_of_num 2))) (atn y) ∧ real_lt (atn y) (real_div pi (real_of_num 2))
  #|thm TAN_ATN = |- ∀ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> atn (tan x) = x
  #|thm ATN_0 = |- atn (real_of_num 0) = real_of_num 0
  #|thm ATN_1 = |- atn (real_of_num 1) = real_div pi (real_of_num 4)
  #|thm ATN_NEG = |- ∀ x : real, atn (real_neg x) = real_neg (atn x)
  #|thm COS_ATN_NZ = |- ∀ x : real, ¬(cos (atn x) = real_of_num 0)
  #|thm TAN_SEC = |- ∀ x : real, ¬(cos x = real_of_num 0) ==> real_add (real_of_num 1) (real_pow (tan x) 2) = real_pow (real_inv (cos x)) 2
  #|thm DIFF_ATN = |- ∀ x : real, diffl atn (real_inv (real_add (real_of_num 1) (real_pow x 2))) x
  #|thm ATN_MONO_LT = |- ∀ x y : real, real_lt x y ==> real_lt (atn x) (atn y)
  #|thm ATN_MONO_LT_EQ = |- ∀ x y : real, real_lt (atn x) (atn y) <=> real_lt x y
  #|thm ATN_MONO_LE_EQ = |- ∀ x y : real, real_le (atn x) (atn y) <=> real_le x y
  #|thm ATN_INJ = |- ∀ x y : real, atn x = atn y <=> x = y
  #|thm ATN_POS_LT = [x : real] |- real_lt (real_of_num 0) (atn x) <=> real_lt (real_of_num 0) x
  #|thm ATN_POS_LE = [x : real] |- real_le (real_of_num 0) (atn x) <=> real_le (real_of_num 0) x
  #|thm ATN_LT_PI4_POS = |- ∀ x : real, real_lt x (real_of_num 1) ==> real_lt (atn x) (real_div pi (real_of_num 4))
  #|thm ATN_LT_PI4_NEG = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ==> real_lt (real_neg (real_div pi (real_of_num 4))) (atn x)
  #|thm ATN_LT_PI4 = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_lt (real_abs (atn x)) (real_div pi (real_of_num 4))
  #|thm ATN_LE_PI4 = |- ∀ x : real, real_le (real_abs x) (real_of_num 1) ==> real_le (real_abs (atn x)) (real_div pi (real_of_num 4))
  #|thm COS_SIN_SQRT = |- ∀ x : real, real_le (real_of_num 0) (cos x) ==> cos x = sqrt (real_sub (real_of_num 1) (real_pow (sin x) 2))
  #|thm COS_ASN_NZ = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> ¬(cos (asn x) = real_of_num 0)
  #|thm DIFF_ASN_COS = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> diffl asn (real_inv (cos (asn x))) x
  #|thm DIFF_ASN = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> diffl asn (real_inv (sqrt (real_sub (real_of_num 1) (real_pow x 2)))) x
  #|thm SIN_COS_SQRT = |- ∀ x : real, real_le (real_of_num 0) (sin x) ==> sin x = sqrt (real_sub (real_of_num 1) (real_pow (cos x) 2))
  #|thm SIN_ACS_NZ = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> ¬(sin (acs x) = real_of_num 0)
  #|thm DIFF_ACS_SIN = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> diffl acs (real_inv (real_neg (sin (acs x)))) x
  #|thm DIFF_ACS = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> diffl acs (real_neg (real_inv (sqrt (real_sub (real_of_num 1) (real_pow x 2))))) x
  #|thm CIRCLE_SINCOS = |- ∀ x y : real, real_add (real_pow x 2) (real_pow y 2) = real_of_num 1 ==> (∃ t : real, x = cos t ∧ y = sin t)
  #|thm ACS_MONO_LT = |- ∀ x y : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x y ∧ real_lt y (real_of_num 1) ==> real_lt (acs y) (acs x)
  #|thm LESS_SUC_EQ = |- ∀ m n : num, m < SUC n <=> m <= n
  #|thm LESS_1 = |- ∀ n : num, n < 1 <=> n = 0
  #|thm division = |- ∀ a : real, ∀ D : num -> real, ∀ b : real, division (a, b) D <=> D 0 = a ∧ (∃ N : num, (∀ n : num, n < N ==> real_lt (D n) (D (SUC n))) ∧ (∀ n : num, n >= N ==> D n = b))
  #|thm dsize = |- ∀ D : num -> real, dsize D = `@` (λ N : num, (∀ n : num, n < N ==> real_lt (D n) (D (SUC n))) ∧ (∀ n : num, n >= N ==> D n = D N))
  #|thm tdiv = |- ∀ a b : real, ∀ p D : num -> real, tdiv (a, b) (D, p) <=> division (a, b) D ∧ (∀ n : num, real_le (D n) (p n) ∧ real_le (p n) (D (SUC n)))
  #|thm gauge = |- ∀ E : real -> bool, ∀ g : real -> real, gauge E g <=> (∀ x : real, E x ==> real_lt (real_of_num 0) (g x))
  #|thm fine = |- ∀ D : num -> real, ∀ g : real -> real, ∀ p : num -> real, fine g (D, p) <=> (∀ n : num, n < dsize D ==> real_lt (real_sub (D (SUC n)) (D n)) (g (p n)))
  #|thm rsum = |- ∀ f : real -> real, ∀ p D : num -> real, rsum (D, p) f = psum (0, dsize D) (λ n : num, real_mul (f (p n)) (real_sub (D (SUC n)) (D n)))
  #|thm defint = |- ∀ a b : real, ∀ f : real -> real, ∀ k : real, defint (a, b) f k <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ g : real -> real, gauge (λ x : real, real_le a x ∧ real_le x b) g ∧ (∀ D p : num -> real, tdiv (a, b) (D, p) ∧ fine g (D, p) ==> real_lt (real_abs (real_sub (rsum (D, p) f) k)) e)))
  #|thm DIVISION_0 = |- ∀ a b : real, a = b ==> dsize (λ n : num, COND (n = 0) a b) = 0
  #|thm DIVISION_1 = |- ∀ a b : real, real_lt a b ==> dsize (λ n : num, COND (n = 0) a b) = 1
  #|thm DIVISION_SINGLE = |- ∀ a b : real, real_le a b ==> division (a, b) (λ n : num, COND (n = 0) a b)
  #|thm DIVISION_LHS = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> D 0 = a
  #|thm DIVISION_THM = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D <=> D 0 = a ∧ (∀ n : num, n < dsize D ==> real_lt (D n) (D (SUC n))) ∧ (∀ n : num, n >= dsize D ==> D n = b)
  #|thm DIVISION_RHS = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> D (dsize D) = b
  #|thm DIVISION_LT_GEN = |- ∀ D : num -> real, ∀ a b : real, ∀ m n : num, division (a, b) D ∧ m < n ∧ n <= dsize D ==> real_lt (D m) (D n)
  #|thm DIVISION_LT = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> (∀ n : num, n < dsize D ==> real_lt (D 0) (D (SUC n)))
  #|thm DIVISION_LE = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> real_le a b
  #|thm DIVISION_GT = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> (∀ n : num, n < dsize D ==> real_lt (D n) (D (dsize D)))
  #|thm DIVISION_EQ = |- ∀ D : num -> real, ∀ a b : real, division (a, b) D ==> (a = b <=> dsize D = 0)
  #|thm DIVISION_LBOUND = |- ∀ D : num -> real, ∀ a b : real, ∀ r : num, division (a, b) D ==> real_le a (D r)
  #|thm DIVISION_LBOUND_LT = |- ∀ D : num -> real, ∀ a b : real, ∀ n : num, division (a, b) D ∧ ¬(dsize D = 0) ==> real_lt a (D (SUC n))
  #|thm DIVISION_UBOUND = |- ∀ D : num -> real, ∀ a b : real, ∀ r : num, division (a, b) D ==> real_le (D r) b
  #|thm DIVISION_UBOUND_LT = |- ∀ D : num -> real, ∀ a b : real, ∀ n : num, division (a, b) D ∧ n < dsize D ==> real_lt (D n) b
  #|thm DIVISION_APPEND_LEMMA1 = |- ∀ a b c : real, ∀ D1 D2 : num -> real, division (a, b) D1 ∧ division (b, c) D2 ==> (∀ n : num, n < dsize D1 + dsize D2 ==> real_lt ((λ n : num, COND (n < dsize D1) (D1 n) (D2 (n - dsize D1))) n) ((λ n : num, COND (n < dsize D1) (D1 n) (D2 (n - dsize D1))) (SUC n))) ∧ (∀ n : num, n >= dsize D1 + dsize D2 ==> (λ n : num, COND (n < dsize D1) (D1 n) (D2 (n - dsize D1))) n = (λ n : num, COND (n < dsize D1) (D1 n) (D2 (n - dsize D1))) (dsize D1 + dsize D2))
  #|thm DIVISION_APPEND_LEMMA2 = |- ∀ a b c : real, ∀ D1 D2 : num -> real, division (a, b) D1 ∧ division (b, c) D2 ==> dsize (λ n : num, COND (n < dsize D1) (D1 n) (D2 (n - dsize D1))) = dsize D1 + dsize D2
  #|thm DIVISION_APPEND_EXPLICIT = |- ∀ a b c : real, ∀ g : real -> real, ∀ d1 p1 d2 p2 : num -> real, tdiv (a, b) (d1, p1) ∧ fine g (d1, p1) ∧ tdiv (b, c) (d2, p2) ∧ fine g (d2, p2) ==> tdiv (a, c) (λ n : num, COND (n < dsize d1) (d1 n) (d2 (n - dsize d1)), λ n : num, COND (n < dsize d1) (p1 n) (p2 (n - dsize d1))) ∧ fine g (λ n : num, COND (n < dsize d1) (d1 n) (d2 (n - dsize d1)), λ n : num, COND (n < dsize d1) (p1 n) (p2 (n - dsize d1))) ∧ (∀ f : real -> real, rsum (λ n : num, COND (n < dsize d1) (d1 n) (d2 (n - dsize d1)), λ n : num, COND (n < dsize d1) (p1 n) (p2 (n - dsize d1))) f = real_add (rsum (d1, p1) f) (rsum (d2, p2) f))
  #|thm DIVISION_APPEND_STRONG = [g : real -> real] |- ∀ a b c : real, ∀ D1 p1 D2 p2 : num -> real, tdiv (a, b) (D1, p1) ∧ fine g (D1, p1) ∧ tdiv (b, c) (D2, p2) ∧ fine g (D2, p2) ==> (∃ D p : num -> real, tdiv (a, c) (D, p) ∧ fine g (D, p) ∧ (∀ f : real -> real, rsum (D, p) f = real_add (rsum (D1, p1) f) (rsum (D2, p2) f)))
  #|thm DIVISION_APPEND = [g : real -> real] |- ∀ a b c : real, (∃ D1 p1 : num -> real, tdiv (a, b) (D1, p1) ∧ fine g (D1, p1)) ∧ (∃ D2 p2 : num -> real, tdiv (b, c) (D2, p2) ∧ fine g (D2, p2)) ==> (∃ D p : num -> real, tdiv (a, c) (D, p) ∧ fine g (D, p))
  #|thm DIVISION_EXISTS = |- ∀ a b : real, ∀ g : real -> real, real_le a b ∧ gauge (λ x : real, real_le a x ∧ real_le x b) g ==> (∃ D p : num -> real, tdiv (a, b) (D, p) ∧ fine g (D, p))
  #|thm GAUGE_MIN = |- ∀ E : real -> bool, ∀ g1 g2 : real -> real, gauge E g1 ∧ gauge E g2 ==> gauge E (λ x : real, COND (real_lt (g1 x) (g2 x)) (g1 x) (g2 x))
  #|thm FINE_MIN = |- ∀ g1 g2 : real -> real, ∀ D p : num -> real, fine (λ x : real, COND (real_lt (g1 x) (g2 x)) (g1 x) (g2 x)) (D, p) ==> fine g1 (D, p) ∧ fine g2 (D, p)
  #|thm DINT_UNIQ = |- ∀ a b : real, ∀ f : real -> real, ∀ k1 k2 : real, real_le a b ∧ defint (a, b) f k1 ∧ defint (a, b) f k2 ==> k1 = k2
  #|thm INTEGRAL_NULL = |- ∀ f : real -> real, ∀ a : real, defint (a, a) f (real_of_num 0)
  #|thm STRADDLE_LEMMA = |- ∀ f f' : real -> real, ∀ a b e : real, (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ real_lt (real_of_num 0) e ==> (∃ g : real -> real, gauge (λ x : real, real_le a x ∧ real_le x b) g ∧ (∀ x u v : real, real_le a u ∧ real_le u x ∧ real_le x v ∧ real_le v b ∧ real_lt (real_sub v u) (g x) ==> real_le (real_abs (real_sub (real_sub (f v) (f u)) (real_mul (f' x) (real_sub v u)))) (real_mul e (real_sub v u))))
  #|thm FTC1 = |- ∀ f f' : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ==> defint (a, b) f' (real_sub (f b) (f a))
  #|thm integrable = |- ∀ a b : real, ∀ f : real -> real, integrable (a, b) f <=> (∃ i : real, defint (a, b) f i)
  #|thm integral = |- ∀ a b : real, ∀ f : real -> real, integral (a, b) f = `@` (λ i : real, defint (a, b) f i)
  #|thm INTEGRABLE_DEFINT = |- ∀ f : real -> real, ∀ a b : real, integrable (a, b) f ==> defint (a, b) f (integral (a, b) f)
  #|thm DIVISION_BOUNDS = |- ∀ d : num -> real, ∀ a b : real, division (a, b) d ==> (∀ n : num, real_le a (d n) ∧ real_le (d n) b)
  #|thm TDIV_BOUNDS = |- ∀ d p : num -> real, ∀ a b : real, tdiv (a, b) (d, p) ==> (∀ n : num, real_le a (d n) ∧ real_le (d n) b ∧ real_le a (p n) ∧ real_le (p n) b)
  #|thm TDIV_LE = |- ∀ d p : num -> real, ∀ a b : real, tdiv (a, b) (d, p) ==> real_le a b
  #|thm DEFINT_WRONG = |- ∀ a b : real, ∀ f : real -> real, ∀ i : real, real_lt b a ==> defint (a, b) f i
  #|thm DEFINT_INTEGRAL = |- ∀ f : real -> real, ∀ a b i : real, real_le a b ∧ defint (a, b) f i ==> integral (a, b) f = i
  #|thm DEFINT_CONST = |- ∀ a b c : real, defint (a, b) (λ x : real, c) (real_mul c (real_sub b a))
  #|thm DEFINT_0 = |- ∀ a b : real, defint (a, b) (λ x : real, real_of_num 0) (real_of_num 0)
  #|thm DEFINT_NEG = |- ∀ f : real -> real, ∀ a b i : real, defint (a, b) f i ==> defint (a, b) (λ x : real, real_neg (f x)) (real_neg i)
  #|thm DEFINT_CMUL = |- ∀ f : real -> real, ∀ a b c i : real, defint (a, b) f i ==> defint (a, b) (λ x : real, real_mul c (f x)) (real_mul c i)
  #|thm DEFINT_ADD = |- ∀ f g : real -> real, ∀ a b i j : real, defint (a, b) f i ∧ defint (a, b) g j ==> defint (a, b) (λ x : real, real_add (f x) (g x)) (real_add i j)
  #|thm DEFINT_SUB = |- ∀ f g : real -> real, ∀ a b i j : real, defint (a, b) f i ∧ defint (a, b) g j ==> defint (a, b) (λ x : real, real_sub (f x) (g x)) (real_sub i j)
  #|thm INTEGRAL_LE = |- ∀ f g : real -> real, ∀ a b : real, ∀ i : '?1, ∀ j : '?2, real_le a b ∧ integrable (a, b) f ∧ integrable (a, b) g ∧ (∀ x : real, real_le a x ∧ real_le x b ==> real_le (f x) (g x)) ==> real_le (integral (a, b) f) (integral (a, b) g)
  #|thm DEFINT_LE = |- ∀ f g : real -> real, ∀ a b i j : real, real_le a b ∧ defint (a, b) f i ∧ defint (a, b) g j ∧ (∀ x : real, real_le a x ∧ real_le x b ==> real_le (f x) (g x)) ==> real_le i j
  #|thm DEFINT_TRIANGLE = |- ∀ f : real -> real, ∀ a b i j : real, real_le a b ∧ defint (a, b) f i ∧ defint (a, b) (λ x : real, real_abs (f x)) j ==> real_le (real_abs i) j
  #|thm DEFINT_EQ = |- ∀ f g : real -> real, ∀ a b i j : real, real_le a b ∧ defint (a, b) f i ∧ defint (a, b) g j ∧ (∀ x : real, real_le a x ∧ real_le x b ==> f x = g x) ==> i = j
  #|thm INTEGRAL_EQ = |- ∀ f g : real -> real, ∀ a b i : real, defint (a, b) f i ∧ (∀ x : real, real_le a x ∧ real_le x b ==> f x = g x) ==> defint (a, b) g i
  #|thm INTEGRATION_BY_PARTS = |- ∀ f g f' g' : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl g (g' x) x) ==> defint (a, b) (λ x : real, real_add (real_mul (f' x) (g x)) (real_mul (f x) (g' x))) (real_sub (real_mul (f b) (g b)) (real_mul (f a) (g a)))
  #|thm DIVISION_LE_SUC = |- ∀ d : num -> real, ∀ a b : real, division (a, b) d ==> (∀ n : num, real_le (d n) (d (SUC n)))
  #|thm DIVISION_MONO_LE = |- ∀ d : num -> real, ∀ a b : real, division (a, b) d ==> (∀ m n : num, m <= n ==> real_le (d m) (d n))
  #|thm DIVISION_MONO_LE_SUC = |- ∀ d : num -> real, ∀ a b : real, division (a, b) d ==> (∀ n : num, real_le (d n) (d (SUC n)))
  #|thm DIVISION_INTERMEDIATE = |- ∀ d : num -> real, ∀ a b c : real, division (a, b) d ∧ real_le a c ∧ real_le c b ==> (∃ n : num, n <= dsize d ∧ real_le (d n) c ∧ real_le c (d (SUC n)))
  #|thm DIVISION_DSIZE_LE = |- ∀ a b : real, ∀ d : num -> real, ∀ n : num, division (a, b) d ∧ d (SUC n) = d n ==> dsize d <= n
  #|thm DIVISION_DSIZE_GE = |- ∀ a b : real, ∀ d : num -> real, ∀ n : num, division (a, b) d ∧ real_lt (d n) (d (SUC n)) ==> SUC n <= dsize d
  #|thm DIVISION_DSIZE_EQ = |- ∀ a b : real, ∀ d : num -> real, ∀ n : num, division (a, b) d ∧ real_lt (d n) (d (SUC n)) ∧ d (SUC (SUC n)) = d (SUC n) ==> dsize d = SUC n
  #|thm DIVISION_DSIZE_EQ_ALT = |- ∀ a b : real, ∀ d : num -> real, ∀ n : num, division (a, b) d ∧ d (SUC n) = d n ∧ (∀ i : num, i < n ==> real_lt (d i) (d (SUC i))) ==> dsize d = n
  #|thm DEFINT_COMBINE = |- ∀ f : real -> real, ∀ a b c i j : real, real_le a b ∧ real_le b c ∧ defint (a, b) f i ∧ defint (b, c) f j ==> defint (a, c) f (real_add i j)
  #|thm DEFINT_DELTA_LEFT = |- ∀ a b : real, defint (a, b) (λ x : real, COND (x = a) (real_of_num 1) (real_of_num 0)) (real_of_num 0)
  #|thm DEFINT_DELTA_RIGHT = |- ∀ a b : real, defint (a, b) (λ x : real, COND (x = b) (real_of_num 1) (real_of_num 0)) (real_of_num 0)
  #|thm DEFINT_DELTA = |- ∀ a b c : real, defint (a, b) (λ x : real, COND (x = c) (real_of_num 1) (real_of_num 0)) (real_of_num 0)
  #|thm DEFINT_POINT_SPIKE = |- ∀ f g : real -> real, ∀ a b c i : real, (∀ x : real, real_le a x ∧ real_le x b ∧ ¬(x = c) ==> f x = g x) ∧ defint (a, b) f i ==> defint (a, b) g i
  #|thm DEFINT_FINITE_SPIKE = |- ∀ f g : real -> real, ∀ a b : real, ∀ s : real -> bool, ∀ i : real, FINITE s ∧ (∀ x : real, real_le a x ∧ real_le x b ∧ ¬IN x s ==> f x = g x) ∧ defint (a, b) f i ==> defint (a, b) g i
  #|thm GAUGE_MIN_FINITE = |- ∀ s : real -> bool, ∀ gs : num -> real -> real, ∀ n : num, (∀ m : num, m <= n ==> gauge s (gs m)) ==> (∃ g : real -> real, gauge s g ∧ (∀ d p : num -> real, fine g (d, p) ==> (∀ m : num, m <= n ==> fine (gs m) (d, p))))
  #|thm INTEGRABLE_CAUCHY = |- ∀ f : real -> real, ∀ a b : real, integrable (a, b) f <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ g : real -> real, gauge (λ x : real, real_le a x ∧ real_le x b) g ∧ (∀ d1 p1 d2 p2 : num -> real, tdiv (a, b) (d1, p1) ∧ fine g (d1, p1) ∧ tdiv (a, b) (d2, p2) ∧ fine g (d2, p2) ==> real_lt (real_abs (real_sub (rsum (d1, p1) f) (rsum (d2, p2) f))) e)))
  #|thm SUM_DIFFS = [d : num -> real] |- ∀ m n : num, psum (m, n) (λ i : num, real_sub (d (SUC i)) (d i)) = real_sub (d (m + n)) (d m)
  #|thm RSUM_BOUND = |- ∀ a b : real, ∀ d p : num -> real, ∀ e : real, ∀ f : real -> real, tdiv (a, b) (d, p) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> real_le (real_abs (f x)) e) ==> real_le (real_abs (rsum (d, p) f)) (real_mul e (real_sub b a))
  #|thm RSUM_DIFF_BOUND = |- ∀ a b : real, ∀ d p : num -> real, ∀ e : real, ∀ f g : real -> real, tdiv (a, b) (d, p) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> real_le (real_abs (real_sub (f x) (g x))) e) ==> real_le (real_abs (real_sub (rsum (d, p) f) (rsum (d, p) g))) (real_mul e (real_sub b a))
  #|thm INTEGRABLE_LIMIT = |- ∀ f : real -> real, ∀ a b : real, (∀ e : real, real_lt (real_of_num 0) e ==> (∃ g : real -> real, (∀ x : real, real_le a x ∧ real_le x b ==> real_le (real_abs (real_sub (f x) (g x))) e) ∧ integrable (a, b) g)) ==> integrable (a, b) f
  #|thm INTEGRABLE_CONST = |- ∀ a b c : real, integrable (a, b) (λ x : real, c)
  #|thm INTEGRABLE_COMBINE = |- ∀ f : real -> real, ∀ a b c : real, real_le a b ∧ real_le b c ∧ integrable (a, b) f ∧ integrable (b, c) f ==> integrable (a, c) f
  #|thm INTEGRABLE_POINT_SPIKE = |- ∀ f g : real -> real, ∀ a b c : real, (∀ x : real, real_le a x ∧ real_le x b ∧ ¬(x = c) ==> f x = g x) ∧ integrable (a, b) f ==> integrable (a, b) g
  #|thm INTEGRABLE_CONTINUOUS = |- ∀ f : real -> real, ∀ a b : real, (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> integrable (a, b) f
  #|thm INTEGRABLE_SPLIT_SIDES = |- ∀ f : real -> real, ∀ a b c : real, real_le a c ∧ real_le c b ∧ integrable (a, b) f ==> (∃ i : real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ g : real -> real, gauge (λ x : real, real_le a x ∧ real_le x b) g ∧ (∀ d1 p1 d2 p2 : num -> real, tdiv (a, c) (d1, p1) ∧ fine g (d1, p1) ∧ tdiv (c, b) (d2, p2) ∧ fine g (d2, p2) ==> real_lt (real_abs (real_sub (real_add (rsum (d1, p1) f) (rsum (d2, p2) f)) i)) e)))
  #|thm INTEGRABLE_SUBINTERVAL_LEFT = |- ∀ f : real -> real, ∀ a b c : real, real_le a c ∧ real_le c b ∧ integrable (a, b) f ==> integrable (a, c) f
  #|thm INTEGRABLE_SUBINTERVAL_RIGHT = |- ∀ f : real -> real, ∀ a b c : real, real_le a c ∧ real_le c b ∧ integrable (a, b) f ==> integrable (c, b) f
  #|thm INTEGRABLE_SUBINTERVAL = |- ∀ f : real -> real, ∀ a b c d : real, real_le a c ∧ real_le c d ∧ real_le d b ∧ integrable (a, b) f ==> integrable (c, d) f
  #|thm INTEGRAL_CONST = |- ∀ a b c : real, real_le a b ==> integral (a, b) (λ x : real, c) = real_mul c (real_sub b a)
  #|thm INTEGRAL_CMUL = |- ∀ f : real -> real, ∀ c a b : real, real_le a b ∧ integrable (a, b) f ==> integral (a, b) (λ x : real, real_mul c (f x)) = real_mul c (integral (a, b) f)
  #|thm INTEGRAL_ADD = |- ∀ f g : real -> real, ∀ a b : real, real_le a b ∧ integrable (a, b) f ∧ integrable (a, b) g ==> integral (a, b) (λ x : real, real_add (f x) (g x)) = real_add (integral (a, b) f) (integral (a, b) g)
  #|thm INTEGRAL_SUB = |- ∀ f g : real -> real, ∀ a b : real, real_le a b ∧ integrable (a, b) f ∧ integrable (a, b) g ==> integral (a, b) (λ x : real, real_sub (f x) (g x)) = real_sub (integral (a, b) f) (integral (a, b) g)
  #|thm INTEGRAL_BY_PARTS = |- ∀ f g f' g' : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl g (g' x) x) ∧ integrable (a, b) (λ x : real, real_mul (f' x) (g x)) ∧ integrable (a, b) (λ x : real, real_mul (f x) (g' x)) ==> integral (a, b) (λ x : real, real_mul (f x) (g' x)) = real_sub (real_sub (real_mul (f b) (g b)) (real_mul (f a) (g a))) (integral (a, b) (λ x : real, real_mul (f' x) (g x)))
  #|thm MCLAURIN = |- ∀ f : real -> real, ∀ diff : num -> real -> real, ∀ h : real, ∀ n : num, real_lt (real_of_num 0) h ∧ 0 < n ∧ diff 0 = f ∧ (∀ m : num, ∀ t : real, m < n ∧ real_le (real_of_num 0) t ∧ real_le t h ==> diffl (diff m) (diff (SUC m) t) t) ==> (∃ t : real, real_lt (real_of_num 0) t ∧ real_lt t h ∧ f h = real_add (psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow h m))) (real_mul (real_div (diff n t) (real_of_num (FACT n))) (real_pow h n)))
  #|thm MCLAURIN_NEG = |- ∀ f : real -> real, ∀ diff : num -> real -> real, ∀ h : real, ∀ n : num, real_lt h (real_of_num 0) ∧ 0 < n ∧ diff 0 = f ∧ (∀ m : num, ∀ t : real, m < n ∧ real_le h t ∧ real_le t (real_of_num 0) ==> diffl (diff m) (diff (SUC m) t) t) ==> (∃ t : real, real_lt h t ∧ real_lt t (real_of_num 0) ∧ f h = real_add (psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow h m))) (real_mul (real_div (diff n t) (real_of_num (FACT n))) (real_pow h n)))
  #|thm MCLAURIN_BI_LE = |- ∀ f : real -> real, ∀ diff : num -> real -> real, ∀ x : real, ∀ n : num, diff 0 = f ∧ (∀ m : num, ∀ t : real, m < n ∧ real_le (real_abs t) (real_abs x) ==> diffl (diff m) (diff (SUC m) t) t) ==> (∃ t : real, real_le (real_abs t) (real_abs x) ∧ f x = real_add (psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow x m))) (real_mul (real_div (diff n t) (real_of_num (FACT n))) (real_pow x n)))
  #|thm MCLAURIN_ALL_LT = |- ∀ f : real -> real, ∀ diff : num -> real -> real, diff 0 = f ∧ (∀ m : num, ∀ x : real, diffl (diff m) (diff (SUC m) x) x) ==> (∀ x : real, ∀ n : num, ¬(x = real_of_num 0) ∧ 0 < n ==> (∃ t : real, real_lt (real_of_num 0) (real_abs t) ∧ real_lt (real_abs t) (real_abs x) ∧ f x = real_add (psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow x m))) (real_mul (real_div (diff n t) (real_of_num (FACT n))) (real_pow x n))))
  #|thm MCLAURIN_ZERO = |- ∀ diff : num -> real -> real, ∀ n : num, ∀ x : real, x = real_of_num 0 ∧ 0 < n ==> psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow x m)) = diff 0 (real_of_num 0)
  #|thm MCLAURIN_ALL_LE = |- ∀ f : real -> real, ∀ diff : num -> real -> real, diff 0 = f ∧ (∀ m : num, ∀ x : real, diffl (diff m) (diff (SUC m) x) x) ==> (∀ x : real, ∀ n : num, ∃ t : real, real_le (real_abs t) (real_abs x) ∧ f x = real_add (psum (0, n) (λ m : num, real_mul (real_div (diff m (real_of_num 0)) (real_of_num (FACT m))) (real_pow x m))) (real_mul (real_div (diff n t) (real_of_num (FACT n))) (real_pow x n)))
  #|thm MCLAURIN_EXP_LEMMA = |- (λ n : num, exp) 0 = exp ∧ (∀ m : num, ∀ x : real, diffl ((λ n : num, exp) m) ((λ n : num, exp) (SUC m) x) x)
  #|thm MCLAURIN_EXP_LT = |- ∀ x : real, ∀ n : num, ¬(x = real_of_num 0) ∧ 0 < n ==> (∃ t : real, real_lt (real_of_num 0) (real_abs t) ∧ real_lt (real_abs t) (real_abs x) ∧ exp x = real_add (psum (0, n) (λ m : num, real_div (real_pow x m) (real_of_num (FACT m)))) (real_mul (real_div (exp t) (real_of_num (FACT n))) (real_pow x n)))
  #|thm MCLAURIN_EXP_LE = |- ∀ x : real, ∀ n : num, ∃ t : real, real_le (real_abs t) (real_abs x) ∧ exp x = real_add (psum (0, n) (λ m : num, real_div (real_pow x m) (real_of_num (FACT m)))) (real_mul (real_div (exp t) (real_of_num (FACT n))) (real_pow x n))
  #|thm MCLAURIN_LN_POS = |- ∀ x : real, ∀ n : num, real_lt (real_of_num 0) x ∧ 0 < n ==> (∃ t : real, real_lt (real_of_num 0) t ∧ real_lt t x ∧ ln (real_add (real_of_num 1) x) = real_add (psum (0, n) (λ m : num, real_mul (real_pow (real_neg (real_of_num 1)) (SUC m)) (real_div (real_pow x m) (real_of_num m)))) (real_mul (real_pow (real_neg (real_of_num 1)) (SUC n)) (real_div (real_pow x n) (real_mul (real_of_num n) (real_pow (real_add (real_of_num 1) t) n)))))
  #|thm MCLAURIN_LN_NEG = |- ∀ x : real, ∀ n : num, real_lt (real_of_num 0) x ∧ real_lt x (real_of_num 1) ∧ 0 < n ==> (∃ t : real, real_lt (real_of_num 0) t ∧ real_lt t x ∧ real_neg (ln (real_sub (real_of_num 1) x)) = real_add (psum (0, n) (λ m : num, real_div (real_pow x m) (real_of_num m))) (real_div (real_pow x n) (real_mul (real_of_num n) (real_pow (real_sub (real_of_num 1) t) n))))
  #|thm MCLAURIN_SIN = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (sin x) (psum (0, n) (λ m : num, real_mul (COND (EVEN m) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (m - 1) 2)) (real_of_num (FACT m)))) (real_pow x m))))) (real_mul (real_inv (real_of_num (FACT n))) (real_pow (real_abs x) n))
  #|thm MCLAURIN_COS = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (cos x) (psum (0, n) (λ m : num, real_mul (COND (EVEN m) (real_div (real_pow (real_neg (real_of_num 1)) (DIV m 2)) (real_of_num (FACT m))) (real_of_num 0)) (real_pow x m))))) (real_mul (real_inv (real_of_num (FACT n))) (real_pow (real_abs x) n))
  #|thm REAL_ATN_POWSER_SUMMABLE = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> summable (λ n : num, real_mul (COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n))) (real_pow x n))
  #|thm REAL_ATN_POWSER_DIFFS_SUMMABLE = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> summable (λ n : num, real_mul (diffs (λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n))) n) (real_pow x n))
  #|thm REAL_ATN_POWSER_DIFFS_SUM = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> sums (λ n : num, real_mul (diffs (λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n))) n) (real_pow x n)) (real_inv (real_add (real_of_num 1) (real_pow x 2)))
  #|thm REAL_ATN_POWSER_DIFFS_DIFFS_SUMMABLE = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> summable (λ n : num, real_mul (diffs (diffs (λ n : num, COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n)))) n) (real_pow x n))
  #|thm REAL_ATN_POWSER_DIFFL = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> diffl (λ x : real, suminf (λ n : num, real_mul (COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n))) (real_pow x n))) (real_inv (real_add (real_of_num 1) (real_pow x 2))) x
  #|thm REAL_ATN_POWSER = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> sums (λ n : num, real_mul (COND (EVEN n) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (n - 1) 2)) (real_of_num n))) (real_pow x n)) (atn x)
  #|thm MCLAURIN_ATN = |- ∀ x : real, ∀ n : num, real_lt (real_abs x) (real_of_num 1) ==> real_le (real_abs (real_sub (atn x) (psum (0, n) (λ m : num, real_mul (COND (EVEN m) (real_of_num 0) (real_div (real_pow (real_neg (real_of_num 1)) (DIV (m - 1) 2)) (real_of_num m))) (real_pow x m))))) (real_div (real_pow (real_abs x) n) (real_sub (real_of_num 1) (real_abs x)))
  #|
  #|state pair_def diffs
  #|state pair_def exp
  #|state pair_def sin
  #|state pair_def cos
  #|state pair_def ln
  #|state pair_def root
  #|state pair_def pi
  #|state pair_def tan
  #|state pair_def asn
  #|state pair_def acs
  #|state pair_def atn
  #|state pair_def division
  #|state pair_def dsize
  #|state pair_def tdiv
  #|state pair_def gauge
  #|state pair_def fine
  #|state pair_def rsum
  #|state pair_def defint
  #|state pair_def integrable
  #|state pair_def integral

///|
fn init {
  @theory.register_interface("Library/transc", theory_interface)
}
