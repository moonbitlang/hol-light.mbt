// Checked-in human-readable theory interface for Jordan/float.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/float`.

///|
pub let theory_interface : String =
  #|theory "Jordan/float"
  #|
  #|const twopow : int -> real
  #|const float : int -> int -> real
  #|const interval : real -> real -> real -> bool
  #|const ssqrt : real -> real
  #|
  #|def twopow = (λ _v1 : int, COND (∃ n : num, _v1 = int_of_num n) (real_pow (real_of_num 2) (nabs _v1)) (real_inv (real_pow (real_of_num 2) (nabs _v1))))
  #|def float = (λ _v1 _v2 : int, real_mul (real_of_int _v1) (twopow _v2))
  #|def interval = (λ _v1 _v2 _v3 : real, real_le (real_abs (real_sub _v1 _v2)) _v3)
  #|def ssqrt = (λ _v1 : real, COND (real_lt _v1 (real_of_num 0)) (real_of_num 0) (sqrt _v1))
  #|
  #|thm twopow = |- ∀ x : int, twopow x = COND (∃ n : num, x = int_of_num n) (real_pow (real_of_num 2) (nabs x)) (real_inv (real_pow (real_of_num 2) (nabs x)))
  #|thm float = |- ∀ x n : int, float x n = real_mul (real_of_int x) (twopow n)
  #|thm interval = |- ∀ x f eps : real, interval x f eps <=> real_le (real_abs (real_sub x f)) eps
  #|thm TWOPOW_POS = |- ∀ n : num, twopow (int_of_num n) = real_pow (real_of_num 2) n
  #|thm TWOPOW_NEG = |- ∀ n : num, twopow (int_neg (int_of_num n)) = real_inv (real_pow (real_of_num 2) n)
  #|thm TWOPOW_INV = |- ∀ a : int, twopow (int_neg a) = real_inv (twopow a)
  #|thm INT_REP3 = |- ∀ a : int, ∃ n : num, a = int_of_num n ∨ a = int_neg (int_of_num (n + 1))
  #|thm REAL_EQ_INV = |- ∀ x y : real, x = y <=> real_inv x = real_inv y
  #|thm TWOPOW_ADD_1 = |- ∀ a : int, twopow (int_add a (int_of_num 1)) = real_mul (twopow a) (twopow (int_of_num 1))
  #|thm REAL_INV2 = |- real_mul (real_inv (real_of_num 2)) (real_of_num 2) = real_of_num 1 ∧ real_mul (real_of_num 2) (real_inv (real_of_num 2)) = real_of_num 1
  #|thm TWOPOW_0 = |- twopow (int_of_num 0) = real_of_num 1
  #|thm TWOPOW_SUB_NUM = |- ∀ m n : num, twopow (int_sub (int_of_num m) (int_of_num n)) = real_mul (twopow (int_of_num m)) (twopow (int_neg (int_of_num n)))
  #|thm TWOPOW_ADD_NUM = |- ∀ m n : num, twopow (int_add (int_of_num m) (int_of_num n)) = real_mul (twopow (int_of_num m)) (twopow (int_of_num n))
  #|thm TWOPOW_ADD_INT = |- ∀ a b : int, twopow (int_add a b) = real_mul (twopow a) (twopow b)
  #|thm TWOPOW_ABS = |- ∀ a : int, real_abs (twopow a) = twopow a
  #|thm REAL_POW_POW = |- ∀ x : real, ∀ m n : num, real_pow (real_pow x m) n = real_pow x (m * n)
  #|thm INT_POW_POW = |- ∀ x : int, ∀ m n : num, int_pow (int_pow x m) n = int_pow x (m * n)
  #|thm TWOPOW_POW = |- ∀ a : int, ∀ n : num, real_pow (twopow a) n = twopow (int_mul a (int_of_num n))
  #|thm FLOAT_NEG = |- ∀ a m : int, real_neg (float a m) = float (int_neg a) m
  #|thm FLOAT_MUL = |- ∀ a b m n : int, real_mul (float a m) (float b n) = float (int_mul a b) (int_add m n)
  #|thm FLOAT_ADD = |- ∀ a b : int, ∀ c : num, ∀ m : int, real_add (float a (int_add m (int_of_num c))) (float b m) = float (int_add (int_mul (int_of_num (EXP 2 c)) a) b) m
  #|thm FLOAT_ADD_EQ = |- ∀ a b m : int, real_add (float a m) (float b m) = float (int_add a b) m
  #|thm FLOAT_ADD_NP = |- ∀ a b : int, ∀ m n : num, real_add (float b (int_neg (int_of_num n))) (float a (int_of_num m)) = real_add (float a (int_of_num m)) (float b (int_neg (int_of_num n)))
  #|thm FLOAT_ADD_PN = |- ∀ a b : int, ∀ m n : num, real_add (float a (int_of_num m)) (float b (int_neg (int_of_num n))) = float (int_add (int_mul (int_of_num (EXP 2 (m + n))) a) b) (int_neg (int_of_num n))
  #|thm FLOAT_ADD_PP = |- ∀ a b : int, ∀ m n : num, n <= m ==> real_add (float a (int_of_num m)) (float b (int_of_num n)) = float (int_add (int_mul (int_of_num (EXP 2 (m - n))) a) b) (int_of_num n)
  #|thm FLOAT_ADD_PPv2 = |- ∀ a b : int, ∀ m n : num, m < n ==> real_add (float a (int_of_num m)) (float b (int_of_num n)) = float (int_add (int_mul (int_of_num (EXP 2 (n - m))) b) a) (int_of_num m)
  #|thm FLOAT_ADD_NN = |- ∀ a b : int, ∀ m n : num, n <= m ==> real_add (float a (int_neg (int_of_num m))) (float b (int_neg (int_of_num n))) = float (int_add (int_mul (int_of_num (EXP 2 (m - n))) b) a) (int_neg (int_of_num m))
  #|thm FLOAT_ADD_NNv2 = |- ∀ a b : int, ∀ m n : num, m < n ==> real_add (float a (int_neg (int_of_num m))) (float b (int_neg (int_of_num n))) = float (int_add (int_mul (int_of_num (EXP 2 (n - m))) a) b) (int_neg (int_of_num n))
  #|thm FLOAT_SUB = |- ∀ a b n m : int, real_sub (float a n) (float b m) = real_add (float a n) (float (int_neg b) m)
  #|thm FLOAT_ABS = |- ∀ a n : int, real_abs (float a n) = float (int_abs a) n
  #|thm FLOAT_POW = |- ∀ a n : int, ∀ m : num, real_pow (float a n) m = float (int_pow a m) (int_mul n (int_of_num m))
  #|thm INT_SUB = |- ∀ a b : int, int_sub a b = int_add a (int_neg b)
  #|thm INT_ABS_NUM = |- ∀ n : num, int_abs (int_of_num n) = int_of_num n
  #|thm INT_ABS_NEG_NUM = |- ∀ n : num, int_abs (int_neg (int_of_num n)) = int_of_num n
  #|thm INT_ADD_NEG_NUM = |- ∀ x y : num, int_add (int_neg (int_of_num x)) (int_of_num y) = int_add (int_of_num y) (int_neg (int_of_num x))
  #|thm INT_POW_MUL = |- ∀ x y : int, ∀ n : num, int_pow (int_mul x y) n = int_mul (int_pow x n) (int_pow y n)
  #|thm INT_POW_NEG1 = |- ∀ x n : num, int_pow (int_neg (int_of_num x)) n = int_mul (int_pow (int_neg (int_of_num 1)) n) (int_pow (int_of_num x) n)
  #|thm INT_POW_EVEN_NEG1 = |- ∀ x n : num, int_pow (int_neg (int_of_num x)) (NUMERAL (BIT0 n)) = int_pow (int_of_num x) (NUMERAL (BIT0 n))
  #|thm INT_POW_ODD_NEG1 = |- ∀ x n : num, int_pow (int_neg (int_of_num x)) (NUMERAL (BIT1 n)) = int_neg (int_pow (int_of_num x) (NUMERAL (BIT1 n)))
  #|thm INT_ADD_NEG = |- ∀ x y : num, x < y ==> int_add (int_of_num x) (int_neg (int_of_num y)) = int_neg (int_of_num (y - x))
  #|thm INT_ADD_NEGv2 = |- ∀ x y : num, y <= x ==> int_add (int_of_num x) (int_neg (int_of_num y)) = int_of_num (x - y)
  #|thm REAL_ADD_LE_SUBST_RHS = |- ∀ a b c : real, ∀ P : real -> real, real_le a (P b) ∧ (∀ x : real, P x = real_add x (P (real_of_num 0))) ∧ real_le b c ==> real_le a (P c)
  #|thm REAL_ADD_LE_SUBST_LHS = |- ∀ a b c : real, ∀ P : real -> real, real_le (P a) b ∧ (∀ x : real, P x = real_add x (P (real_of_num 0))) ∧ real_le c a ==> real_le (P c) b
  #|thm INTERVAL_ADD = |- ∀ x f ex y g ey : real, interval x f ex ∧ interval y g ey ==> interval (real_add x y) (real_add f g) (real_add ex ey)
  #|thm INTERVAL_NEG = |- ∀ x f ex : real, interval x f ex <=> interval (real_neg x) (real_neg f) ex
  #|thm INTERVAL_NEG2 = |- ∀ x f ex : real, interval (real_neg x) f ex <=> interval x (real_neg f) ex
  #|thm INTERVAL_SUB = |- ∀ x f ex y g ey : real, interval x f ex ∧ interval y g ey ==> interval (real_sub x y) (real_sub f g) (real_add ex ey)
  #|thm REAL_PROP_LE_LABS = |- ∀ x y z : real, real_le y z ==> real_le (real_mul (real_abs x) y) (real_mul (real_abs x) z)
  #|thm REAL_PROP_LE_RABS = |- ∀ x y z : real, real_le y z ==> real_le (real_mul y (real_abs x)) (real_mul z (real_abs x))
  #|thm REAL_LE_ABS_MUL = |- ∀ x y z w : real, real_le x y ∧ real_le (real_abs z) w ==> real_le (real_mul x w) (real_mul y w)
  #|thm INTERVAL_MUL = |- ∀ x f ex y g ey : real, interval x f ex ∧ interval y g ey ==> interval (real_mul x y) (real_mul f g) (real_add (real_mul (real_abs f) ey) (real_add (real_mul ex (real_abs g)) (real_mul ex ey)))
  #|thm INTERVAL_NUM = |- ∀ n : num, interval (real_of_num n) (float (int_of_num n) (int_of_num 0)) (float (int_of_num 0) (int_of_num 0))
  #|thm INTERVAL_CENTER = |- ∀ x f ex g : real, interval x f ex ==> interval x g (real_add (real_abs (real_sub f g)) ex)
  #|thm INTERVAL_WIDTH = |- ∀ x f ex ex' : real, real_le ex ex' ==> interval x f ex ==> interval x f ex'
  #|thm INTERVAL_MAX = |- ∀ x f ex : real, interval x f ex ==> real_le x (real_add f ex)
  #|thm INTERVAL_MIN = |- ∀ x f ex : real, interval x f ex ==> real_le (real_sub f ex) x
  #|thm INTERVAL_ABS_MIN = |- ∀ x f ex : real, interval x f ex ==> real_le (real_sub (real_abs f) ex) (real_abs x)
  #|thm INTERVAL_ABS_MAX = |- ∀ x f ex : real, interval x f ex ==> real_le (real_abs x) (real_add (real_abs f) ex)
  #|thm REAL_RINV_2 = |- real_mul (real_of_num 2) (real_inv (real_of_num 2)) = real_of_num 1
  #|thm INTERVAL_MK = |- LET (λ half : real, LET_END (∀ x xmin xmax : real, real_le xmin x ∧ real_le x xmax ==> interval x (real_mul (real_add xmin xmax) half) (real_mul (real_sub xmax xmin) half))) (float (int_of_num 1) (int_neg (int_of_num 1)))
  #|thm INTERVAL_EPS_POS = |- ∀ x f ex : real, interval x f ex ==> real_le (real_of_num 0) ex
  #|thm INTERVAL_EPS_0 = |- ∀ x f : real, ∀ n : int, interval x f (float (int_of_num 0) n) ==> x = f
  #|thm REAL_EQ_RCANCEL_IMP' = |- ∀ x y z : real, real_mul x z = real_mul y z ==> ¬(z = real_of_num 0) ==> x = y
  #|thm REAL_MK_POS_ABS_' = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_lt (real_of_num 0) (real_abs x)
  #|thm INTERVAL_DIV = |- ∀ x f ex y g ey h ez : real, interval x f ex ∧ interval y g ey ∧ real_lt ey (real_abs g) ∧ real_le (real_add ex (real_add (real_abs (real_sub f (real_mul h g))) (real_mul (real_abs h) ey))) (real_mul ez (real_sub (real_abs g) ey)) ==> interval (real_div x y) h ez
  #|thm INTERVAL_ABSV = |- ∀ x f ex : real, interval x f ex ==> interval (real_abs x) (real_abs f) ex
  #|thm ssqrt = |- ∀ x : real, ssqrt x = COND (real_lt x (real_of_num 0)) (real_of_num 0) (sqrt x)
  #|thm REAL_SSQRT_NEG = |- ∀ x : real, real_lt x (real_of_num 0) ==> ssqrt x = real_of_num 0
  #|thm REAL_SSQRT_NN = |- ∀ x : real, real_le (real_of_num 0) x ==> ssqrt x = sqrt x
  #|thm REAL_MK_NN_SSQRT = |- ∀ x : real, real_le (real_of_num 0) (ssqrt x)
  #|thm REAL_SV_SSQRT_0 = |- ∀ x : '?1, ssqrt (real_of_num 0) = real_of_num 0
  #|thm REAL_SSQRT_EQ_0 = |- ∀ x : real, ssqrt x = real_of_num 0 ==> real_le x (real_of_num 0)
  #|thm REAL_SSQRT_MONO = [y : real] |- ∀ x : real, real_le x y ==> real_le (ssqrt x) (ssqrt y)
  #|thm REAL_SSQRT_CHAR = |- ∀ x t : real, real_le (real_of_num 0) t ∧ real_mul t t = x ==> t = ssqrt x
  #|thm REAL_SSQRT_SQUARE = |- ∀ x : real, real_le (real_of_num 0) x ==> real_mul (ssqrt x) (ssqrt x) = x
  #|thm REAL_SSQRT_SQUARE' = |- ∀ x : real, real_le (real_of_num 0) x ==> ssqrt (real_mul x x) = x
  #|thm INTERVAL_SSQRT = |- ∀ x f ex u ey ez v : real, interval x f ex ∧ interval (real_mul u u) f ey ∧ real_le (real_add ex ey) (real_mul ez (real_add v u)) ∧ real_le (real_mul v v) (real_sub f ex) ∧ real_lt (real_of_num 0) u ∧ real_le (real_of_num 0) v ==> interval (ssqrt x) u ez
  #|thm FLOAT_EQ = |- ∀ a b a' b' : int, float a b = float a' b' <=> real_sub (float a b) (float a' b') = real_of_num 0
  #|thm FLOAT_LT = |- ∀ a b a' b' : int, real_lt (float a b) (float a' b') <=> real_lt (real_of_num 0) (real_sub (float a' b') (float a b))
  #|thm FLOAT_LE = |- ∀ a b a' b' : int, real_le (float a b) (float a' b') <=> real_le (real_of_num 0) (real_sub (float a' b') (float a b))
  #|thm TWOPOW_MK_POS = |- ∀ a : int, real_lt (real_of_num 0) (twopow a)
  #|thm TWOPOW_NZ = |- ∀ a : int, ¬(twopow a = real_of_num 0)
  #|thm FLOAT_ZERO = |- ∀ a b : int, float a b = real_of_num 0 <=> a = int_of_num 0
  #|thm INT_ZERO = |- ∀ n : num, int_of_num n = int_of_num 0 <=> n = 0
  #|thm INT_ZERO_NEG = |- ∀ n : num, int_neg (int_of_num n) = int_of_num 0 <=> n = 0
  #|thm FLOAT_NN = |- ∀ a b : int, real_le (real_of_num 0) (float a b) <=> int_le (int_of_num 0) a
  #|thm INT_NN = |- ∀ n : num, int_le (int_of_num 0) (int_of_num n)
  #|thm INT_NN_NEG = |- ∀ n : num, int_le (int_of_num 0) (int_neg (int_of_num n)) <=> n = 0
  #|thm FLOAT_POS = |- ∀ a b : int, real_lt (real_of_num 0) (float a b) <=> int_lt (int_of_num 0) a
  #|thm INT_POS' = |- ∀ n : num, int_lt (int_of_num 0) (int_of_num n) <=> ¬(n = 0)
  #|thm INT_POS_NEG = |- ∀ n : num, int_lt (int_of_num 0) (int_neg (int_of_num n)) <=> F
  #|thm RAT_LEMMA1_SUB = [x1 : real, x2 : real, y1 : real, y2 : real] |- ¬(y1 = real_of_num 0) ∧ ¬(y2 = real_of_num 0) ==> real_sub (real_div x1 y1) (real_div x2 y2) = real_mul (real_sub (real_mul x1 y2) (real_mul x2 y1)) (real_mul (real_inv y1) (real_inv y2))
  #|thm INTERVAL_0 = |- ∀ a f ex : real, interval a f ex <=> real_le (real_of_num 0) (real_sub ex (real_abs (real_sub a f)))
  #|thm ABS_NUM = |- ∀ m n : num, real_abs (real_sub (real_of_num n) (real_of_num m)) = real_of_num (m - n + (n - m))
  #|thm INTERVAL_TO_LESS = |- ∀ a f ex b g ey : real, interval a f ex ∧ interval b g ey ∧ real_lt (real_of_num 0) (real_sub g (real_add ey (real_add ex f))) ==> real_lt a b
  #|thm ABS_TO_INTERVAL = |- ∀ c u k : real, real_le (real_abs (real_sub c u)) k ==> (∀ f g ex ey : real, interval u f ex ∧ interval k g ey ==> interval c f (real_add g (real_add ey ex)))
  #|thm lemma1 = |- ∀ n m p : num, real_le (real_div (real_of_num p) (real_of_num m)) (real_of_num n) <=> real_le (real_div (real_of_num p) (real_of_num m)) (real_div (real_of_num n) (real_of_num 1))
  #|thm lemma2 = |- ∀ n m p : num, real_le (real_of_num p) (real_div (real_of_num n) (real_of_num m)) <=> real_le (real_div (real_of_num p) (real_of_num 1)) (real_div (real_of_num n) (real_of_num m))
  #|thm lemma3 = |- ∀ a b c d : num, 0 < b ∧ 0 < d ∧ a * d <= c * b ==> real_le (real_div (real_of_num a) (real_of_num b)) (real_div (real_of_num c) (real_of_num d))
  #|thm INTERVAL_MINMAX = |- ∀ x f ex : real, real_le (real_sub f ex) x ∧ real_le x (real_add f ex) ==> interval x f ex
  #|thm INTERVAL_OF_TWOPOW = |- ∀ n : int, interval (twopow n) (float (int_of_num 1) n) (float (int_of_num 0) (int_of_num 0))
  #|
  #|state pair_def twopow
  #|state pair_def float
  #|state pair_def interval
  #|state pair_def ssqrt

///|
fn init {
  @theory.register_interface("Jordan/float", theory_interface)
}
