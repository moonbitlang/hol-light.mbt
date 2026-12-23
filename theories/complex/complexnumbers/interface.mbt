// Checked-in human-readable theory interface for Complex/complexnumbers.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/complexnumbers`.

///|
pub let theory_interface : String =
  #|theory "Complex/complexnumbers"
  #|
  #|type complex/0
  #|
  #|const complex : prod(real, real) -> complex
  #|const coords : complex -> prod(real, real)
  #|const Re : complex -> real
  #|const Im : complex -> real
  #|const complex_norm : complex -> real
  #|const ii : complex
  #|const Cx : real -> complex
  #|const complex_neg : complex -> complex
  #|const complex_add : complex -> complex -> complex
  #|const complex_sub : complex -> complex -> complex
  #|const complex_mul : complex -> complex -> complex
  #|const complex_inv : complex -> complex
  #|const complex_div : complex -> complex -> complex
  #|const complex_pow : complex -> num -> complex
  #|const cnj : complex -> complex
  #|
  #|def Re = (λ _v1 : complex, FST (coords _v1))
  #|def Im = (λ _v1 : complex, SND (coords _v1))
  #|def complex_norm = (λ _v1 : complex, sqrt (real_add (real_pow (Re _v1) 2) (real_pow (Im _v1) 2)))
  #|def ii = complex (real_of_num 0, real_of_num 1)
  #|def Cx = (λ _v1 : real, complex (_v1, real_of_num 0))
  #|def complex_neg = (λ _v1 : complex, complex (real_neg (Re _v1), real_neg (Im _v1)))
  #|def complex_add = (λ _v1 _v2 : complex, complex (real_add (Re _v1) (Re _v2), real_add (Im _v1) (Im _v2)))
  #|def complex_sub = (λ _v1 _v2 : complex, complex_add _v1 (complex_neg _v2))
  #|def complex_mul = (λ _v1 _v2 : complex, complex (real_sub (real_mul (Re _v1) (Re _v2)) (real_mul (Im _v1) (Im _v2)), real_add (real_mul (Re _v1) (Im _v2)) (real_mul (Im _v1) (Re _v2))))
  #|def complex_inv = (λ _v1 : complex, complex (real_div (Re _v1) (real_add (real_pow (Re _v1) 2) (real_pow (Im _v1) 2)), real_div (real_neg (Im _v1)) (real_add (real_pow (Re _v1) 2) (real_pow (Im _v1) 2))))
  #|def complex_div = (λ _v1 _v2 : complex, complex_mul _v1 (complex_inv _v2))
  #|def complex_pow = `@` (λ complex_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> complex -> num -> complex, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ x : complex, complex_pow _v1 x 0 = Cx (real_of_num 1)) ∧ (∀ x : complex, ∀ n : num, complex_pow _v1 x (SUC n) = complex_mul x (complex_pow _v1 x n))) (99, 111, 109, 112, 108, 101, 120, 95, 112, 111, 119)
  #|def cnj = (λ _v1 : complex, complex (Re _v1, real_neg (Im _v1)))
  #|
  #|thm complex_tybij_raw = |- (∀ a : complex, complex (coords a) = a) ∧ (∀ r : prod(real, real), T <=> coords (complex r) = r)
  #|thm complex_tybij = |- (∀ a : complex, complex (coords a) = a) ∧ (∀ r : prod(real, real), coords (complex r) = r)
  #|thm RE_DEF = |- ∀ z : complex, Re z = FST (coords z)
  #|thm IM_DEF = |- ∀ z : complex, Im z = SND (coords z)
  #|thm complex_norm = |- ∀ z : complex, complex_norm z = sqrt (real_add (real_pow (Re z) 2) (real_pow (Im z) 2))
  #|thm ii = |- ii = complex (real_of_num 0, real_of_num 1)
  #|thm CX_DEF = |- ∀ a : real, Cx a = complex (a, real_of_num 0)
  #|thm complex_neg = |- ∀ z : complex, complex_neg z = complex (real_neg (Re z), real_neg (Im z))
  #|thm complex_add = |- ∀ w z : complex, complex_add w z = complex (real_add (Re w) (Re z), real_add (Im w) (Im z))
  #|thm complex_sub = |- ∀ w z : complex, complex_sub w z = complex_add w (complex_neg z)
  #|thm complex_mul = |- ∀ w z : complex, complex_mul w z = complex (real_sub (real_mul (Re w) (Re z)) (real_mul (Im w) (Im z)), real_add (real_mul (Re w) (Im z)) (real_mul (Im w) (Re z)))
  #|thm complex_inv = |- ∀ z : complex, complex_inv z = complex (real_div (Re z) (real_add (real_pow (Re z) 2) (real_pow (Im z) 2)), real_div (real_neg (Im z)) (real_add (real_pow (Re z) 2) (real_pow (Im z) 2)))
  #|thm complex_div = |- ∀ w z : complex, complex_div w z = complex_mul w (complex_inv z)
  #|thm complex_pow = [x : complex] |- complex_pow x 0 = Cx (real_of_num 1) ∧ (∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))
  #|thm RE = [y : real, x : real] |- Re (complex (x, y)) = x
  #|thm IM = [x : real, y : real] |- Im (complex (x, y)) = y
  #|thm COMPLEX = [z : complex] |- complex (Re z, Im z) = z
  #|thm COMPLEX_EQ = |- ∀ w z : complex, w = z <=> Re w = Re z ∧ Im w = Im z
  #|thm COMPLEX_ADD_SYM = |- ∀ x y : complex, complex_add x y = complex_add y x
  #|thm COMPLEX_ADD_ASSOC = |- ∀ x y z : complex, complex_add x (complex_add y z) = complex_add (complex_add x y) z
  #|thm COMPLEX_ADD_LID = |- ∀ x : complex, complex_add (Cx (real_of_num 0)) x = x
  #|thm COMPLEX_ADD_LINV = |- ∀ x : complex, complex_add (complex_neg x) x = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_SYM = |- ∀ x y : complex, complex_mul x y = complex_mul y x
  #|thm COMPLEX_MUL_ASSOC = |- ∀ x y z : complex, complex_mul x (complex_mul y z) = complex_mul (complex_mul x y) z
  #|thm COMPLEX_MUL_LID = |- ∀ x : complex, complex_mul (Cx (real_of_num 1)) x = x
  #|thm COMPLEX_ADD_LDISTRIB = |- ∀ x y z : complex, complex_mul x (complex_add y z) = complex_add (complex_mul x y) (complex_mul x z)
  #|thm COMPLEX_ADD_AC = [n : complex, m : complex, p : complex] |- complex_add m n = complex_add n m ∧ complex_add (complex_add m n) p = complex_add m (complex_add n p) ∧ complex_add m (complex_add n p) = complex_add n (complex_add m p)
  #|thm COMPLEX_MUL_AC = [n : complex, m : complex, p : complex] |- complex_mul m n = complex_mul n m ∧ complex_mul (complex_mul m n) p = complex_mul m (complex_mul n p) ∧ complex_mul m (complex_mul n p) = complex_mul n (complex_mul m p)
  #|thm COMPLEX_ADD_RID = |- ∀ x : complex, complex_add x (Cx (real_of_num 0)) = x
  #|thm COMPLEX_MUL_RID = |- ∀ x : complex, complex_mul x (Cx (real_of_num 1)) = x
  #|thm COMPLEX_ADD_RINV = |- ∀ x : complex, complex_add x (complex_neg x) = Cx (real_of_num 0)
  #|thm COMPLEX_ADD_RDISTRIB = |- ∀ x y z : complex, complex_mul (complex_add x y) z = complex_add (complex_mul x z) (complex_mul y z)
  #|thm COMPLEX_EQ_ADD_LCANCEL = |- ∀ x y z : complex, complex_add x y = complex_add x z <=> y = z
  #|thm COMPLEX_EQ_ADD_RCANCEL = |- ∀ x y z : complex, complex_add x z = complex_add y z <=> x = y
  #|thm COMPLEX_MUL_RZERO = |- ∀ x : complex, complex_mul x (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_LZERO = |- ∀ x : complex, complex_mul (Cx (real_of_num 0)) x = Cx (real_of_num 0)
  #|thm COMPLEX_NEG_NEG = |- ∀ x : complex, complex_neg (complex_neg x) = x
  #|thm COMPLEX_MUL_RNEG = |- ∀ x y : complex, complex_mul x (complex_neg y) = complex_neg (complex_mul x y)
  #|thm COMPLEX_MUL_LNEG = |- ∀ x y : complex, complex_mul (complex_neg x) y = complex_neg (complex_mul x y)
  #|thm COMPLEX_NEG_ADD = |- ∀ x y : complex, complex_neg (complex_add x y) = complex_add (complex_neg x) (complex_neg y)
  #|thm COMPLEX_NEG_0 = |- complex_neg (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_EQ_ADD_LCANCEL_0 = |- ∀ x y : complex, complex_add x y = x <=> y = Cx (real_of_num 0)
  #|thm COMPLEX_EQ_ADD_RCANCEL_0 = |- ∀ x y : complex, complex_add x y = y <=> x = Cx (real_of_num 0)
  #|thm COMPLEX_LNEG_UNIQ = |- ∀ x y : complex, complex_add x y = Cx (real_of_num 0) <=> x = complex_neg y
  #|thm COMPLEX_RNEG_UNIQ = |- ∀ x y : complex, complex_add x y = Cx (real_of_num 0) <=> y = complex_neg x
  #|thm COMPLEX_NEG_LMUL = |- ∀ x y : complex, complex_neg (complex_mul x y) = complex_mul (complex_neg x) y
  #|thm COMPLEX_NEG_RMUL = |- ∀ x y : complex, complex_neg (complex_mul x y) = complex_mul x (complex_neg y)
  #|thm COMPLEX_NEG_MUL2 = |- ∀ x y : complex, complex_mul (complex_neg x) (complex_neg y) = complex_mul x y
  #|thm COMPLEX_SUB_ADD = |- ∀ x y : complex, complex_add (complex_sub x y) y = x
  #|thm COMPLEX_SUB_ADD2 = |- ∀ x y : complex, complex_add y (complex_sub x y) = x
  #|thm COMPLEX_SUB_REFL = |- ∀ x : complex, complex_sub x x = Cx (real_of_num 0)
  #|thm COMPLEX_SUB_0 = |- ∀ x y : complex, complex_sub x y = Cx (real_of_num 0) <=> x = y
  #|thm COMPLEX_NEG_EQ_0 = |- ∀ x : complex, complex_neg x = Cx (real_of_num 0) <=> x = Cx (real_of_num 0)
  #|thm COMPLEX_NEG_SUB = |- ∀ x y : complex, complex_neg (complex_sub x y) = complex_sub y x
  #|thm COMPLEX_ADD_SUB = |- ∀ x y : complex, complex_sub (complex_add x y) x = y
  #|thm COMPLEX_NEG_EQ = |- ∀ x y : complex, complex_neg x = y <=> x = complex_neg y
  #|thm COMPLEX_NEG_MINUS1 = |- ∀ x : complex, complex_neg x = complex_mul (complex_neg (Cx (real_of_num 1))) x
  #|thm COMPLEX_SUB_SUB = |- ∀ x y : complex, complex_sub (complex_sub x y) x = complex_neg y
  #|thm COMPLEX_ADD2_SUB2 = |- ∀ a b c d : complex, complex_sub (complex_add a b) (complex_add c d) = complex_add (complex_sub a c) (complex_sub b d)
  #|thm COMPLEX_SUB_LZERO = |- ∀ x : complex, complex_sub (Cx (real_of_num 0)) x = complex_neg x
  #|thm COMPLEX_SUB_RZERO = |- ∀ x : complex, complex_sub x (Cx (real_of_num 0)) = x
  #|thm COMPLEX_SUB_LNEG = |- ∀ x y : complex, complex_sub (complex_neg x) y = complex_neg (complex_add x y)
  #|thm COMPLEX_SUB_RNEG = |- ∀ x y : complex, complex_sub x (complex_neg y) = complex_add x y
  #|thm COMPLEX_SUB_NEG2 = |- ∀ x y : complex, complex_sub (complex_neg x) (complex_neg y) = complex_sub y x
  #|thm COMPLEX_SUB_TRIANGLE = |- ∀ a b c : complex, complex_add (complex_sub a b) (complex_sub b c) = complex_sub a c
  #|thm COMPLEX_EQ_SUB_LADD = |- ∀ x y z : complex, x = complex_sub y z <=> complex_add x z = y
  #|thm COMPLEX_EQ_SUB_RADD = |- ∀ x y z : complex, complex_sub x y = z <=> x = complex_add z y
  #|thm COMPLEX_SUB_SUB2 = |- ∀ x y : complex, complex_sub x (complex_sub x y) = y
  #|thm COMPLEX_ADD_SUB2 = |- ∀ x y : complex, complex_sub x (complex_add x y) = complex_neg y
  #|thm COMPLEX_DIFFSQ = |- ∀ x y : complex, complex_mul (complex_add x y) (complex_sub x y) = complex_sub (complex_mul x x) (complex_mul y y)
  #|thm COMPLEX_EQ_NEG2 = |- ∀ x y : complex, complex_neg x = complex_neg y <=> x = y
  #|thm COMPLEX_SUB_LDISTRIB = |- ∀ x y z : complex, complex_mul x (complex_sub y z) = complex_sub (complex_mul x y) (complex_mul x z)
  #|thm COMPLEX_SUB_RDISTRIB = |- ∀ x y z : complex, complex_mul (complex_sub x y) z = complex_sub (complex_mul x z) (complex_mul y z)
  #|thm COMPLEX_MUL_2 = |- ∀ x : real, real_mul (real_of_num 2) x = real_add x x
  #|thm CX_INJ = |- ∀ x y : real, Cx x = Cx y <=> x = y
  #|thm CX_NEG = |- ∀ x : real, Cx (real_neg x) = complex_neg (Cx x)
  #|thm CX_INV = |- ∀ x : real, Cx (real_inv x) = complex_inv (Cx x)
  #|thm CX_ADD = |- ∀ x y : real, Cx (real_add x y) = complex_add (Cx x) (Cx y)
  #|thm CX_SUB = |- ∀ x y : real, Cx (real_sub x y) = complex_sub (Cx x) (Cx y)
  #|thm CX_MUL = |- ∀ x y : real, Cx (real_mul x y) = complex_mul (Cx x) (Cx y)
  #|thm CX_DIV = |- ∀ x y : real, Cx (real_div x y) = complex_div (Cx x) (Cx y)
  #|thm CX_POW = |- ∀ x : real, ∀ n : num, Cx (real_pow x n) = complex_pow (Cx x) n
  #|thm CX_ABS = |- ∀ x : real, Cx (real_abs x) = Cx (complex_norm (Cx x))
  #|thm `COMPLEX_NORM_CX#v1` = |- ∀ x : real, complex_norm (Cx x) = real_abs x
  #|thm COMPLEX_ENTIRE = |- ∀ x y : complex, complex_mul x y = Cx (real_of_num 0) <=> x = Cx (real_of_num 0) ∨ y = Cx (real_of_num 0)
  #|thm COMPLEX_POW_ADD = |- ∀ x : complex, ∀ m n : num, complex_pow x (m + n) = complex_mul (complex_pow x m) (complex_pow x n)
  #|thm COMPLEX_POW_POW = |- ∀ x : complex, ∀ m n : num, complex_pow (complex_pow x m) n = complex_pow x (m * n)
  #|thm COMPLEX_POW_1 = |- ∀ x : complex, complex_pow x 1 = x
  #|thm COMPLEX_POW_2 = |- ∀ x : complex, complex_pow x 2 = complex_mul x x
  #|thm COMPLEX_POW_NEG = |- ∀ x : complex, ∀ n : num, complex_pow (complex_neg x) n = COND (EVEN n) (complex_pow x n) (complex_neg (complex_pow x n))
  #|thm COMPLEX_POW_ONE = |- ∀ n : num, complex_pow (Cx (real_of_num 1)) n = Cx (real_of_num 1)
  #|thm COMPLEX_POW_MUL = |- ∀ x y : complex, ∀ n : num, complex_pow (complex_mul x y) n = complex_mul (complex_pow x n) (complex_pow y n)
  #|thm COMPLEX_POW_II_2 = |- complex_pow ii 2 = complex_neg (Cx (real_of_num 1))
  #|thm COMPLEX_POW_EQ_0 = |- ∀ x : complex, ∀ n : num, complex_pow x n = Cx (real_of_num 0) <=> x = Cx (real_of_num 0) ∧ ¬(n = 0)
  #|thm COMPLEX_NORM_CX = |- ∀ x : real, complex_norm (Cx x) = real_abs x
  #|thm COMPLEX_NORM_POS = |- ∀ z : complex, real_le (real_of_num 0) (complex_norm z)
  #|thm COMPLEX_ABS_NORM = |- ∀ z : complex, real_abs (complex_norm z) = complex_norm z
  #|thm COMPLEX_NORM_ZERO = |- ∀ z : complex, complex_norm z = real_of_num 0 <=> z = Cx (real_of_num 0)
  #|thm COMPLEX_NORM_NUM = [n : num] |- complex_norm (Cx (real_of_num n)) = real_of_num n
  #|thm COMPLEX_NORM_0 = |- complex_norm (Cx (real_of_num 0)) = real_of_num 0
  #|thm COMPLEX_NORM_NZ = |- ∀ z : complex, real_lt (real_of_num 0) (complex_norm z) <=> ¬(z = Cx (real_of_num 0))
  #|thm COMPLEX_NORM_NEG = |- ∀ z : complex, complex_norm (complex_neg z) = complex_norm z
  #|thm COMPLEX_NORM_MUL = |- ∀ w z : complex, complex_norm (complex_mul w z) = real_mul (complex_norm w) (complex_norm z)
  #|thm COMPLEX_NORM_POW = |- ∀ z : complex, ∀ n : num, complex_norm (complex_pow z n) = real_pow (complex_norm z) n
  #|thm COMPLEX_NORM_INV = |- ∀ z : complex, complex_norm (complex_inv z) = real_inv (complex_norm z)
  #|thm COMPLEX_NORM_DIV = |- ∀ w z : complex, complex_norm (complex_div w z) = real_div (complex_norm w) (complex_norm z)
  #|thm COMPLEX_NORM_TRIANGLE = |- ∀ w z : complex, real_le (complex_norm (complex_add w z)) (real_add (complex_norm w) (complex_norm z))
  #|thm COMPLEX_NORM_TRIANGLE_SUB = |- ∀ w z : complex, real_le (complex_norm w) (real_add (complex_norm (complex_add w z)) (complex_norm z))
  #|thm COMPLEX_NORM_ABS_NORM = |- ∀ w z : complex, real_le (real_abs (real_sub (complex_norm w) (complex_norm z))) (complex_norm (complex_sub w z))
  #|thm cnj = |- ∀ z : complex, cnj z = complex (Re z, real_neg (Im z))
  #|thm CNJ_INJ = |- ∀ w z : complex, cnj w = cnj z <=> w = z
  #|thm CNJ_CNJ = |- ∀ z : complex, cnj (cnj z) = z
  #|thm CNJ_CX = |- ∀ x : real, cnj (Cx x) = Cx x
  #|thm COMPLEX_NORM_CNJ = |- ∀ z : complex, complex_norm (cnj z) = complex_norm z
  #|thm CNJ_NEG = |- ∀ z : complex, cnj (complex_neg z) = complex_neg (cnj z)
  #|thm CNJ_INV = |- ∀ z : complex, cnj (complex_inv z) = complex_inv (cnj z)
  #|thm CNJ_ADD = |- ∀ w z : complex, cnj (complex_add w z) = complex_add (cnj w) (cnj z)
  #|thm CNJ_SUB = |- ∀ w z : complex, cnj (complex_sub w z) = complex_sub (cnj w) (cnj z)
  #|thm CNJ_MUL = |- ∀ w z : complex, cnj (complex_mul w z) = complex_mul (cnj w) (cnj z)
  #|thm CNJ_DIV = |- ∀ w z : complex, cnj (complex_div w z) = complex_div (cnj w) (cnj z)
  #|thm CNJ_POW = |- ∀ z : complex, ∀ n : num, cnj (complex_pow z n) = complex_pow (cnj z) n
  #|thm COMPLEX_POLY_CLAUSES = |- (∀ x y z : complex, complex_add x (complex_add y z) = complex_add (complex_add x y) z) ∧ (∀ x y : complex, complex_add x y = complex_add y x) ∧ (∀ x : complex, complex_add (Cx (real_of_num 0)) x = x) ∧ (∀ x y z : complex, complex_mul x (complex_mul y z) = complex_mul (complex_mul x y) z) ∧ (∀ x y : complex, complex_mul x y = complex_mul y x) ∧ (∀ x : complex, complex_mul (Cx (real_of_num 1)) x = x) ∧ (∀ x : complex, complex_mul (Cx (real_of_num 0)) x = Cx (real_of_num 0)) ∧ (∀ x y z : complex, complex_mul x (complex_add y z) = complex_add (complex_mul x y) (complex_mul x z)) ∧ (∀ x : complex, complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : complex, ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))
  #|thm COMPLEX_POLY_NEG_CLAUSES = |- (∀ x : complex, complex_neg x = complex_mul (Cx (real_neg (real_of_num 1))) x) ∧ (∀ x y : complex, complex_sub x y = complex_add x (complex_mul (Cx (real_neg (real_of_num 1))) y))
  #|thm COMPLEX_MUL_LINV = |- ∀ z : complex, ¬(z = Cx (real_of_num 0)) ==> complex_mul (complex_inv z) z = Cx (real_of_num 1)
  #|thm COMPLEX_MUL_RINV = |- ∀ z : complex, ¬(z = Cx (real_of_num 0)) ==> complex_mul z (complex_inv z) = Cx (real_of_num 1)
  #|thm COMPLEX_INV_0 = |- complex_inv (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_INV_MUL = |- ∀ w z : complex, complex_inv (complex_mul w z) = complex_mul (complex_inv w) (complex_inv z)
  #|thm COMPLEX_INV_1 = |- complex_inv (Cx (real_of_num 1)) = Cx (real_of_num 1)
  #|thm COMPLEX_POW_INV = |- ∀ x : complex, ∀ n : num, complex_pow (complex_inv x) n = complex_inv (complex_pow x n)
  #|thm COMPLEX_INV_INV = |- ∀ x : complex, complex_inv (complex_inv x) = x
  #|thm COMPLEX_POW_DIV = |- ∀ x y : complex, ∀ n : num, complex_pow (complex_div x y) n = complex_div (complex_pow x n) (complex_pow y n)
  #|thm COMPLEX_DIV_REFL = |- ∀ x : complex, ¬(x = Cx (real_of_num 0)) ==> complex_div x x = Cx (real_of_num 1)
  #|thm COMPLEX_EQ_MUL_LCANCEL = |- ∀ x y z : complex, complex_mul x y = complex_mul x z <=> x = Cx (real_of_num 0) ∨ y = z
  #|thm COMPLEX_EQ_MUL_RCANCEL = |- ∀ x y z : complex, complex_mul x z = complex_mul y z <=> x = y ∨ z = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_RINV_UNIQ = |- ∀ w z : complex, complex_mul w z = Cx (real_of_num 1) ==> complex_inv w = z
  #|thm COMPLEX_MUL_LINV_UNIQ = |- ∀ w z : complex, complex_mul w z = Cx (real_of_num 1) ==> complex_inv z = w
  #|thm COMPLEX_DIV_LMUL = |- ∀ w z : complex, ¬(z = Cx (real_of_num 0)) ==> complex_mul z (complex_div w z) = w
  #|thm COMPLEX_DIV_RMUL = |- ∀ w z : complex, ¬(z = Cx (real_of_num 0)) ==> complex_mul (complex_div w z) z = w
  #|
  #|state pair_def RE_DEF
  #|state pair_def IM_DEF
  #|state pair_def complex_norm
  #|state pair_def ii
  #|state pair_def CX_DEF
  #|state pair_def complex_neg
  #|state pair_def complex_add
  #|state pair_def complex_sub
  #|state pair_def complex_mul
  #|state pair_def complex_inv
  #|state pair_def complex_div
  #|state pair_def (|- complex_pow = `@` (λ complex_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> complex -> num -> complex, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ x : complex, complex_pow _v1 x 0 = Cx (real_of_num 1)) ∧ (∀ x : complex, ∀ n : num, complex_pow _v1 x (SUC n) = complex_mul x (complex_pow _v1 x n))) (99, 111, 109, 112, 108, 101, 120, 95, 112, 111, 119))
  #|state pair_def cnj
  #|state spec ["complex_pow"] (|- ∃ complex_pow : complex -> num -> complex, (∀ x : complex, complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : complex, ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))) => (|- (∀ x : complex, complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : complex, ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n)))
  #|state tydef ("complex", "complex", "coords") (|- ∃ x : prod(real, real), T) complex_tybij_raw

///|
fn init {
  @theory.register_interface("Complex/complexnumbers", theory_interface)
}
