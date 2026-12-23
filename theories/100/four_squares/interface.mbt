// Checked-in human-readable theory interface for 100/four_squares.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/four_squares`.

///|
pub let theory_interface : String =
  #|theory "100/four_squares"
  #|
  #|const involution : ('?1 -> '?1) -> ('?1 -> bool) -> bool
  #|const zset : num -> prod(num, prod(num, num)) -> bool
  #|const zag : prod(num, prod(num, num)) -> prod(num, prod(num, num))
  #|const tag : prod(num, prod(num, num)) -> prod(num, prod(num, num))
  #|
  #|def involution['?1] = (λ _v1 : '?1 -> '?1, λ _v2 : '?1 -> bool, ∀ x : '?1, IN x _v2 ==> IN (_v1 x) _v2 ∧ _v1 (_v1 x) = x)
  #|def zset = (λ _v1 : num, GSPEC (λ `GEN%PVAR%1` : prod(num, prod(num, num)), ∃ x y z : num, SETSPEC `GEN%PVAR%1` (EXP x 2 + 4 * (y * z) = _v1) (x, y, z)))
  #|def zag = (λ _v1 : prod(num, prod(num, num)), COND (FST _v1 + SND (SND _v1) < FST (SND _v1)) (FST _v1 + 2 * SND (SND _v1), SND (SND _v1), FST (SND _v1) - (FST _v1 + SND (SND _v1))) (COND (FST _v1 < 2 * FST (SND _v1)) (2 * FST (SND _v1) - FST _v1, FST (SND _v1), FST _v1 + SND (SND _v1) - FST (SND _v1)) (FST _v1 - 2 * FST (SND _v1), FST _v1 + SND (SND _v1) - FST (SND _v1), FST (SND _v1))))
  #|def tag = (λ _v1 : prod(num, prod(num, num)), (FST _v1, SND (SND _v1), FST (SND _v1)))
  #|
  #|thm involution = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> '?1, involution f s <=> (∀ x : '?1, IN x s ==> IN (f x) s ∧ f (f x) = x)
  #|thm INVOLUTION_IMAGE = |- ∀ f : '?1 -> '?1, ∀ s : '?1 -> bool, involution f s ==> IMAGE f s = s
  #|thm INVOLUTION_DELETE = [f : '?1 -> '?1, s : '?1 -> bool, a : '?1] |- involution f s ∧ IN a s ∧ f a = a ==> involution f (DELETE s a)
  #|thm INVOLUTION_STEPDOWN = [s : '?1 -> bool, f : '?1 -> '?1, a : '?1] |- involution f s ∧ IN a s ==> involution f (DIFF s (INSERT a (INSERT (f a) EMPTY['?1])))
  #|thm INVOLUTION_NOFIXES = [s : '?1 -> bool, f : '?1 -> '?1] |- involution f s ==> involution f (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = x)) x))
  #|thm INVOLUTION_SUBSET = |- ∀ f : '?1 -> '?1, ∀ s t : '?1 -> bool, involution f s ∧ (∀ x : '?1, IN x t ==> IN (f x) t) ∧ SUBSET t s ==> involution f t
  #|thm INVOLUTION_EVEN = [f : 'A -> 'A] |- ∀ s : 'A -> bool, FINITE s ∧ involution f s ∧ (∀ x : 'A, IN x s ==> ¬(f x = x)) ==> EVEN (CARD s)
  #|thm INVOLUTION_FIX_ODD = [f : 'A -> 'A, s : 'A -> bool] |- FINITE s ∧ involution f s ∧ (∃! a : 'A, IN a s ∧ f a = a) ==> ODD (CARD s)
  #|thm INVOLUTION_ODD = [f : '?2 -> '?2] |- ∀ n : '?1, ∀ s : '?2 -> bool, FINITE s ∧ involution f s ∧ ODD (CARD s) ==> (∃ a : '?2, IN a s ∧ f a = a)
  #|thm INVOLUTION_FIX_FIX = |- ∀ f g : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ involution f s ∧ involution g s ∧ (∃! x : '?1, IN x s ∧ f x = x) ==> (∃ x : '?1, IN x s ∧ g x = x)
  #|thm zset = |- ∀ a : num, zset a = GSPEC (λ `GEN%PVAR%1` : prod(num, prod(num, num)), ∃ x y z : num, SETSPEC `GEN%PVAR%1` (EXP x 2 + 4 * (y * z) = a) (x, y, z))
  #|thm zag = |- ∀ x z y : num, zag (x, y, z) = COND (x + z < y) (x + 2 * z, z, y - (x + z)) (COND (x < 2 * y) (2 * y - x, y, x + z - y) (x - 2 * y, x + z - y, y))
  #|thm tag = |- ∀ x z y : num, tag (x, y, z) = (x, z, y)
  #|thm ZAG_INVOLUTION_GENERAL = [x : num, y : num, z : num] |- 0 < x ∧ 0 < y ∧ 0 < z ==> zag (zag (x, y, z)) = (x, y, z)
  #|thm IN_TRIPLE = [P : '?1 -> '?2 -> '?3 -> bool, a : '?1, b : '?2, c : '?3] |- IN (a, b, c) (GSPEC (λ `GEN%PVAR%1` : prod('?1, prod('?2, '?3)), ∃ x : '?1, ∃ y : '?2, ∃ z : '?3, SETSPEC `GEN%PVAR%1` (P x y z) (x, y, z))) <=> P a b c
  #|thm PRIME_SQUARE = |- ∀ n : num, ¬prime (n * n)
  #|thm PRIME_4X = |- ∀ n : num, ¬prime (4 * n)
  #|thm PRIME_XYZ_NONZERO = [x : num, y : num, z : num] |- prime (EXP x 2 + 4 * (y * z)) ==> 0 < x ∧ 0 < y ∧ 0 < z
  #|thm ZAG_INVOLUTION = |- ∀ p : num, prime p ==> involution zag (zset p)
  #|thm TAG_INVOLUTION = |- ∀ a : num, involution tag (zset a)
  #|thm ZAG_LEMMA = [z : num, y : num, x : num] |- zag (x, y, z) = (x, y, z) ==> y = x
  #|thm ZSET_BOUND = [x : num, y : num, z : num, p : num] |- 0 < y ∧ 0 < z ∧ EXP x 2 + 4 * (y * z) = p ==> x <= p ∧ y <= p ∧ z <= p
  #|thm ZSET_FINITE = |- ∀ p : num, prime p ==> FINITE (zset p)
  #|thm SUM_OF_TWO_SQUARES = |- ∀ p k : num, prime p ∧ p = 4 * k + 1 ==> (∃ x y : num, p = EXP x 2 + EXP y 2)
  #|thm PIGEONHOLE_LEMMA = |- ∀ f g : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ∧ (∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ (∀ x : 'A, IN x s ==> IN (g x) t) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ g x = g y ==> x = y) ∧ CARD t < 2 * CARD s ==> (∃ x y : 'A, IN x s ∧ IN y s ∧ f x = g y)
  #|thm PIGEONHOLE_LEMMA_P12 = |- ∀ f g : num -> num, ∀ p : num, ODD p ∧ (∀ x : num, 2 * x < p ==> f x < p) ∧ (∀ x y : num, 2 * x < p ∧ 2 * y < p ∧ f x = f y ==> x = y) ∧ (∀ x : num, 2 * x < p ==> g x < p) ∧ (∀ x y : num, 2 * x < p ∧ 2 * y < p ∧ g x = g y ==> x = y) ==> (∃ x y : num, 2 * x < p ∧ 2 * y < p ∧ f x = g y)
  #|thm SQUAREMOD_INJ_LEMMA = [m : num, n : num] |- ∀ p x d : num, prime p ∧ 2 * (x + d) < p ∧ (x + d) * (x + d) + m * p = x * x + n * p ==> d = 0
  #|thm SQUAREMOD_INJ = [a : num] |- ∀ p : num, prime p ==> (∀ x : num, 2 * x < p ==> MOD (EXP x 2 + a) p < p) ∧ (∀ x y : num, 2 * x < p ∧ 2 * y < p ∧ MOD (EXP x 2 + a) p = MOD (EXP y 2 + a) p ==> x = y)
  #|thm REFLECT_INJ = [p : num, f : num -> num] |- (∀ x : num, 2 * x < p ==> f x < p) ∧ (∀ x y : num, 2 * x < p ∧ 2 * y < p ∧ f x = f y ==> x = y) ==> (∀ x : num, 2 * x < p ==> p - 1 - f x < p) ∧ (∀ x y : num, 2 * x < p ∧ 2 * y < p ∧ p - 1 - f x = p - 1 - f y ==> x = y)
  #|thm LAGRANGE_LEMMA_ODD = |- ∀ a p : num, prime p ∧ ODD p ==> (∃ n x y : num, 2 * x < p ∧ 2 * y < p ∧ n * p = EXP x 2 + (EXP y 2 + (a + 1)))
  #|thm LAGRANGE_LEMMA = |- ∀ a p : num, prime p ==> (∃ n x y : num, 2 * x <= p ∧ 2 * y <= p ∧ n * p = EXP x 2 + (EXP y 2 + a))
  #|thm REAL_INTEGER_CLOSURES = |- (∀ n : num, ∃ p : num, real_abs (real_of_num n) = real_of_num p) ∧ (∀ x y : real, (∃ m : num, real_abs x = real_of_num m) ∧ (∃ n : num, real_abs y = real_of_num n) ==> (∃ p : num, real_abs (real_add x y) = real_of_num p)) ∧ (∀ x y : real, (∃ m : num, real_abs x = real_of_num m) ∧ (∃ n : num, real_abs y = real_of_num n) ==> (∃ p : num, real_abs (real_sub x y) = real_of_num p)) ∧ (∀ x y : real, (∃ m : num, real_abs x = real_of_num m) ∧ (∃ n : num, real_abs y = real_of_num n) ==> (∃ p : num, real_abs (real_mul x y) = real_of_num p)) ∧ (∀ x : real, ∀ r : num, (∃ n : num, real_abs x = real_of_num n) ==> (∃ p : num, real_abs (real_pow x r) = real_of_num p)) ∧ (∀ x : real, (∃ n : num, real_abs x = real_of_num n) ==> (∃ p : num, real_abs (real_neg x) = real_of_num p)) ∧ (∀ x : real, (∃ n : num, real_abs x = real_of_num n) ==> (∃ p : num, real_abs (real_abs x) = real_of_num p))
  #|thm REAL_NUM_ROUND = |- ∀ x : real, real_le (real_of_num 0) x ==> (∃ n : num, real_le (real_abs (real_sub x (real_of_num n))) (real_div (real_of_num 1) (real_of_num 2)))
  #|thm REAL_POS_ABS_MIDDLE = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ real_abs (real_sub x (real_of_num n)) = real_div (real_of_num 1) (real_of_num 2) ==> x = real_add (real_of_num (n - 1)) (real_div (real_of_num 1) (real_of_num 2)) ∨ x = real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))
  #|thm REAL_RAT_ABS_MIDDLE = |- ∀ m n p : num, real_abs (real_sub (real_div (real_of_num m) (real_of_num p)) (real_of_num n)) = real_div (real_of_num 1) (real_of_num 2) ==> real_div (real_of_num m) (real_of_num p) = real_add (real_of_num (n - 1)) (real_div (real_of_num 1) (real_of_num 2)) ∨ real_div (real_of_num m) (real_of_num p) = real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))
  #|thm AUBREY_LEMMA_4 = [N : num] |- ∀ m n p q r : num, ¬(m = 0) ∧ ¬(m = 1) ∧ real_add (real_pow (real_div (real_of_num n) (real_of_num m)) 2) (real_add (real_pow (real_div (real_of_num p) (real_of_num m)) 2) (real_add (real_pow (real_div (real_of_num q) (real_of_num m)) 2) (real_pow (real_div (real_of_num r) (real_of_num m)) 2))) = real_of_num N ==> (∃ m' n' p' q' r' : num, ¬(m' = 0) ∧ m' < m ∧ real_add (real_pow (real_div (real_of_num n') (real_of_num m')) 2) (real_add (real_pow (real_div (real_of_num p') (real_of_num m')) 2) (real_add (real_pow (real_div (real_of_num q') (real_of_num m')) 2) (real_pow (real_div (real_of_num r') (real_of_num m')) 2))) = real_of_num N)
  #|thm AUBREY_THM_4 = [N : num] |- (∃ q : num, ¬(q = 0) ∧ (∃ a b c d : num, real_add (real_pow (real_div (real_of_num a) (real_of_num q)) 2) (real_add (real_pow (real_div (real_of_num b) (real_of_num q)) 2) (real_add (real_pow (real_div (real_of_num c) (real_of_num q)) 2) (real_pow (real_div (real_of_num d) (real_of_num q)) 2))) = real_of_num N)) ==> (∃ a b c d : num, real_add (real_pow (real_of_num a) 2) (real_add (real_pow (real_of_num b) 2) (real_add (real_pow (real_of_num c) 2) (real_pow (real_of_num d) 2))) = real_of_num N)
  #|thm LAGRANGE_IDENTITY = [w1 : real, z2 : real, x1 : real, y2 : real, y1 : real, x2 : real, z1 : real, w2 : real] |- real_mul (real_add (real_pow w1 2) (real_add (real_pow x1 2) (real_add (real_pow y1 2) (real_pow z1 2)))) (real_add (real_pow w2 2) (real_add (real_pow x2 2) (real_add (real_pow y2 2) (real_pow z2 2)))) = real_add (real_pow (real_sub (real_sub (real_sub (real_mul w1 w2) (real_mul x1 x2)) (real_mul y1 y2)) (real_mul z1 z2)) 2) (real_add (real_pow (real_add (real_mul w1 x2) (real_add (real_mul x1 w2) (real_sub (real_mul y1 z2) (real_mul z1 y2)))) 2) (real_add (real_pow (real_add (real_sub (real_mul w1 y2) (real_mul x1 z2)) (real_add (real_mul y1 w2) (real_mul z1 x2))) 2) (real_pow (real_add (real_mul w1 z2) (real_add (real_sub (real_mul x1 y2) (real_mul y1 x2)) (real_mul z1 w2))) 2)))
  #|thm LAGRANGE_REAL_NUM = |- ∀ n : num, ∃ w x y z : num, real_of_num n = real_add (real_pow (real_of_num w) 2) (real_add (real_pow (real_of_num x) 2) (real_add (real_pow (real_of_num y) 2) (real_pow (real_of_num z) 2)))
  #|thm LAGRANGE_NUM = |- ∀ n : num, ∃ w x y z : num, n = EXP w 2 + (EXP x 2 + (EXP y 2 + EXP z 2))
  #|thm LAGRANGE_INT = |- ∀ a : int, int_le (int_of_num 0) a <=> (∃ w x y z : int, a = int_add (int_pow w 2) (int_add (int_pow x 2) (int_add (int_pow y 2) (int_pow z 2))))
  #|
  #|state pair_def involution
  #|state pair_def zset
  #|state pair_def zag
  #|state pair_def tag

///|
fn init {
  @theory.register_interface("100/four_squares", theory_interface)
}
