// Checked-in human-readable theory interface for Jordan/real_ext.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/real_ext`.

///|
pub let theory_interface : String =
  #|theory "Jordan/real_ext"
  #|
  #|thm REAL_MUL_LTIMES = |- ∀ x a b : real, real_mul x a = real_mul x b ==> ¬(x = real_of_num 0) ==> a = b
  #|thm REAL_MUL_RTIMES = |- ∀ x a b : real, real_mul a x = real_mul b x ==> ¬(x = real_of_num 0) ==> a = b
  #|thm REAL_PROP_EQ_LMUL = |- ∀ x a b : real, real_mul x a = real_mul x b ==> ¬(x = real_of_num 0) ==> a = b
  #|thm REAL_PROP_EQ_RMUL = |- ∀ x a b : real, real_mul a x = real_mul b x ==> ¬(x = real_of_num 0) ==> a = b
  #|thm REAL_PROP_EQ_LMUL_' = |- ∀ x y z : real, real_mul x y = real_mul x z <=> x = real_of_num 0 ∨ y = z
  #|thm REAL_PROP_EQ_RMUL_' = |- ∀ x y z : real, real_mul x y = real_mul x z <=> x = real_of_num 0 ∨ y = z
  #|thm REAL_PROP_EQ_SQRT = |- ∀ x y : real, sqrt x = sqrt y <=> x = y
  #|thm REAL_MK_LE_SQUARE = |- ∀ x : real, real_le (real_of_num 0) (real_pow x 2)
  #|thm REAL_MUL_LTIMES_LE = |- ∀ x a b : real, real_le (real_mul x a) (real_mul x b) ==> real_lt (real_of_num 0) x ==> real_le a b
  #|thm REAL_MUL_RTIMES_LE = |- ∀ x a b : real, real_le (real_mul a x) (real_mul b x) ==> real_lt (real_of_num 0) x ==> real_le a b
  #|thm REAL_PROP_LE_LCANCEL = |- ∀ x a b : real, real_le (real_mul x a) (real_mul x b) ==> real_lt (real_of_num 0) x ==> real_le a b
  #|thm REAL_PROP_LE_RCANCEL = |- ∀ x a b : real, real_le (real_mul a x) (real_mul b x) ==> real_lt (real_of_num 0) x ==> real_le a b
  #|thm REAL_PROP_LE_LMUL = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le y z ==> real_le (real_mul x y) (real_mul x z)
  #|thm REAL_PROP_LE_RMUL = |- ∀ x y z : real, real_le x y ∧ real_le (real_of_num 0) z ==> real_le (real_mul x z) (real_mul y z)
  #|thm REAL_PROP_LE_LRMUL = |- ∀ w x y z : real, real_le (real_of_num 0) w ∧ real_le w x ∧ real_le (real_of_num 0) y ∧ real_le y z ==> real_le (real_mul w y) (real_mul x z)
  #|thm REAL_PROP_LE_POW = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x y ==> real_le (real_pow x n) (real_pow y n)
  #|thm REAL_PROP_LE_SQRT = |- ∀ x y : real, real_le (sqrt x) (sqrt y) <=> real_le x y
  #|thm REAL_MK_LT_SQUARE = |- ∀ x : real, real_lt (real_of_num 0) (real_mul x x) <=> ¬(x = real_of_num 0)
  #|thm REAL_PROP_LT_LCANCEL = |- ∀ x y z : real, real_lt (real_of_num 0) x ∧ real_lt (real_mul x y) (real_mul x z) ==> real_lt y z
  #|thm REAL_PROP_LT_RCANCEL = |- ∀ x y z : real, real_lt (real_of_num 0) z ∧ real_lt (real_mul x z) (real_mul y z) ==> real_lt x y
  #|thm REAL_PROP_LT_LMUL = |- ∀ x y z : real, real_lt (real_of_num 0) x ∧ real_lt y z ==> real_lt (real_mul x y) (real_mul x z)
  #|thm REAL_PROP_LT_RMUL = |- ∀ x y z : real, real_lt x y ∧ real_lt (real_of_num 0) z ==> real_lt (real_mul x z) (real_mul y z)
  #|thm REAL_PROP_LT_LRMUL = |- ∀ w x y z : real, real_le (real_of_num 0) w ∧ real_lt w x ∧ real_le (real_of_num 0) y ∧ real_lt y z ==> real_lt (real_mul w y) (real_mul x z)
  #|thm REAL_PROP_LT_SQRT = |- ∀ x y : real, real_lt (sqrt x) (sqrt y) <=> real_lt x y
  #|thm REAL_MK_NN_SQUARE = |- ∀ x : real, real_le (real_of_num 0) (real_mul x x)
  #|thm REAL_MK_NN_ABS = |- ∀ x : real, real_le (real_of_num 0) (real_abs x)
  #|thm REAL_PROP_NN_POS = |- ∀ x y : real, real_lt x y ==> real_le x y
  #|thm REAL_PROP_NN_ADD2 = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> real_le (real_of_num 0) (real_add x y)
  #|thm REAL_PROP_NN_DOUBLE = |- ∀ x : real, real_le (real_of_num 0) (real_add x x) <=> real_le (real_of_num 0) x
  #|thm REAL_PROP_NN_RCANCEL = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_le (real_of_num 0) (real_mul y x) ==> real_le (real_of_num 0) y
  #|thm REAL_PROP_NN_LCANCEL = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_le (real_of_num 0) (real_mul x y) ==> real_le (real_of_num 0) y
  #|thm REAL_PROP_NN_MUL2 = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> real_le (real_of_num 0) (real_mul x y)
  #|thm REAL_PROP_NN_POW = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (real_pow x n)
  #|thm REAL_PROP_NN_SQUARE = |- ∀ x : real, real_le (real_of_num 0) (real_pow x 2)
  #|thm REAL_PROP_NN_SQRT = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (sqrt x)
  #|thm REAL_PROP_NN_INV = |- ∀ x : real, real_le (real_of_num 0) (real_inv x) <=> real_le (real_of_num 0) x
  #|thm REAL_PROP_NN_SIN = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x pi ==> real_le (real_of_num 0) (sin x)
  #|thm REAL_PROP_NN_ATN = [x : real] |- real_le (real_of_num 0) (atn x) <=> real_le (real_of_num 0) x
  #|thm REAL_MK_POS_ABS = |- ∀ x : real, ¬(x = real_of_num 0) <=> real_lt (real_of_num 0) (real_abs x)
  #|thm REAL_MK_POS_EXP = |- ∀ x : real, real_lt (real_of_num 0) (exp x)
  #|thm REAL_MK_POS_LN = |- ∀ x : real, real_lt (real_of_num 1) x ==> real_lt (real_of_num 0) (ln x)
  #|thm REAL_MK_POS_PI = |- real_lt (real_of_num 0) pi
  #|thm REAL_PROP_POS_ADD2 = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> real_lt (real_of_num 0) (real_add x y)
  #|thm REAL_PROP_POS_LADD = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> real_lt (real_of_num 0) (real_add x y)
  #|thm REAL_PROP_POS_RADD = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> real_lt (real_of_num 0) (real_add x y)
  #|thm REAL_PROP_POS_LMUL = |- ∀ x y : real, real_lt (real_of_num 0) x ==> (real_lt (real_of_num 0) (real_mul x y) <=> real_lt (real_of_num 0) y)
  #|thm REAL_PROP_POS_RMUL = |- ∀ x y : real, real_lt (real_of_num 0) y ==> (real_lt (real_of_num 0) (real_mul x y) <=> real_lt (real_of_num 0) x)
  #|thm REAL_PROP_POS_MUL2 = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> real_lt (real_of_num 0) (real_mul x y)
  #|thm REAL_PROP_POS_SQRT = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (sqrt x)
  #|thm REAL_PROP_POS_POW = |- ∀ x : real, ∀ n : num, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (real_pow x n)
  #|thm REAL_PROP_POS_INV = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (real_inv x)
  #|thm REAL_PROP_POS_SIN = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x pi ==> real_lt (real_of_num 0) (sin x)
  #|thm REAL_PROP_POS_TAN = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (tan x)
  #|thm REAL_PROP_POS_ATN = [x : real] |- real_lt (real_of_num 0) (atn x) <=> real_lt (real_of_num 0) x
  #|thm REAL_MK_NZ_POS = |- ∀ x : real, real_lt (real_of_num 0) x ==> ¬(x = real_of_num 0)
  #|thm REAL_MK_NZ_EXP = |- ∀ x : real, ¬(exp x = real_of_num 0)
  #|thm REAL_PROP_NZ_ABS = |- ∀ x : real, ¬(x = real_of_num 0) ==> ¬(real_abs x = real_of_num 0)
  #|thm REAL_PROP_NZ_POW = |- ∀ x : real, ∀ n : num, ¬(x = real_of_num 0) ==> ¬(real_pow x n = real_of_num 0)
  #|thm REAL_PROP_NZ_INV = |- ∀ x : real, ¬(x = real_of_num 0) ==> ¬(real_inv x = real_of_num 0)
  #|thm REAL_PROP_ZERO_ABS = |- ∀ x : real, real_abs x = real_of_num 0 <=> x = real_of_num 0
  #|thm `REAL_PROP_ZERO_NEG#v1` = |- ∀ x : real, real_neg x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_PROP_ZERO_INV = |- ∀ x : real, real_inv x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_PROP_ZERO_NEG = |- ∀ x : real, real_neg x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_PROP_ZERO_SUMSQ = |- ∀ x y : real, real_add (real_mul x x) (real_mul y y) = real_of_num 0 <=> x = real_of_num 0 ∧ y = real_of_num 0
  #|thm REAL_PROP_ZERO_POW = |- ∀ x : real, ∀ n : num, real_pow x n = real_of_num 0 <=> x = real_of_num 0 ∧ ¬(n = 0)
  #|thm REAL_PROP_ZERO_SQRT = |- ∀ x : real, sqrt x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_SV_LADD_0 = |- ∀ x : real, real_add (real_of_num 0) x = x
  #|thm REAL_SV_INV_0 = |- real_inv (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_RMUL_0 = |- ∀ x : real, real_mul x (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_LMUL_0 = |- ∀ x : real, real_mul (real_of_num 0) x = real_of_num 0
  #|thm REAL_SV_NEG_0 = |- real_neg (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_ABS_0 = |- real_abs (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_EXP_0 = |- exp (real_of_num 0) = real_of_num 1
  #|thm REAL_SV_LN_1 = |- ln (real_of_num 1) = real_of_num 0
  #|thm REAL_SV_SQRT_0 = |- sqrt (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_TAN_0 = |- tan (real_of_num 0) = real_of_num 0
  #|thm REAL_SV_TAN_PI = |- tan pi = real_of_num 0

///|
fn init {
  @theory.register_interface("Jordan/real_ext", theory_interface)
}
