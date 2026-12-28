// Checked-in human-readable theory interface for Multivariate/complexes.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/complexes`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/complexes"
  #|
  #|const Re : cart(real, tybit0(`1`)) -> real
  #|const Im : cart(real, tybit0(`1`)) -> real
  #|const complex : prod(real, real) -> cart(real, tybit0(`1`))
  #|const Cx : real -> cart(real, tybit0(`1`))
  #|const ii : cart(real, tybit0(`1`))
  #|const complex_mul : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const complex_inv : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const complex_div : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const complex_pow : cart(real, tybit0(`1`)) -> num -> cart(real, tybit0(`1`))
  #|const cnj : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const csqrt : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const real : cart(real, tybit0(`1`)) -> bool
  #|const cproduct : ('?1 -> bool) -> ('?1 -> cart(real, tybit0(`1`))) -> cart(real, tybit0(`1`))
  #|
  #|def Re = (λ _v1 : cart(real, tybit0(`1`)), `$` _v1 1)
  #|def Im = (λ _v1 : cart(real, tybit0(`1`)), `$` _v1 2)
  #|def complex = (λ _v1 : prod(real, real), vector[real, tybit0(`1`)] (CONS (FST _v1) (CONS (SND _v1) NIL[real])))
  #|def Cx = (λ _v1 : real, complex (_v1, real_of_num 0))
  #|def ii = complex (real_of_num 0, real_of_num 1)
  #|def complex_mul = (λ _v1 _v2 : cart(real, tybit0(`1`)), complex (real_sub (real_mul (Re _v1) (Re _v2)) (real_mul (Im _v1) (Im _v2)), real_add (real_mul (Re _v1) (Im _v2)) (real_mul (Im _v1) (Re _v2))))
  #|def complex_inv = (λ _v1 : cart(real, tybit0(`1`)), complex (real_div (Re _v1) (real_add (real_pow (Re _v1) 2) (real_pow (Im _v1) 2)), real_div (real_neg (Im _v1)) (real_add (real_pow (Re _v1) 2) (real_pow (Im _v1) 2))))
  #|def complex_div = (λ _v1 _v2 : cart(real, tybit0(`1`)), complex_mul _v1 (complex_inv _v2))
  #|def complex_pow = `@` (λ complex_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> cart(real, tybit0(`1`)) -> num -> cart(real, tybit0(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ x : cart(real, tybit0(`1`)), complex_pow _v1 x 0 = Cx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow _v1 x (SUC n) = complex_mul x (complex_pow _v1 x n))) (99, 111, 109, 112, 108, 101, 120, 95, 112, 111, 119)
  #|def cnj = (λ _v1 : cart(real, tybit0(`1`)), complex (Re _v1, real_neg (Im _v1)))
  #|def csqrt = (λ _v1 : cart(real, tybit0(`1`)), COND (Im _v1 = real_of_num 0) (COND (real_le (real_of_num 0) (Re _v1)) (complex (sqrt (Re _v1), real_of_num 0)) (complex (real_of_num 0, sqrt (real_neg (Re _v1))))) (complex (sqrt (real_div (real_add (vector_norm _v1) (Re _v1)) (real_of_num 2)), real_mul (real_div (Im _v1) (real_abs (Im _v1))) (sqrt (real_div (real_sub (vector_norm _v1) (Re _v1)) (real_of_num 2))))))
  #|def real = (λ _v1 : cart(real, tybit0(`1`)), Im _v1 = real_of_num 0)
  #|def cproduct['?1] = iterate[cart(real, tybit0(`1`)), '?1] complex_mul
  #|
  #|thm RE_DEF = |- ∀ z : cart(real, tybit0(`1`)), Re z = `$` z 1
  #|thm IM_DEF = |- ∀ z : cart(real, tybit0(`1`)), Im z = `$` z 2
  #|thm complex = |- ∀ x y : real, complex (x, y) = vector[real, tybit0(`1`)] (CONS x (CONS y NIL[real]))
  #|thm CX_DEF = |- ∀ a : real, Cx a = complex (a, real_of_num 0)
  #|thm ii = |- ii = complex (real_of_num 0, real_of_num 1)
  #|thm complex_mul = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul w z = complex (real_sub (real_mul (Re w) (Re z)) (real_mul (Im w) (Im z)), real_add (real_mul (Re w) (Im z)) (real_mul (Im w) (Re z)))
  #|thm complex_inv = |- ∀ z : cart(real, tybit0(`1`)), complex_inv z = complex (real_div (Re z) (real_add (real_pow (Re z) 2) (real_pow (Im z) 2)), real_div (real_neg (Im z)) (real_add (real_pow (Re z) 2) (real_pow (Im z) 2)))
  #|thm complex_div = |- ∀ w z : cart(real, tybit0(`1`)), complex_div w z = complex_mul w (complex_inv z)
  #|thm complex_pow = [x : cart(real, tybit0(`1`))] |- complex_pow x 0 = Cx (real_of_num 1) ∧ (∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))
  #|thm RE = [y : real, x : real] |- Re (complex (x, y)) = x
  #|thm IM = [x : real, y : real] |- Im (complex (x, y)) = y
  #|thm COMPLEX_EQ = |- ∀ w z : cart(real, tybit0(`1`)), w = z <=> Re w = Re z ∧ Im w = Im z
  #|thm COMPLEX = |- ∀ z : cart(real, tybit0(`1`)), complex (Re z, Im z) = z
  #|thm COMPLEX_EQ_0 = [z : cart(real, tybit0(`1`))] |- z = Cx (real_of_num 0) <=> real_add (real_pow (Re z) 2) (real_pow (Im z) 2) = real_of_num 0
  #|thm FORALL_COMPLEX = [P : cart(real, tybit0(`1`)) -> bool] |- (∀ z : cart(real, tybit0(`1`)), P z) <=> (∀ x y : real, P (complex (x, y)))
  #|thm EXISTS_COMPLEX = [P : cart(real, tybit0(`1`)) -> bool] |- (∃ z : cart(real, tybit0(`1`)), P z) <=> (∃ x y : real, P (complex (x, y)))
  #|thm complex_neg = [z : cart(real, tybit0(`1`))] |- vector_neg z = complex (real_neg (Re z), real_neg (Im z))
  #|thm complex_add = [w : cart(real, tybit0(`1`)), z : cart(real, tybit0(`1`))] |- vector_add w z = complex (real_add (Re w) (Re z), real_add (Im w) (Im z))
  #|thm complex_sub = [w : cart(real, tybit0(`1`)), z : cart(real, tybit0(`1`))] |- vector_sub w z = vector_add w (vector_neg z)
  #|thm complex_norm = [z : cart(real, tybit0(`1`))] |- vector_norm z = sqrt (real_add (real_pow (Re z) 2) (real_pow (Im z) 2))
  #|thm COMPLEX_SQNORM = [z : cart(real, tybit0(`1`))] |- real_pow (vector_norm z) 2 = real_add (real_pow (Re z) 2) (real_pow (Im z) 2)
  #|thm COMPLEX_ADD_SYM = |- ∀ x y : cart(real, tybit0(`1`)), vector_add x y = vector_add y x
  #|thm COMPLEX_ADD_ASSOC = |- ∀ x y z : cart(real, tybit0(`1`)), vector_add x (vector_add y z) = vector_add (vector_add x y) z
  #|thm COMPLEX_ADD_LID = |- ∀ x : cart(real, tybit0(`1`)), vector_add (Cx (real_of_num 0)) x = x
  #|thm COMPLEX_ADD_LINV = |- ∀ x : cart(real, tybit0(`1`)), vector_add (vector_neg x) x = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_SYM = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul x y = complex_mul y x
  #|thm COMPLEX_MUL_ASSOC = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x (complex_mul y z) = complex_mul (complex_mul x y) z
  #|thm COMPLEX_MUL_LID = |- ∀ x : cart(real, tybit0(`1`)), complex_mul (Cx (real_of_num 1)) x = x
  #|thm COMPLEX_ADD_LDISTRIB = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x (vector_add y z) = vector_add (complex_mul x y) (complex_mul x z)
  #|thm COMPLEX_ADD_AC = [n : cart(real, tybit0(`1`)), m : cart(real, tybit0(`1`)), p : cart(real, tybit0(`1`))] |- vector_add m n = vector_add n m ∧ vector_add (vector_add m n) p = vector_add m (vector_add n p) ∧ vector_add m (vector_add n p) = vector_add n (vector_add m p)
  #|thm COMPLEX_MUL_AC = [n : cart(real, tybit0(`1`)), m : cart(real, tybit0(`1`)), p : cart(real, tybit0(`1`))] |- complex_mul m n = complex_mul n m ∧ complex_mul (complex_mul m n) p = complex_mul m (complex_mul n p) ∧ complex_mul m (complex_mul n p) = complex_mul n (complex_mul m p)
  #|thm COMPLEX_ADD_RID = |- ∀ x : cart(real, tybit0(`1`)), vector_add x (Cx (real_of_num 0)) = x
  #|thm COMPLEX_MUL_RID = |- ∀ x : cart(real, tybit0(`1`)), complex_mul x (Cx (real_of_num 1)) = x
  #|thm COMPLEX_ADD_RINV = |- ∀ x : cart(real, tybit0(`1`)), vector_add x (vector_neg x) = Cx (real_of_num 0)
  #|thm COMPLEX_ADD_RDISTRIB = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul (vector_add x y) z = vector_add (complex_mul x z) (complex_mul y z)
  #|thm COMPLEX_EQ_ADD_LCANCEL = |- ∀ x y z : cart(real, tybit0(`1`)), vector_add x y = vector_add x z <=> y = z
  #|thm COMPLEX_EQ_ADD_RCANCEL = |- ∀ x y z : cart(real, tybit0(`1`)), vector_add x z = vector_add y z <=> x = y
  #|thm COMPLEX_MUL_RZERO = |- ∀ x : cart(real, tybit0(`1`)), complex_mul x (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_LZERO = |- ∀ x : cart(real, tybit0(`1`)), complex_mul (Cx (real_of_num 0)) x = Cx (real_of_num 0)
  #|thm COMPLEX_NEG_NEG = |- ∀ x : cart(real, tybit0(`1`)), vector_neg (vector_neg x) = x
  #|thm COMPLEX_MUL_RNEG = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul x (vector_neg y) = vector_neg (complex_mul x y)
  #|thm COMPLEX_MUL_LNEG = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul (vector_neg x) y = vector_neg (complex_mul x y)
  #|thm COMPLEX_NEG_ADD = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg (vector_add x y) = vector_add (vector_neg x) (vector_neg y)
  #|thm COMPLEX_NEG_0 = |- vector_neg (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_EQ_ADD_LCANCEL_0 = |- ∀ x y : cart(real, tybit0(`1`)), vector_add x y = x <=> y = Cx (real_of_num 0)
  #|thm COMPLEX_EQ_ADD_RCANCEL_0 = |- ∀ x y : cart(real, tybit0(`1`)), vector_add x y = y <=> x = Cx (real_of_num 0)
  #|thm COMPLEX_LNEG_UNIQ = |- ∀ x y : cart(real, tybit0(`1`)), vector_add x y = Cx (real_of_num 0) <=> x = vector_neg y
  #|thm COMPLEX_RNEG_UNIQ = |- ∀ x y : cart(real, tybit0(`1`)), vector_add x y = Cx (real_of_num 0) <=> y = vector_neg x
  #|thm COMPLEX_NEG_LMUL = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg (complex_mul x y) = complex_mul (vector_neg x) y
  #|thm COMPLEX_NEG_RMUL = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg (complex_mul x y) = complex_mul x (vector_neg y)
  #|thm COMPLEX_NEG_MUL2 = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul (vector_neg x) (vector_neg y) = complex_mul x y
  #|thm COMPLEX_SUB_ADD = |- ∀ x y : cart(real, tybit0(`1`)), vector_add (vector_sub x y) y = x
  #|thm COMPLEX_SUB_ADD2 = |- ∀ x y : cart(real, tybit0(`1`)), vector_add y (vector_sub x y) = x
  #|thm COMPLEX_SUB_REFL = |- ∀ x : cart(real, tybit0(`1`)), vector_sub x x = Cx (real_of_num 0)
  #|thm COMPLEX_SUB_0 = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub x y = Cx (real_of_num 0) <=> x = y
  #|thm COMPLEX_NEG_EQ_0 = |- ∀ x : cart(real, tybit0(`1`)), vector_neg x = Cx (real_of_num 0) <=> x = Cx (real_of_num 0)
  #|thm COMPLEX_NEG_SUB = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg (vector_sub x y) = vector_sub y x
  #|thm COMPLEX_ADD_SUB = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub (vector_add x y) x = y
  #|thm COMPLEX_NEG_EQ = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg x = y <=> x = vector_neg y
  #|thm COMPLEX_NEG_MINUS1 = |- ∀ x : cart(real, tybit0(`1`)), vector_neg x = complex_mul (vector_neg (Cx (real_of_num 1))) x
  #|thm COMPLEX_SUB_SUB = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub (vector_sub x y) x = vector_neg y
  #|thm COMPLEX_ADD2_SUB2 = |- ∀ a b c d : cart(real, tybit0(`1`)), vector_sub (vector_add a b) (vector_add c d) = vector_add (vector_sub a c) (vector_sub b d)
  #|thm COMPLEX_SUB_LZERO = |- ∀ x : cart(real, tybit0(`1`)), vector_sub (Cx (real_of_num 0)) x = vector_neg x
  #|thm COMPLEX_SUB_RZERO = |- ∀ x : cart(real, tybit0(`1`)), vector_sub x (Cx (real_of_num 0)) = x
  #|thm COMPLEX_SUB_LNEG = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub (vector_neg x) y = vector_neg (vector_add x y)
  #|thm COMPLEX_SUB_RNEG = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub x (vector_neg y) = vector_add x y
  #|thm COMPLEX_SUB_NEG2 = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub (vector_neg x) (vector_neg y) = vector_sub y x
  #|thm COMPLEX_SUB_TRIANGLE = |- ∀ a b c : cart(real, tybit0(`1`)), vector_add (vector_sub a b) (vector_sub b c) = vector_sub a c
  #|thm COMPLEX_EQ_SUB_LADD = |- ∀ x y z : cart(real, tybit0(`1`)), x = vector_sub y z <=> vector_add x z = y
  #|thm COMPLEX_EQ_SUB_RADD = |- ∀ x y z : cart(real, tybit0(`1`)), vector_sub x y = z <=> x = vector_add z y
  #|thm COMPLEX_SUB_SUB2 = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub x (vector_sub x y) = y
  #|thm COMPLEX_ADD_SUB2 = |- ∀ x y : cart(real, tybit0(`1`)), vector_sub x (vector_add x y) = vector_neg y
  #|thm COMPLEX_DIFFSQ = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul (vector_add x y) (vector_sub x y) = vector_sub (complex_mul x x) (complex_mul y y)
  #|thm COMPLEX_EQ_NEG2 = |- ∀ x y : cart(real, tybit0(`1`)), vector_neg x = vector_neg y <=> x = y
  #|thm COMPLEX_SUB_LDISTRIB = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x (vector_sub y z) = vector_sub (complex_mul x y) (complex_mul x z)
  #|thm COMPLEX_SUB_RDISTRIB = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul (vector_sub x y) z = vector_sub (complex_mul x z) (complex_mul y z)
  #|thm COMPLEX_MUL_2 = |- ∀ x : cart(real, tybit0(`1`)), complex_mul (Cx (real_of_num 2)) x = vector_add x x
  #|thm II_NZ = |- ¬(ii = Cx (real_of_num 0))
  #|thm COMPLEX_MUL_LINV = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> complex_mul (complex_inv z) z = Cx (real_of_num 1)
  #|thm COMPLEX_ENTIRE = |- ∀ x y : cart(real, tybit0(`1`)), complex_mul x y = Cx (real_of_num 0) <=> x = Cx (real_of_num 0) ∨ y = Cx (real_of_num 0)
  #|thm COMPLEX_MUL_RINV = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> complex_mul z (complex_inv z) = Cx (real_of_num 1)
  #|thm COMPLEX_DIV_REFL = |- ∀ x : cart(real, tybit0(`1`)), ¬(x = Cx (real_of_num 0)) ==> complex_div x x = Cx (real_of_num 1)
  #|thm COMPLEX_VEC_0 = |- vec[tybit0(`1`)] 0 = Cx (real_of_num 0)
  #|thm COMPLEX_CMUL = |- ∀ c : real, ∀ x : cart(real, tybit0(`1`)), `%` c x = complex_mul (Cx c) x
  #|thm COMPLEX_POW_ADD = |- ∀ x : cart(real, tybit0(`1`)), ∀ m n : num, complex_pow x (m + n) = complex_mul (complex_pow x m) (complex_pow x n)
  #|thm COMPLEX_POW_POW = |- ∀ x : cart(real, tybit0(`1`)), ∀ m n : num, complex_pow (complex_pow x m) n = complex_pow x (m * n)
  #|thm COMPLEX_POW_1 = |- ∀ x : cart(real, tybit0(`1`)), complex_pow x 1 = x
  #|thm COMPLEX_POW_2 = |- ∀ x : cart(real, tybit0(`1`)), complex_pow x 2 = complex_mul x x
  #|thm COMPLEX_POW_NEG = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow (vector_neg x) n = COND (EVEN n) (complex_pow x n) (vector_neg (complex_pow x n))
  #|thm COMPLEX_POW_ONE = |- ∀ n : num, complex_pow (Cx (real_of_num 1)) n = Cx (real_of_num 1)
  #|thm COMPLEX_POW_MUL = |- ∀ x y : cart(real, tybit0(`1`)), ∀ n : num, complex_pow (complex_mul x y) n = complex_mul (complex_pow x n) (complex_pow y n)
  #|thm COMPLEX_POW_II_2 = |- complex_pow ii 2 = vector_neg (Cx (real_of_num 1))
  #|thm COMPLEX_POW_EQ_0 = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow x n = Cx (real_of_num 0) <=> x = Cx (real_of_num 0) ∧ ¬(n = 0)
  #|thm COMPLEX_POW_ZERO = |- ∀ n : num, complex_pow (Cx (real_of_num 0)) n = COND (n = 0) (Cx (real_of_num 1)) (Cx (real_of_num 0))
  #|thm CX_INJ = |- ∀ x y : real, Cx x = Cx y <=> x = y
  #|thm CX_NEG = |- ∀ x : real, Cx (real_neg x) = vector_neg (Cx x)
  #|thm CX_ADD = |- ∀ x y : real, Cx (real_add x y) = vector_add (Cx x) (Cx y)
  #|thm CX_SUB = |- ∀ x y : real, Cx (real_sub x y) = vector_sub (Cx x) (Cx y)
  #|thm CX_INV = |- ∀ x : real, Cx (real_inv x) = complex_inv (Cx x)
  #|thm CX_MUL = |- ∀ x y : real, Cx (real_mul x y) = complex_mul (Cx x) (Cx y)
  #|thm CX_POW = |- ∀ x : real, ∀ n : num, Cx (real_pow x n) = complex_pow (Cx x) n
  #|thm CX_DIV = |- ∀ x y : real, Cx (real_div x y) = complex_div (Cx x) (Cx y)
  #|thm CX_ABS = |- ∀ x : real, Cx (real_abs x) = Cx (vector_norm (Cx x))
  #|thm COMPLEX_NORM_CX = |- ∀ x : real, vector_norm (Cx x) = real_abs x
  #|thm DIST_CX = |- ∀ x y : real, distance (Cx x, Cx y) = real_abs (real_sub x y)
  #|thm RE_CX = |- ∀ x : real, Re (Cx x) = x
  #|thm RE_NEG = |- ∀ x : cart(real, tybit0(`1`)), Re (vector_neg x) = real_neg (Re x)
  #|thm RE_ADD = |- ∀ x y : cart(real, tybit0(`1`)), Re (vector_add x y) = real_add (Re x) (Re y)
  #|thm RE_SUB = |- ∀ x y : cart(real, tybit0(`1`)), Re (vector_sub x y) = real_sub (Re x) (Re y)
  #|thm IM_CX = |- ∀ x : real, Im (Cx x) = real_of_num 0
  #|thm IM_NEG = |- ∀ x : cart(real, tybit0(`1`)), Im (vector_neg x) = real_neg (Im x)
  #|thm IM_ADD = |- ∀ x y : cart(real, tybit0(`1`)), Im (vector_add x y) = real_add (Im x) (Im y)
  #|thm IM_SUB = |- ∀ x y : cart(real, tybit0(`1`)), Im (vector_sub x y) = real_sub (Im x) (Im y)
  #|thm COMPLEX_EXPAND = |- ∀ z : cart(real, tybit0(`1`)), z = vector_add (Cx (Re z)) (complex_mul ii (Cx (Im z)))
  #|thm COMPLEX_TRAD = |- ∀ x y : real, complex (x, y) = vector_add (Cx x) (complex_mul ii (Cx y))
  #|thm RE_II = |- Re ii = real_of_num 0
  #|thm IM_II = |- Im ii = real_of_num 1
  #|thm RE_MUL_II = |- ∀ z : cart(real, tybit0(`1`)), Re (complex_mul z ii) = real_neg (Im z) ∧ Re (complex_mul ii z) = real_neg (Im z)
  #|thm IM_MUL_II = |- ∀ z : cart(real, tybit0(`1`)), Im (complex_mul z ii) = Re z ∧ Im (complex_mul ii z) = Re z
  #|thm COMPLEX_NORM_II = |- vector_norm ii = real_of_num 1
  #|thm RE_CMUL = |- ∀ a : real, ∀ z : cart(real, tybit0(`1`)), Re (`%` a z) = real_mul a (Re z)
  #|thm IM_CMUL = |- ∀ a : real, ∀ z : cart(real, tybit0(`1`)), Im (`%` a z) = real_mul a (Im z)
  #|thm RE_MUL_CX = |- ∀ x : real, ∀ z : cart(real, tybit0(`1`)), Re (complex_mul (Cx x) z) = real_mul x (Re z) ∧ Re (complex_mul z (Cx x)) = real_mul (Re z) x
  #|thm IM_MUL_CX = |- ∀ x : real, ∀ z : cart(real, tybit0(`1`)), Im (complex_mul (Cx x) z) = real_mul x (Im z) ∧ Im (complex_mul z (Cx x)) = real_mul (Im z) x
  #|thm RE_DIV_CX = |- ∀ z : cart(real, tybit0(`1`)), ∀ x : real, Re (complex_div z (Cx x)) = real_div (Re z) x
  #|thm IM_DIV_CX = |- ∀ z : cart(real, tybit0(`1`)), ∀ x : real, Im (complex_div z (Cx x)) = real_div (Im z) x
  #|thm COMPLEX_POLY_CLAUSES = |- (∀ x y z : cart(real, tybit0(`1`)), vector_add x (vector_add y z) = vector_add (vector_add x y) z) ∧ (∀ x y : cart(real, tybit0(`1`)), vector_add x y = vector_add y x) ∧ (∀ x : cart(real, tybit0(`1`)), vector_add (Cx (real_of_num 0)) x = x) ∧ (∀ x y z : cart(real, tybit0(`1`)), complex_mul x (complex_mul y z) = complex_mul (complex_mul x y) z) ∧ (∀ x y : cart(real, tybit0(`1`)), complex_mul x y = complex_mul y x) ∧ (∀ x : cart(real, tybit0(`1`)), complex_mul (Cx (real_of_num 1)) x = x) ∧ (∀ x : cart(real, tybit0(`1`)), complex_mul (Cx (real_of_num 0)) x = Cx (real_of_num 0)) ∧ (∀ x y z : cart(real, tybit0(`1`)), complex_mul x (vector_add y z) = vector_add (complex_mul x y) (complex_mul x z)) ∧ (∀ x : cart(real, tybit0(`1`)), complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))
  #|thm COMPLEX_POLY_NEG_CLAUSES = |- (∀ x : cart(real, tybit0(`1`)), vector_neg x = complex_mul (Cx (real_neg (real_of_num 1))) x) ∧ (∀ x y : cart(real, tybit0(`1`)), vector_sub x y = vector_add x (complex_mul (Cx (real_neg (real_of_num 1))) y))
  #|thm COMPLEX_INV_0 = |- complex_inv (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm COMPLEX_INV_1 = |- complex_inv (Cx (real_of_num 1)) = Cx (real_of_num 1)
  #|thm COMPLEX_INV_MUL = |- ∀ w z : cart(real, tybit0(`1`)), complex_inv (complex_mul w z) = complex_mul (complex_inv w) (complex_inv z)
  #|thm COMPLEX_POW_INV = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow (complex_inv x) n = complex_inv (complex_pow x n)
  #|thm COMPLEX_INV_INV = |- ∀ x : cart(real, tybit0(`1`)), complex_inv (complex_inv x) = x
  #|thm COMPLEX_INV_DIV = |- ∀ w z : cart(real, tybit0(`1`)), complex_inv (complex_div w z) = complex_div z w
  #|thm COMPLEX_EQ_INV2 = |- ∀ w z : cart(real, tybit0(`1`)), complex_inv w = complex_inv z <=> w = z
  #|thm SGN_RE_COMPLEX_INV = |- ∀ z : cart(real, tybit0(`1`)), real_sgn (Re (complex_inv z)) = real_sgn (Re z)
  #|thm RE_COMPLEX_INV_GT_0 = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re (complex_inv z)) <=> real_lt (real_of_num 0) (Re z)
  #|thm RE_COMPLEX_INV_GE_0 = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Re (complex_inv z)) <=> real_le (real_of_num 0) (Re z)
  #|thm COMPLEX_EQ_MUL_LCANCEL = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x y = complex_mul x z <=> x = Cx (real_of_num 0) ∨ y = z
  #|thm COMPLEX_EQ_MUL_RCANCEL = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x z = complex_mul y z <=> x = y ∨ z = Cx (real_of_num 0)
  #|thm COMPLEX_DIV_1 = |- ∀ z : cart(real, tybit0(`1`)), complex_div z (Cx (real_of_num 1)) = z
  #|thm COMPLEX_DIV_LMUL = |- ∀ x y : cart(real, tybit0(`1`)), ¬(y = Cx (real_of_num 0)) ==> complex_mul y (complex_div x y) = x
  #|thm COMPLEX_DIV_RMUL = |- ∀ x y : cart(real, tybit0(`1`)), ¬(y = Cx (real_of_num 0)) ==> complex_mul (complex_div x y) y = x
  #|thm COMPLEX_INV_II = |- complex_inv ii = vector_neg ii
  #|thm COMPLEX_INV_EQ_0 = |- ∀ x : cart(real, tybit0(`1`)), complex_inv x = Cx (real_of_num 0) <=> x = Cx (real_of_num 0)
  #|thm COMPLEX_INV_NEG = |- ∀ x : cart(real, tybit0(`1`)), complex_inv (vector_neg x) = vector_neg (complex_inv x)
  #|thm COMPLEX_NEG_INV = |- ∀ x : cart(real, tybit0(`1`)), vector_neg (complex_inv x) = complex_inv (vector_neg x)
  #|thm COMPLEX_INV_EQ_1 = |- ∀ x : cart(real, tybit0(`1`)), complex_inv x = Cx (real_of_num 1) <=> x = Cx (real_of_num 1)
  #|thm COMPLEX_DIV_EQ_0 = |- ∀ w z : cart(real, tybit0(`1`)), complex_div w z = Cx (real_of_num 0) <=> w = Cx (real_of_num 0) ∨ z = Cx (real_of_num 0)
  #|thm COMPLEX_POW_DIV = |- ∀ x y : cart(real, tybit0(`1`)), ∀ n : num, complex_pow (complex_div x y) n = complex_div (complex_pow x n) (complex_pow y n)
  #|thm COMPLEX_DIV_POW = |- ∀ x : cart(real, tybit0(`1`)), ∀ n k : num, ¬(x = Cx (real_of_num 0)) ∧ k <= n ∧ ¬(k = 0) ==> complex_pow x (n - k) = complex_div (complex_pow x n) (complex_pow x k)
  #|thm COMPLEX_DIV_POW2 = |- ∀ z : cart(real, tybit0(`1`)), ∀ m n : num, ¬(z = Cx (real_of_num 0)) ==> complex_div (complex_pow z m) (complex_pow z n) = COND (n <= m) (complex_pow z (m - n)) (complex_inv (complex_pow z (n - m)))
  #|thm COMPLEX_NORM_ZERO = |- ∀ z : cart(real, tybit0(`1`)), vector_norm z = real_of_num 0 <=> z = Cx (real_of_num 0)
  #|thm COMPLEX_NORM_NUM = |- ∀ n : num, vector_norm (Cx (real_of_num n)) = real_of_num n
  #|thm COMPLEX_NORM_0 = |- vector_norm (Cx (real_of_num 0)) = real_of_num 0
  #|thm COMPLEX_NORM_NZ = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (vector_norm z) <=> ¬(z = Cx (real_of_num 0))
  #|thm COMPLEX_NORM_MUL = |- ∀ w z : cart(real, tybit0(`1`)), vector_norm (complex_mul w z) = real_mul (vector_norm w) (vector_norm z)
  #|thm COMPLEX_NORM_POW = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, vector_norm (complex_pow z n) = real_pow (vector_norm z) n
  #|thm COMPLEX_NORM_INV = |- ∀ z : cart(real, tybit0(`1`)), vector_norm (complex_inv z) = real_inv (vector_norm z)
  #|thm COMPLEX_NORM_DIV = |- ∀ w z : cart(real, tybit0(`1`)), vector_norm (complex_div w z) = real_div (vector_norm w) (vector_norm z)
  #|thm COMPLEX_NORM_TRIANGLE_SUB = |- ∀ w z : cart(real, tybit0(`1`)), real_le (vector_norm w) (real_add (vector_norm (vector_add w z)) (vector_norm z))
  #|thm COMPLEX_NORM_ABS_NORM = |- ∀ w z : cart(real, tybit0(`1`)), real_le (real_abs (real_sub (vector_norm w) (vector_norm z))) (vector_norm (vector_sub w z))
  #|thm COMPLEX_POW_EQ_1 = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, complex_pow z n = Cx (real_of_num 1) ==> vector_norm z = real_of_num 1 ∨ n = 0
  #|thm cnj = |- ∀ z : cart(real, tybit0(`1`)), cnj z = complex (Re z, real_neg (Im z))
  #|thm CNJ_INJ = |- ∀ w z : cart(real, tybit0(`1`)), cnj w = cnj z <=> w = z
  #|thm CNJ_CNJ = |- ∀ z : cart(real, tybit0(`1`)), cnj (cnj z) = z
  #|thm CNJ_CX = |- ∀ x : real, cnj (Cx x) = Cx x
  #|thm COMPLEX_NORM_CNJ = |- ∀ z : cart(real, tybit0(`1`)), vector_norm (cnj z) = vector_norm z
  #|thm CNJ_NEG = |- ∀ z : cart(real, tybit0(`1`)), cnj (vector_neg z) = vector_neg (cnj z)
  #|thm CNJ_INV = |- ∀ z : cart(real, tybit0(`1`)), cnj (complex_inv z) = complex_inv (cnj z)
  #|thm CNJ_ADD = |- ∀ w z : cart(real, tybit0(`1`)), cnj (vector_add w z) = vector_add (cnj w) (cnj z)
  #|thm CNJ_SUB = |- ∀ w z : cart(real, tybit0(`1`)), cnj (vector_sub w z) = vector_sub (cnj w) (cnj z)
  #|thm CNJ_MUL = |- ∀ w z : cart(real, tybit0(`1`)), cnj (complex_mul w z) = complex_mul (cnj w) (cnj z)
  #|thm CNJ_DIV = |- ∀ w z : cart(real, tybit0(`1`)), cnj (complex_div w z) = complex_div (cnj w) (cnj z)
  #|thm CNJ_POW = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, cnj (complex_pow z n) = complex_pow (cnj z) n
  #|thm RE_CNJ = |- ∀ z : cart(real, tybit0(`1`)), Re (cnj z) = Re z
  #|thm IM_CNJ = |- ∀ z : cart(real, tybit0(`1`)), Im (cnj z) = real_neg (Im z)
  #|thm CNJ_EQ_CX = |- ∀ x : real, ∀ z : cart(real, tybit0(`1`)), cnj z = Cx x <=> z = Cx x
  #|thm CNJ_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), cnj z = Cx (real_of_num 0) <=> z = Cx (real_of_num 0)
  #|thm COMPLEX_ADD_CNJ = |- (∀ z : cart(real, tybit0(`1`)), vector_add z (cnj z) = Cx (real_mul (real_of_num 2) (Re z))) ∧ (∀ z : cart(real, tybit0(`1`)), vector_add (cnj z) z = Cx (real_mul (real_of_num 2) (Re z)))
  #|thm CNJ_II = |- cnj ii = vector_neg ii
  #|thm CX_RE_CNJ = |- ∀ z : cart(real, tybit0(`1`)), Cx (Re z) = complex_div (vector_add z (cnj z)) (Cx (real_of_num 2))
  #|thm CX_IM_CNJ = |- ∀ z : cart(real, tybit0(`1`)), Cx (Im z) = complex_mul (vector_neg ii) (complex_div (vector_sub z (cnj z)) (Cx (real_of_num 2)))
  #|thm FORALL_CNJ = [P : cart(real, tybit0(`1`)) -> bool] |- (∀ z : cart(real, tybit0(`1`)), P (cnj z)) <=> (∀ z : cart(real, tybit0(`1`)), P z)
  #|thm EXISTS_CNJ = [P : cart(real, tybit0(`1`)) -> bool] |- (∃ z : cart(real, tybit0(`1`)), P (cnj z)) <=> (∃ z : cart(real, tybit0(`1`)), P z)
  #|thm COMPLEX_NORM_POW_2 = |- ∀ z : cart(real, tybit0(`1`)), complex_pow (Cx (vector_norm z)) 2 = complex_mul z (cnj z)
  #|thm COMPLEX_MUL_CNJ = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cnj z) z = complex_pow (Cx (vector_norm z)) 2 ∧ complex_mul z (cnj z) = complex_pow (Cx (vector_norm z)) 2
  #|thm COMPLEX_INV_CNJ = |- ∀ z : cart(real, tybit0(`1`)), complex_inv z = complex_div (cnj z) (complex_pow (Cx (vector_norm z)) 2)
  #|thm COMPLEX_DIV_CNJ = |- ∀ a b : cart(real, tybit0(`1`)), complex_div a b = complex_div (complex_mul a (cnj b)) (complex_pow (Cx (vector_norm b)) 2)
  #|thm RE_COMPLEX_DIV_EQ_0 = |- ∀ a b : cart(real, tybit0(`1`)), Re (complex_div a b) = real_of_num 0 <=> Re (complex_mul a (cnj b)) = real_of_num 0
  #|thm IM_COMPLEX_DIV_EQ_0 = |- ∀ a b : cart(real, tybit0(`1`)), Im (complex_div a b) = real_of_num 0 <=> Im (complex_mul a (cnj b)) = real_of_num 0
  #|thm RE_COMPLEX_DIV_GT_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re (complex_div a b)) <=> real_lt (real_of_num 0) (Re (complex_mul a (cnj b)))
  #|thm IM_COMPLEX_DIV_GT_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Im (complex_div a b)) <=> real_lt (real_of_num 0) (Im (complex_mul a (cnj b)))
  #|thm RE_COMPLEX_DIV_GE_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Re (complex_div a b)) <=> real_le (real_of_num 0) (Re (complex_mul a (cnj b)))
  #|thm IM_COMPLEX_DIV_GE_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Im (complex_div a b)) <=> real_le (real_of_num 0) (Im (complex_mul a (cnj b)))
  #|thm RE_COMPLEX_DIV_LE_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_le (Re (complex_div a b)) (real_of_num 0) <=> real_le (Re (complex_mul a (cnj b))) (real_of_num 0)
  #|thm IM_COMPLEX_DIV_LE_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_le (Im (complex_div a b)) (real_of_num 0) <=> real_le (Im (complex_mul a (cnj b))) (real_of_num 0)
  #|thm RE_COMPLEX_DIV_LT_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_lt (Re (complex_div a b)) (real_of_num 0) <=> real_lt (Re (complex_mul a (cnj b))) (real_of_num 0)
  #|thm IM_COMPLEX_DIV_LT_0 = |- ∀ a b : cart(real, tybit0(`1`)), real_lt (Im (complex_div a b)) (real_of_num 0) <=> real_lt (Im (complex_mul a (cnj b))) (real_of_num 0)
  #|thm IM_COMPLEX_INV_GE_0 = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Im (complex_inv z)) <=> real_le (Im z) (real_of_num 0)
  #|thm IM_COMPLEX_INV_LE_0 = |- ∀ z : cart(real, tybit0(`1`)), real_le (Im (complex_inv z)) (real_of_num 0) <=> real_le (real_of_num 0) (Im z)
  #|thm IM_COMPLEX_INV_GT_0 = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Im (complex_inv z)) <=> real_lt (Im z) (real_of_num 0)
  #|thm IM_COMPLEX_INV_LT_0 = |- ∀ z : cart(real, tybit0(`1`)), real_lt (Im (complex_inv z)) (real_of_num 0) <=> real_lt (real_of_num 0) (Im z)
  #|thm IM_COMPLEX_INV_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), Im (complex_inv z) = real_of_num 0 <=> Im z = real_of_num 0
  #|thm REAL_SGN_RE_COMPLEX_DIV = |- ∀ w z : cart(real, tybit0(`1`)), real_sgn (Re (complex_div w z)) = real_sgn (Re (complex_mul w (cnj z)))
  #|thm REAL_SGN_IM_COMPLEX_DIV = |- ∀ w z : cart(real, tybit0(`1`)), real_sgn (Im (complex_div w z)) = real_sgn (Im (complex_mul w (cnj z)))
  #|thm COMPLEX_NORM_GE_RE_IM = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_abs (Re z)) (vector_norm z) ∧ real_le (real_abs (Im z)) (vector_norm z)
  #|thm COMPLEX_NORM_LE_RE_IM = |- ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm z) (real_add (real_abs (Re z)) (real_abs (Im z)))
  #|thm COMPLEX_L1_LE_NORM = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_mul (real_div (sqrt (real_of_num 2)) (real_of_num 2)) (real_add (real_abs (Re z)) (real_abs (Im z)))) (vector_norm z)
  #|thm csqrt = |- ∀ z : cart(real, tybit0(`1`)), csqrt z = COND (Im z = real_of_num 0) (COND (real_le (real_of_num 0) (Re z)) (complex (sqrt (Re z), real_of_num 0)) (complex (real_of_num 0, sqrt (real_neg (Re z))))) (complex (sqrt (real_div (real_add (vector_norm z) (Re z)) (real_of_num 2)), real_mul (real_div (Im z) (real_abs (Im z))) (sqrt (real_div (real_sub (vector_norm z) (Re z)) (real_of_num 2)))))
  #|thm CSQRT = |- ∀ z : cart(real, tybit0(`1`)), complex_pow (csqrt z) 2 = z
  #|thm CX_SQRT = |- ∀ x : real, real_le (real_of_num 0) x ==> Cx (sqrt x) = csqrt (Cx x)
  #|thm CSQRT_CX = |- ∀ x : real, real_le (real_of_num 0) x ==> csqrt (Cx x) = Cx (sqrt x)
  #|thm CSQRT_0 = |- csqrt (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CSQRT_1 = |- csqrt (Cx (real_of_num 1)) = Cx (real_of_num 1)
  #|thm CSQRT_PRINCIPAL = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re (csqrt z)) ∨ Re (csqrt z) = real_of_num 0 ∧ real_le (real_of_num 0) (Im (csqrt z))
  #|thm RE_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Re (csqrt z))
  #|thm CSQRT_UNIQUE = |- ∀ s z : cart(real, tybit0(`1`)), complex_pow s 2 = z ∧ (real_lt (real_of_num 0) (Re s) ∨ Re s = real_of_num 0 ∧ real_le (real_of_num 0) (Im s)) ==> csqrt z = s
  #|thm POW_2_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ==> csqrt (complex_pow z 2) = z
  #|thm CSQRT_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), csqrt z = Cx (real_of_num 0) <=> z = Cx (real_of_num 0)
  #|thm DOT_COMPLEX_MUL_CNJ = |- ∀ w z : cart(real, tybit0(`1`)), dot w z = Re (complex_mul w (cnj z))
  #|thm DOT_CNJ = |- ∀ w z : cart(real, tybit0(`1`)), dot (cnj w) (cnj z) = dot w z
  #|thm LINEAR_COMPLEX_MUL = |- ∀ c : cart(real, tybit0(`1`)), linear (λ x : cart(real, tybit0(`1`)), complex_mul c x)
  #|thm BILINEAR_COMPLEX_MUL = |- bilinear complex_mul
  #|thm LINEAR_CNJ = |- linear cnj
  #|thm ORTHOGONAL_TRANSFORMATION_CNJ = |- orthogonal_transformation cnj
  #|thm LINEAR_COMPLEX_LMUL = |- ∀ f : cart(real, 'N) -> cart(real, tybit0(`1`)), ∀ c : cart(real, tybit0(`1`)), linear f ==> linear (λ x : cart(real, 'N), complex_mul c (f x))
  #|thm LINEAR_COMPLEX_RMUL = |- ∀ f : cart(real, 'N) -> cart(real, tybit0(`1`)), ∀ c : cart(real, tybit0(`1`)), linear f ==> linear (λ x : cart(real, 'N), complex_mul (f x) c)
  #|thm COMPLEX_CAUCHY_SCHWARZ_EQ = |- ∀ w z : cart(real, tybit0(`1`)), real_add (real_pow (dot w z) 2) (real_pow (dot (complex_mul ii w) z) 2) = real_mul (real_pow (vector_norm w) 2) (real_pow (vector_norm z) 2)
  #|thm COMPLEX_BASIS = |- basis[tybit0(`1`)] 1 = Cx (real_of_num 1) ∧ basis[tybit0(`1`)] 2 = ii
  #|thm COMPLEX_LINEAR = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), (∃ c : cart(real, tybit0(`1`)), f = (λ z : cart(real, tybit0(`1`)), complex_mul c z)) <=> linear f ∧ `$` (`$` (matrix f) 1) 1 = `$` (`$` (matrix f) 2) 2 ∧ `$` (`$` (matrix f) 1) 2 = real_neg (`$` (`$` (matrix f) 2) 1)
  #|thm COMPLEX_LINEAR_ALT = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), (∃ c : cart(real, tybit0(`1`)), f = (λ z : cart(real, tybit0(`1`)), complex_mul c z)) <=> linear f ∧ f ii = complex_mul ii (f (Cx (real_of_num 1)))
  #|thm ORTHOGONAL_TRANSFORMATION_COMPLEX_MUL = |- ∀ c : cart(real, tybit0(`1`)), orthogonal_transformation (λ z : cart(real, tybit0(`1`)), complex_mul c z) <=> vector_norm c = real_of_num 1
  #|thm COMPLEX_ORTHOGONAL_ROTATION = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 <=> (∃ c : cart(real, tybit0(`1`)), vector_norm c = real_of_num 1 ∧ f = (λ z : cart(real, tybit0(`1`)), complex_mul c z))
  #|thm COMPLEX_ORTHOGONAL_ROTOINVERSION = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_neg (real_of_num 1) <=> (∃ c : cart(real, tybit0(`1`)), vector_norm c = real_of_num 1 ∧ f = (λ z : cart(real, tybit0(`1`)), complex_mul c (cnj z)))
  #|thm COMPLEX_ORTHOGONAL_TRANSFORMATION = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), orthogonal_transformation f <=> (∃ c : cart(real, tybit0(`1`)), vector_norm c = real_of_num 1 ∧ (f = (λ z : cart(real, tybit0(`1`)), complex_mul c z) ∨ f = (λ z : cart(real, tybit0(`1`)), complex_mul c (cnj z))))
  #|thm RE_VSUM = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> Re (vsum s f) = sum s (λ x : '?1, Re (f x))
  #|thm IM_VSUM = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> Im (vsum s f) = sum s (λ x : '?1, Im (f x))
  #|thm VSUM_COMPLEX_LMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> vsum s (λ x : '?1, complex_mul c (f x)) = complex_mul c (vsum s f)
  #|thm VSUM_COMPLEX_RMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> vsum s (λ x : '?1, complex_mul (f x) c) = complex_mul (vsum s f) c
  #|thm VSUM_CX = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, vsum s (λ a : 'A, Cx (f a)) = Cx (sum s f)
  #|thm CNJ_VSUM = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cnj (vsum s f) = vsum s (λ x : '?1, cnj (f x))
  #|thm VSUM_CX_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, vsum (`..` m n) (λ a : num, Cx (f a)) = Cx (sum (`..` m n) f)
  #|thm COMPLEX_SUB_POW = |- ∀ x y : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> vector_sub (complex_pow x n) (complex_pow y n) = complex_mul (vector_sub x y) (vsum (`..` 0 (n - 1)) (λ i : num, complex_mul (complex_pow x i) (complex_pow y (n - 1 - i))))
  #|thm COMPLEX_SUB_POW_R1 = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> vector_sub (complex_pow x n) (Cx (real_of_num 1)) = complex_mul (vector_sub x (Cx (real_of_num 1))) (vsum (`..` 0 (n - 1)) (λ i : num, complex_pow x i))
  #|thm COMPLEX_SUB_POW_L1 = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> vector_sub (Cx (real_of_num 1)) (complex_pow x n) = complex_mul (vector_sub (Cx (real_of_num 1)) x) (vsum (`..` 0 (n - 1)) (λ i : num, complex_pow x i))
  #|thm real = |- ∀ z : cart(real, tybit0(`1`)), real z <=> Im z = real_of_num 0
  #|thm REAL = |- ∀ z : cart(real, tybit0(`1`)), real z <=> Cx (Re z) = z
  #|thm REAL_CNJ = |- ∀ z : cart(real, tybit0(`1`)), real z <=> cnj z = z
  #|thm REAL_IMP_CNJ = |- ∀ z : cart(real, tybit0(`1`)), real z ==> cnj z = z
  #|thm REAL_EXISTS = |- ∀ z : cart(real, tybit0(`1`)), real z <=> (∃ x : real, z = Cx x)
  #|thm FORALL_REAL = [P : cart(real, tybit0(`1`)) -> bool] |- (∀ z : cart(real, tybit0(`1`)), real z ==> P z) <=> (∀ x : real, P (Cx x))
  #|thm EXISTS_REAL = [P : cart(real, tybit0(`1`)) -> bool] |- (∃ z : cart(real, tybit0(`1`)), real z ∧ P z) <=> (∃ x : real, P (Cx x))
  #|thm REAL_CX = |- ∀ x : real, real (Cx x)
  #|thm REAL_MUL_CX = |- ∀ x : real, ∀ z : cart(real, tybit0(`1`)), real (complex_mul (Cx x) z) <=> x = real_of_num 0 ∨ real z
  #|thm REAL_ADD = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real z ==> real (vector_add w z)
  #|thm REAL_NEG = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (vector_neg z)
  #|thm REAL_SUB = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real z ==> real (vector_sub w z)
  #|thm REAL_MUL = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real z ==> real (complex_mul w z)
  #|thm REAL_POW = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, real z ==> real (complex_pow z n)
  #|thm REAL_INV = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (complex_inv z)
  #|thm REAL_INV_EQ = |- ∀ z : cart(real, tybit0(`1`)), real (complex_inv z) <=> real z
  #|thm REAL_DIV = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real z ==> real (complex_div w z)
  #|thm REAL_VSUM = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ∧ (∀ a : '?1, IN a s ==> real (f a)) ==> real (vsum s f)
  #|thm REAL_MUL_CNJ = |- (∀ z : cart(real, tybit0(`1`)), real (complex_mul z (cnj z))) ∧ (∀ z : cart(real, tybit0(`1`)), real (complex_mul (cnj z) z))
  #|thm REAL_SEGMENT = |- ∀ a b x : cart(real, tybit0(`1`)), IN x (closed_segment (CONS (a, b) NIL[prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`)))])) ∧ real a ∧ real b ==> real x
  #|thm IN_SEGMENT_CX = |- ∀ a b x : real, IN (Cx x) (closed_segment (CONS (Cx a, Cx b) NIL[prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`)))])) <=> real_le a x ∧ real_le x b ∨ real_le b x ∧ real_le x a
  #|thm IN_SEGMENT_CX_GEN = |- ∀ a b : real, ∀ x : cart(real, tybit0(`1`)), IN x (closed_segment (CONS (Cx a, Cx b) NIL[prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`)))])) <=> Im x = real_of_num 0 ∧ (real_le a (Re x) ∧ real_le (Re x) b ∨ real_le b (Re x) ∧ real_le (Re x) a)
  #|thm RE_POS_SEGMENT = |- ∀ a b x : cart(real, tybit0(`1`)), IN x (closed_segment (CONS (a, b) NIL[prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`)))])) ∧ real_lt (real_of_num 0) (Re a) ∧ real_lt (real_of_num 0) (Re b) ==> real_lt (real_of_num 0) (Re x)
  #|thm CONVEX_REAL = |- convex real
  #|thm IMAGE_CX = |- ∀ s : real -> bool, IMAGE Cx s = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real z ∧ IN (Re z) s) z)
  #|thm SUBSPACE_REAL = |- subspace real
  #|thm DIM_REAL = |- dim real = 1
  #|thm INTERIOR_REAL = |- interior real = EMPTY[cart(real, tybit0(`1`))]
  #|thm REAL_NORM = |- ∀ z : cart(real, tybit0(`1`)), real z ==> vector_norm z = real_abs (Re z)
  #|thm REAL_NORM_POS = |- ∀ z : cart(real, tybit0(`1`)), real z ∧ real_le (real_of_num 0) (Re z) ==> vector_norm z = Re z
  #|thm COMPLEX_NORM_VSUM_SUM_RE = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> real (f x) ∧ real_le (real_of_num 0) (Re (f x))) ==> vector_norm (vsum s f) = sum s (λ x : '?1, Re (f x))
  #|thm COMPLEX_NORM_VSUM_BOUND = |- ∀ s : 'A -> bool, ∀ f g : 'A -> cart(real, tybit0(`1`)), FINITE s ∧ (∀ x : 'A, IN x s ==> real (g x) ∧ real_le (vector_norm (f x)) (Re (g x))) ==> real_le (vector_norm (vsum s f)) (vector_norm (vsum s g))
  #|thm COMPLEX_NORM_VSUM_BOUND_SUBSET = |- ∀ f g : 'A -> cart(real, tybit0(`1`)), ∀ s t : 'A -> bool, FINITE s ∧ SUBSET t s ∧ (∀ x : 'A, IN x s ==> real (g x) ∧ real_le (vector_norm (f x)) (Re (g x))) ==> real_le (vector_norm (vsum t f)) (vector_norm (vsum s g))
  #|thm VSUM_GP_BASIC = |- ∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_mul (vector_sub (Cx (real_of_num 1)) x) (vsum (`..` 0 n) (λ i : num, complex_pow x i)) = vector_sub (Cx (real_of_num 1)) (complex_pow x (SUC n))
  #|thm VSUM_GP_MULTIPLIED = |- ∀ x : cart(real, tybit0(`1`)), ∀ m n : num, m <= n ==> complex_mul (vector_sub (Cx (real_of_num 1)) x) (vsum (`..` m n) (λ i : num, complex_pow x i)) = vector_sub (complex_pow x m) (complex_pow x (SUC n))
  #|thm VSUM_GP = |- ∀ x : cart(real, tybit0(`1`)), ∀ m n : num, vsum (`..` m n) (λ i : num, complex_pow x i) = COND (n < m) (Cx (real_of_num 0)) (COND (x = Cx (real_of_num 1)) (Cx (real_of_num (n + 1 - m))) (complex_div (vector_sub (complex_pow x m) (complex_pow x (SUC n))) (vector_sub (Cx (real_of_num 1)) x)))
  #|thm VSUM_GP_OFFSET = |- ∀ x : cart(real, tybit0(`1`)), ∀ m n : num, vsum (`..` m (m + n)) (λ i : num, complex_pow x i) = COND (x = Cx (real_of_num 1)) (vector_add (Cx (real_of_num n)) (Cx (real_of_num 1))) (complex_mul (complex_pow x m) (complex_div (vector_sub (Cx (real_of_num 1)) (complex_pow x (SUC n))) (vector_sub (Cx (real_of_num 1)) x)))
  #|thm COMPLEX_SUB_POLYFUN = |- ∀ a : num -> cart(real, tybit0(`1`)), ∀ x y : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> vector_sub (vsum (`..` 0 n) (λ i : num, complex_mul (a i) (complex_pow x i))) (vsum (`..` 0 n) (λ i : num, complex_mul (a i) (complex_pow y i))) = complex_mul (vector_sub x y) (vsum (`..` 0 (n - 1)) (λ j : num, complex_mul (vsum (`..` (j + 1) n) (λ i : num, complex_mul (a i) (complex_pow y (i - j - 1)))) (complex_pow x j)))
  #|thm COMPLEX_SUB_POLYFUN_ALT = |- ∀ a : num -> cart(real, tybit0(`1`)), ∀ x y : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> vector_sub (vsum (`..` 0 n) (λ i : num, complex_mul (a i) (complex_pow x i))) (vsum (`..` 0 n) (λ i : num, complex_mul (a i) (complex_pow y i))) = complex_mul (vector_sub x y) (vsum (`..` 0 (n - 1)) (λ j : num, complex_mul (vsum (`..` 0 (n - j - 1)) (λ k : num, complex_mul (a (j + (k + 1))) (complex_pow y k))) (complex_pow x j)))
  #|thm COMPLEX_POLYFUN_LINEAR_FACTOR = |- ∀ a : cart(real, tybit0(`1`)), ∀ c : num -> cart(real, tybit0(`1`)), ∀ n : num, ∃ b : num -> cart(real, tybit0(`1`)), ∀ z : cart(real, tybit0(`1`)), vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = vector_add (complex_mul (vector_sub z a) (vsum (`..` 0 (n - 1)) (λ i : num, complex_mul (b i) (complex_pow z i)))) (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow a i)))
  #|thm COMPLEX_POLYFUN_LINEAR_FACTOR_ROOT = |- ∀ a : cart(real, tybit0(`1`)), ∀ c : num -> cart(real, tybit0(`1`)), ∀ n : num, vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow a i)) = Cx (real_of_num 0) ==> (∃ b : num -> cart(real, tybit0(`1`)), ∀ z : cart(real, tybit0(`1`)), vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = complex_mul (vector_sub z a) (vsum (`..` 0 (n - 1)) (λ i : num, complex_mul (b i) (complex_pow z i))))
  #|thm COMPLEX_POLYFUN_EXTREMAL_LEMMA = |- ∀ c : num -> cart(real, tybit0(`1`)), ∀ n : num, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ M : real, ∀ z : cart(real, tybit0(`1`)), real_le M (vector_norm z) ==> real_le (vector_norm (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)))) (real_mul e (real_pow (vector_norm z) (n + 1))))
  #|thm COMPLEX_POLYFUN_EXTREMAL = |- ∀ c : num -> cart(real, tybit0(`1`)), ∀ n : num, (∀ k : num, IN k (`..` 1 n) ==> c k = Cx (real_of_num 0)) ∨ (∀ B : real, eventually (λ z : cart(real, tybit0(`1`)), real_ge (vector_norm (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)))) B) at_infinity[tybit0(`1`)])
  #|thm COMPLEX_POLYFUN_ROOTBOUND = |- ∀ n : num, ∀ c : num -> cart(real, tybit0(`1`)), ¬(∀ i : num, IN i (`..` 0 n) ==> c i = Cx (real_of_num 0)) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = Cx (real_of_num 0)) z)) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%2` (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = Cx (real_of_num 0)) z)) <= n
  #|thm COMPLEX_POLYFUN_FINITE_ROOTS = |- ∀ n : num, ∀ c : num -> cart(real, tybit0(`1`)), FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ x : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow x i)) = Cx (real_of_num 0)) x)) <=> (∃ i : num, IN i (`..` 0 n) ∧ ¬(c i = Cx (real_of_num 0)))
  #|thm COMPLEX_POLYFUN_EQ_0 = |- ∀ n : num, ∀ c : num -> cart(real, tybit0(`1`)), (∀ z : cart(real, tybit0(`1`)), vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = Cx (real_of_num 0)) <=> (∀ i : num, IN i (`..` 0 n) ==> c i = Cx (real_of_num 0))
  #|thm COMPLEX_POLYFUN_EQ_CONST = |- ∀ n : num, ∀ c : num -> cart(real, tybit0(`1`)), ∀ k : cart(real, tybit0(`1`)), (∀ z : cart(real, tybit0(`1`)), vsum (`..` 0 n) (λ i : num, complex_mul (c i) (complex_pow z i)) = k) <=> c 0 = k ∧ (∀ i : num, IN i (`..` 1 n) ==> c i = Cx (real_of_num 0))
  #|thm cproduct = |- cproduct['?1] = iterate[cart(real, tybit0(`1`)), '?1] complex_mul
  #|thm NEUTRAL_COMPLEX_MUL = |- neutral complex_mul = Cx (real_of_num 1)
  #|thm MONOIDAL_COMPLEX_MUL = |- monoidal complex_mul
  #|thm CPRODUCT_CLAUSES = |- (∀ f : '?1 -> cart(real, tybit0(`1`)), cproduct EMPTY['?1] f = Cx (real_of_num 1)) ∧ (∀ x : '?2, ∀ f : '?2 -> cart(real, tybit0(`1`)), ∀ s : '?2 -> bool, FINITE s ==> cproduct (INSERT x s) f = COND (IN x s) (cproduct s f) (complex_mul (f x) (cproduct s f)))
  #|thm CPRODUCT_EQ_0 = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> (cproduct s f = Cx (real_of_num 0) <=> (∃ x : '?1, IN x s ∧ f x = Cx (real_of_num 0)))
  #|thm CPRODUCT_INV = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cproduct s (λ x : '?1, complex_inv (f x)) = complex_inv (cproduct s f)
  #|thm CPRODUCT_MUL = |- ∀ f g : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cproduct s (λ x : '?1, complex_mul (f x) (g x)) = complex_mul (cproduct s f) (cproduct s g)
  #|thm CPRODUCT_EQ_1 = |- ∀ f : 'A -> cart(real, tybit0(`1`)), ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = Cx (real_of_num 1)) ==> cproduct s f = Cx (real_of_num 1)
  #|thm CPRODUCT_1 = |- ∀ s : '?1 -> bool, cproduct s (λ n : '?1, Cx (real_of_num 1)) = Cx (real_of_num 1)
  #|thm CPRODUCT_POW = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, ∀ n : num, FINITE s ==> cproduct s (λ x : '?1, complex_pow (f x) n) = complex_pow (cproduct s f) n
  #|thm NORM_CPRODUCT = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> vector_norm (cproduct s f) = product s (λ x : '?1, vector_norm (f x))
  #|thm CPRODUCT_EQ = |- ∀ f g : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, (∀ x : '?1, IN x s ==> f x = g x) ==> cproduct s f = cproduct s g
  #|thm CPRODUCT_SING = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ x : '?1, cproduct (INSERT x EMPTY['?1]) f = f x
  #|thm CPRODUCT_CLAUSES_NUMSEG = [f : num -> cart(real, tybit0(`1`))] |- (∀ m : num, cproduct (`..` m 0) f = COND (m = 0) (f 0) (Cx (real_of_num 1))) ∧ (∀ m n : num, cproduct (`..` m (SUC n)) f = COND (m <= SUC n) (complex_mul (cproduct (`..` m n) f) (f (SUC n))) (cproduct (`..` m n) f))
  #|thm CPRODUCT_CLAUSES_RIGHT = |- ∀ f : num -> cart(real, tybit0(`1`)), ∀ m n : num, 0 < n ∧ m <= n ==> cproduct (`..` m n) f = complex_mul (cproduct (`..` m (n - 1)) f) (f n)
  #|thm CPRODUCT_CLAUSES_LEFT = |- ∀ f : num -> cart(real, tybit0(`1`)), ∀ m n : num, m <= n ==> cproduct (`..` m n) f = complex_mul (f m) (cproduct (`..` (m + 1) n) f)
  #|thm CPRODUCT_IMAGE = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> cproduct (IMAGE f s) g = cproduct s (o g f)
  #|thm CPRODUCT_OFFSET = [n : num] |- ∀ f : num -> cart(real, tybit0(`1`)), ∀ m p : num, cproduct (`..` (m + p) (n + p)) f = cproduct (`..` m n) (λ i : num, f (i + p))
  #|thm CPRODUCT_CONST = |- ∀ c : cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cproduct s (λ x : '?1, c) = complex_pow c (CARD s)
  #|thm CPRODUCT_CONST_NUMSEG = |- ∀ c : cart(real, tybit0(`1`)), ∀ m n : num, cproduct (`..` m n) (λ x : num, c) = complex_pow c (n + 1 - m)
  #|thm CPRODUCT_PAIR = |- ∀ f : num -> cart(real, tybit0(`1`)), ∀ m n : num, cproduct (`..` (2 * m) (2 * n + 1)) f = cproduct (`..` m n) (λ i : num, complex_mul (f (2 * i)) (f (2 * i + 1)))
  #|thm CPRODUCT_REFLECT = |- ∀ x : num -> cart(real, tybit0(`1`)), ∀ m n : num, cproduct (`..` m n) x = COND (n < m) (Cx (real_of_num 1)) (cproduct (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm CNJ_CPRODUCT = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cnj (cproduct s f) = cproduct s (λ i : '?1, cnj (f i))
  #|thm CX_PRODUCT = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> Cx (product s f) = cproduct s (λ i : '?1, Cx (f i))
  #|thm CPRODUCT_SUPERSET = |- ∀ f : 'A -> cart(real, tybit0(`1`)), ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = Cx (real_of_num 1)) ==> cproduct v f = cproduct u f
  #|thm CPRODUCT_UNION = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> cproduct (UNION s t) f = complex_mul (cproduct s f) (cproduct t f)
  #|
  #|state pair_def RE_DEF
  #|state pair_def IM_DEF
  #|state pair_def complex
  #|state pair_def CX_DEF
  #|state pair_def ii
  #|state pair_def complex_mul
  #|state pair_def complex_inv
  #|state pair_def complex_div
  #|state pair_def (|- complex_pow = `@` (λ complex_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> cart(real, tybit0(`1`)) -> num -> cart(real, tybit0(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ x : cart(real, tybit0(`1`)), complex_pow _v1 x 0 = Cx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow _v1 x (SUC n) = complex_mul x (complex_pow _v1 x n))) (99, 111, 109, 112, 108, 101, 120, 95, 112, 111, 119))
  #|state pair_def complex_pow
  #|state pair_def cnj
  #|state pair_def csqrt
  #|state pair_def real
  #|state pair_def cproduct
  #|state spec ["complex_pow"] (|- ∃ complex_pow : cart(real, tybit0(`1`)) -> num -> cart(real, tybit0(`1`)), (∀ x : cart(real, tybit0(`1`)), complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n))) => (|- (∀ x : cart(real, tybit0(`1`)), complex_pow x 0 = Cx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(`1`)), ∀ n : num, complex_pow x (SUC n) = complex_mul x (complex_pow x n)))

///|
fn init {
  @theory.register_interface("Multivariate/complexes", theory_interface)
}
