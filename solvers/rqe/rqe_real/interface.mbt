// Checked-in human-readable theory interface for Rqe/rqe_real.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/rqe_real`.

///|
pub let theory_interface : String =
  #|theory "Rqe/rqe_real"
  #|
  #|thm REAL_DENSE = |- ∀ x y : real, real_lt x y ==> (∃ z : real, real_lt x z ∧ real_lt z y)
  #|thm REAL_LT_EXISTS = |- ∀ x : real, ∃ y : real, real_lt x y
  #|thm REAL_GT_EXISTS = |- ∀ x : real, ∃ y : real, real_lt y x
  #|thm REAL_DIV_DISTRIB_L = |- ∀ x y z : real, real_div x (real_mul y z) = real_mul (real_div x y) (real_div (real_of_num 1) z)
  #|thm REAL_DIV_DISTRIB_R = |- ∀ x y z : real, real_div x (real_mul y z) = real_mul (real_div (real_of_num 1) y) (real_div x z)
  #|thm REAL_DIV_DISTRIB_2 = [w : real] |- ∀ x y z : real, real_div (real_mul x w) (real_mul y z) = real_mul (real_div x y) (real_div w z)
  #|thm REAL_DIV_ADD_DISTRIB = |- ∀ x y z : real, real_div (real_add x y) z = real_add (real_div x z) (real_div y z)
  #|thm DIV_ID = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_div x x = real_of_num 1
  #|thm POS_POW = [k : num] |- ∀ c x : real, real_lt (real_of_num 0) c ∧ real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (real_mul c (real_pow x k))
  #|thm POS_NAT_POW = [k : num] |- ∀ c : real, ∀ n : num, 0 < n ∧ real_lt (real_of_num 0) c ==> real_lt (real_of_num 0) (real_mul c (real_pow (real_of_num n) k))
  #|thm REAL_NUM_LE_0 = |- ∀ n : num, real_le (real_of_num 0) (real_of_num n)
  #|thm REAL_ARCH_SIMPLE_LT = |- ∀ x : real, ∃ n : num, real_lt x (real_of_num n)
  #|thm BINOMIAL_LEMMA_LT = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (∀ n : num, 0 < n ==> real_le (real_add (real_pow x n) (real_pow y n)) (real_pow (real_add x y) n))
  #|thm BINOMIAL_LEMMA = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> (∀ n : num, 0 < n ==> real_le (real_add (real_pow x n) (real_pow y n)) (real_pow (real_add x y) n))
  #|thm NEG_ABS = |- ∀ x : real, real_le (real_neg (real_abs x)) (real_of_num 0)
  #|thm REAL_MUL_LT = |- ∀ x y : real, real_lt (real_mul x y) (real_of_num 0) <=> real_lt x (real_of_num 0) ∧ real_lt (real_of_num 0) y ∨ real_lt (real_of_num 0) x ∧ real_lt y (real_of_num 0)
  #|thm REAL_MUL_GT = |- ∀ x y : real, real_lt (real_of_num 0) (real_mul x y) <=> real_lt x (real_of_num 0) ∧ real_lt y (real_of_num 0) ∨ real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y
  #|thm REAL_DIV_INV = |- ∀ y z : real, real_lt (real_of_num 0) y ∧ real_lt y z ==> real_lt (real_div (real_of_num 1) z) (real_div (real_of_num 1) y)
  #|thm REAL_DIV_DENOM_LT = |- ∀ x y z : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ∧ real_lt y z ==> real_lt (real_div x z) (real_div x y)
  #|thm REAL_DIV_DENOM_LE = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_lt (real_of_num 0) y ∧ real_le y z ==> real_le (real_div x z) (real_div x y)
  #|thm REAL_NEG_DIV = |- ∀ x y : real, real_div (real_neg x) (real_neg y) = real_div x y
  #|thm REAL_GT_IMP_NZ = |- ∀ x : real, real_lt x (real_of_num 0) ==> ¬(x = real_of_num 0)
  #|thm REAL_NEG_NZ = |- ∀ x : real, real_lt x (real_of_num 0) ==> ¬(x = real_of_num 0)
  #|thm PARITY_POW_LT = |- ∀ a : real, ∀ n : num, real_lt a (real_of_num 0) ==> (EVEN n ==> real_gt (real_pow a n) (real_of_num 0)) ∧ (ODD n ==> real_lt (real_pow a n) (real_of_num 0))
  #|thm EVEN_ODD_POW = |- ∀ a : real, ∀ n : num, `<>` a (real_of_num 0) ==> (EVEN n ==> real_gt (real_pow a n) (real_of_num 0)) ∧ (ODD n ==> real_lt a (real_of_num 0) ==> real_lt (real_pow a n) (real_of_num 0)) ∧ (ODD n ==> real_gt a (real_of_num 0) ==> real_gt (real_pow a n) (real_of_num 0))

///|
fn init {
  @theory.register_interface("Rqe/rqe_real", theory_interface)
}
