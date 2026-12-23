// Checked-in human-readable theory interface for Multivariate/transcendentals.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/transcendentals`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/transcendentals"
  #|
  #|const cexp : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const ccos : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const csin : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const exp : real -> real
  #|const sin : real -> real
  #|const cos : real -> real
  #|const log : real -> real
  #|const pi : real
  #|const Arg : cart(real, tybit0(`1`)) -> real
  #|const rotate2d : real -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const ctan : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const tan : real -> real
  #|const clog : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const cpow : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const unwinding : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const catn : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const atn : real -> real
  #|const casn : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const cacs : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const asn : real -> real
  #|const acs : real -> real
  #|const root : num -> real -> real
  #|const rpow : real -> real -> real
  #|
  #|def cexp = (λ _v1 : cart(real, tybit0(`1`)), infsum (from 0) (λ n : num, complex_div (complex_pow _v1 n) (Cx (real_of_num (FACT n)))))
  #|def ccos = (λ _v1 : cart(real, tybit0(`1`)), complex_div (vector_add (cexp (complex_mul ii _v1)) (cexp (complex_mul (vector_neg ii) _v1))) (Cx (real_of_num 2)))
  #|def csin = (λ _v1 : cart(real, tybit0(`1`)), complex_div (vector_sub (cexp (complex_mul ii _v1)) (cexp (complex_mul (vector_neg ii) _v1))) (complex_mul (Cx (real_of_num 2)) ii))
  #|def exp = (λ _v1 : real, Re (cexp (Cx _v1)))
  #|def sin = (λ _v1 : real, Re (csin (Cx _v1)))
  #|def cos = (λ _v1 : real, Re (ccos (Cx _v1)))
  #|def log = (λ _v1 : real, `@` (λ x : real, exp x = _v1))
  #|def pi = `@` (λ p : real, real_lt (real_of_num 0) p ∧ sin p = real_of_num 0 ∧ (∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x p ==> ¬(sin x = real_of_num 0)))
  #|def Arg = (λ _v1 : cart(real, tybit0(`1`)), COND (_v1 = Cx (real_of_num 0)) (real_of_num 0) (`@` (λ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ _v1 = complex_mul (Cx (vector_norm _v1)) (cexp (complex_mul ii (Cx t))))))
  #|def rotate2d = (λ _v1 : real, λ _v2 : cart(real, tybit0(`1`)), vector[real, tybit0(`1`)] (CONS (real_sub (real_mul (`$` _v2 1) (cos _v1)) (real_mul (`$` _v2 2) (sin _v1))) (CONS (real_add (real_mul (`$` _v2 1) (sin _v1)) (real_mul (`$` _v2 2) (cos _v1))) NIL[real])))
  #|def ctan = (λ _v1 : cart(real, tybit0(`1`)), complex_div (csin _v1) (ccos _v1))
  #|def tan = (λ _v1 : real, Re (ctan (Cx _v1)))
  #|def clog = (λ _v1 : cart(real, tybit0(`1`)), `@` (λ w : cart(real, tybit0(`1`)), cexp w = _v1 ∧ real_lt (real_neg pi) (Im w) ∧ real_le (Im w) pi))
  #|def cpow = (λ _v1 _v2 : cart(real, tybit0(`1`)), COND (_v1 = Cx (real_of_num 0)) (Cx (real_of_num 0)) (cexp (complex_mul _v2 (clog _v1))))
  #|def unwinding = (λ _v1 : cart(real, tybit0(`1`)), complex_div (vector_sub _v1 (clog (cexp _v1))) (complex_mul (Cx (real_mul (real_of_num 2) pi)) ii))
  #|def catn = (λ _v1 : cart(real, tybit0(`1`)), complex_mul (complex_div ii (Cx (real_of_num 2))) (clog (complex_div (vector_sub (Cx (real_of_num 1)) (complex_mul ii _v1)) (vector_add (Cx (real_of_num 1)) (complex_mul ii _v1)))))
  #|def atn = (λ _v1 : real, Re (catn (Cx _v1)))
  #|def casn = (λ _v1 : cart(real, tybit0(`1`)), complex_mul (vector_neg ii) (clog (vector_add (complex_mul ii _v1) (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow _v1 2))))))
  #|def cacs = (λ _v1 : cart(real, tybit0(`1`)), complex_mul (vector_neg ii) (clog (vector_add _v1 (complex_mul ii (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow _v1 2)))))))
  #|def asn = (λ _v1 : real, Re (casn (Cx _v1)))
  #|def acs = (λ _v1 : real, Re (cacs (Cx _v1)))
  #|def root = (λ _v1 : num, λ _v2 : real, real_mul (real_sgn _v2) (exp (real_div (log (real_abs _v2)) (real_of_num _v1))))
  #|def rpow = (λ _v1 _v2 : real, COND (real_lt (real_of_num 0) _v1) (exp (real_mul _v2 (log _v1))) (COND (_v1 = real_of_num 0) (COND (_v2 = real_of_num 0) (real_of_num 1) (real_of_num 0)) (COND (∃ m n : num, ODD m ∧ ODD n ∧ real_abs _v2 = real_div (real_of_num m) (real_of_num n)) (real_neg (exp (real_mul _v2 (log (real_neg _v1))))) (exp (real_mul _v2 (log (real_neg _v1)))))))
  #|
  #|thm cexp = |- ∀ z : cart(real, tybit0(`1`)), cexp z = infsum (from 0) (λ n : num, complex_div (complex_pow z n) (Cx (real_of_num (FACT n))))
  #|thm CEXP_0 = |- cexp (Cx (real_of_num 0)) = Cx (real_of_num 1)
  #|thm CEXP_CONVERGES_UNIFORMLY_CAUCHY = |- ∀ R e : real, real_lt (real_of_num 0) e ∧ real_lt (real_of_num 0) R ==> (∃ N : num, ∀ m n : num, ∀ z : cart(real, tybit0(`1`)), m >= N ∧ real_le (vector_norm z) R ==> real_lt (vector_norm (vsum (`..` m n) (λ i : num, complex_div (complex_pow z i) (Cx (real_of_num (FACT i)))))) e)
  #|thm CEXP_CONVERGES = |- ∀ z : cart(real, tybit0(`1`)), sums (λ n : num, complex_div (complex_pow z n) (Cx (real_of_num (FACT n)))) (cexp z) (from 0)
  #|thm CEXP_CONVERGES_UNIQUE = |- ∀ w z : cart(real, tybit0(`1`)), sums (λ n : num, complex_div (complex_pow z n) (Cx (real_of_num (FACT n)))) w (from 0) <=> w = cexp z
  #|thm CEXP_CONVERGES_UNIFORMLY = |- ∀ R e : real, real_lt (real_of_num 0) R ∧ real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, ∀ z : cart(real, tybit0(`1`)), n >= N ∧ real_lt (vector_norm z) R ==> real_le (vector_norm (vector_sub (vsum (`..` 0 n) (λ i : num, complex_div (complex_pow z i) (Cx (real_of_num (FACT i))))) (cexp z))) e)
  #|thm HAS_COMPLEX_DERIVATIVE_CEXP = |- ∀ z : cart(real, tybit0(`1`)), has_complex_derivative cexp (cexp z) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CEXP = |- ∀ z : cart(real, tybit0(`1`)), complex_differentiable cexp (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CEXP = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), complex_differentiable cexp (within (at z) s)
  #|thm CONTINUOUS_AT_CEXP = |- ∀ z : cart(real, tybit0(`1`)), continuous cexp (at z)
  #|thm CONTINUOUS_WITHIN_CEXP = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), continuous cexp (within (at z) s)
  #|thm CONTINUOUS_ON_CEXP = |- ∀ s : cart(real, tybit0(`1`)) -> bool, continuous_on cexp s
  #|thm HOLOMORPHIC_ON_CEXP = |- ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on cexp s
  #|thm CEXP_ADD_MUL = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul (cexp (vector_add w z)) (cexp (vector_neg z)) = cexp w
  #|thm CEXP_NEG_RMUL = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cexp z) (cexp (vector_neg z)) = Cx (real_of_num 1)
  #|thm CEXP_NEG_LMUL = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cexp (vector_neg z)) (cexp z) = Cx (real_of_num 1)
  #|thm CEXP_NEG = |- ∀ z : cart(real, tybit0(`1`)), cexp (vector_neg z) = complex_inv (cexp z)
  #|thm CEXP_ADD = |- ∀ w z : cart(real, tybit0(`1`)), cexp (vector_add w z) = complex_mul (cexp w) (cexp z)
  #|thm CEXP_SUB = |- ∀ w z : cart(real, tybit0(`1`)), cexp (vector_sub w z) = complex_div (cexp w) (cexp z)
  #|thm CEXP_NZ = |- ∀ z : cart(real, tybit0(`1`)), ¬(cexp z = Cx (real_of_num 0))
  #|thm CEXP_N = |- ∀ n : num, ∀ x : cart(real, tybit0(`1`)), cexp (complex_mul (Cx (real_of_num n)) x) = complex_pow (cexp x) n
  #|thm CEXP_VSUM = |- ∀ f : '?1 -> cart(real, tybit0(`1`)), ∀ s : '?1 -> bool, FINITE s ==> cexp (vsum s f) = cproduct s (λ x : '?1, cexp (f x))
  #|thm LIM_CEXP_MINUS_1 = |- `-->` (λ z : cart(real, tybit0(`1`)), complex_div (vector_sub (cexp z) (Cx (real_of_num 1))) z) (Cx (real_of_num 1)) (at (Cx (real_of_num 0)))
  #|thm CEXP_BOUND_BLEMMA = |- ∀ B : real, (∀ z : cart(real, tybit0(`1`)), real_le (vector_norm z) (real_div (real_of_num 1) (real_of_num 2)) ==> real_le (vector_norm (cexp z)) B) ==> (∀ z : cart(real, tybit0(`1`)), real_le (vector_norm z) (real_div (real_of_num 1) (real_of_num 2)) ==> real_le (vector_norm (cexp z)) (real_add (real_of_num 1) (real_div B (real_of_num 2))))
  #|thm CEXP_BOUND_HALF = |- ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm z) (real_div (real_of_num 1) (real_of_num 2)) ==> real_le (vector_norm (cexp z)) (real_of_num 2)
  #|thm CEXP_BOUND_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm z) (real_div (real_of_num 1) (real_of_num 2)) ==> real_le (vector_norm (cexp z)) (real_add (real_of_num 1) (real_mul (real_of_num 2) (vector_norm z)))
  #|thm ccos = |- ∀ z : cart(real, tybit0(`1`)), ccos z = complex_div (vector_add (cexp (complex_mul ii z)) (cexp (complex_mul (vector_neg ii) z))) (Cx (real_of_num 2))
  #|thm csin = |- ∀ z : cart(real, tybit0(`1`)), csin z = complex_div (vector_sub (cexp (complex_mul ii z)) (cexp (complex_mul (vector_neg ii) z))) (complex_mul (Cx (real_of_num 2)) ii)
  #|thm CSIN_0 = |- csin (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CCOS_0 = |- ccos (Cx (real_of_num 0)) = Cx (real_of_num 1)
  #|thm CSIN_CIRCLE = |- ∀ z : cart(real, tybit0(`1`)), vector_add (complex_pow (csin z) 2) (complex_pow (ccos z) 2) = Cx (real_of_num 1)
  #|thm CSIN_ADD = |- ∀ w z : cart(real, tybit0(`1`)), csin (vector_add w z) = vector_add (complex_mul (csin w) (ccos z)) (complex_mul (ccos w) (csin z))
  #|thm CCOS_ADD = |- ∀ w z : cart(real, tybit0(`1`)), ccos (vector_add w z) = vector_sub (complex_mul (ccos w) (ccos z)) (complex_mul (csin w) (csin z))
  #|thm CSIN_NEG = |- ∀ z : cart(real, tybit0(`1`)), csin (vector_neg z) = vector_neg (csin z)
  #|thm CCOS_NEG = |- ∀ z : cart(real, tybit0(`1`)), ccos (vector_neg z) = ccos z
  #|thm CSIN_DOUBLE = |- ∀ z : cart(real, tybit0(`1`)), csin (complex_mul (Cx (real_of_num 2)) z) = complex_mul (Cx (real_of_num 2)) (complex_mul (csin z) (ccos z))
  #|thm CCOS_DOUBLE = |- ∀ z : cart(real, tybit0(`1`)), ccos (complex_mul (Cx (real_of_num 2)) z) = vector_sub (complex_pow (ccos z) 2) (complex_pow (csin z) 2)
  #|thm CSIN_SUB = |- ∀ w z : cart(real, tybit0(`1`)), csin (vector_sub w z) = vector_sub (complex_mul (csin w) (ccos z)) (complex_mul (ccos w) (csin z))
  #|thm CCOS_SUB = |- ∀ w z : cart(real, tybit0(`1`)), ccos (vector_sub w z) = vector_add (complex_mul (ccos w) (ccos z)) (complex_mul (csin w) (csin z))
  #|thm COMPLEX_MUL_CSIN_CSIN = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul (csin w) (csin z) = complex_div (vector_sub (ccos (vector_sub w z)) (ccos (vector_add w z))) (Cx (real_of_num 2))
  #|thm COMPLEX_MUL_CSIN_CCOS = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul (csin w) (ccos z) = complex_div (vector_add (csin (vector_add w z)) (csin (vector_sub w z))) (Cx (real_of_num 2))
  #|thm COMPLEX_MUL_CCOS_CSIN = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul (ccos w) (csin z) = complex_div (vector_sub (csin (vector_add w z)) (csin (vector_sub w z))) (Cx (real_of_num 2))
  #|thm COMPLEX_MUL_CCOS_CCOS = |- ∀ w z : cart(real, tybit0(`1`)), complex_mul (ccos w) (ccos z) = complex_div (vector_add (ccos (vector_sub w z)) (ccos (vector_add w z))) (Cx (real_of_num 2))
  #|thm COMPLEX_ADD_CSIN = |- ∀ w z : cart(real, tybit0(`1`)), vector_add (csin w) (csin z) = complex_mul (Cx (real_of_num 2)) (complex_mul (csin (complex_div (vector_add w z) (Cx (real_of_num 2)))) (ccos (complex_div (vector_sub w z) (Cx (real_of_num 2)))))
  #|thm COMPLEX_SUB_CSIN = |- ∀ w z : cart(real, tybit0(`1`)), vector_sub (csin w) (csin z) = complex_mul (Cx (real_of_num 2)) (complex_mul (csin (complex_div (vector_sub w z) (Cx (real_of_num 2)))) (ccos (complex_div (vector_add w z) (Cx (real_of_num 2)))))
  #|thm COMPLEX_ADD_CCOS = |- ∀ w z : cart(real, tybit0(`1`)), vector_add (ccos w) (ccos z) = complex_mul (Cx (real_of_num 2)) (complex_mul (ccos (complex_div (vector_add w z) (Cx (real_of_num 2)))) (ccos (complex_div (vector_sub w z) (Cx (real_of_num 2)))))
  #|thm COMPLEX_SUB_CCOS = |- ∀ w z : cart(real, tybit0(`1`)), vector_sub (ccos w) (ccos z) = complex_mul (Cx (real_of_num 2)) (complex_mul (csin (complex_div (vector_add w z) (Cx (real_of_num 2)))) (csin (complex_div (vector_sub z w) (Cx (real_of_num 2)))))
  #|thm CCOS_DOUBLE_CCOS = |- ∀ z : cart(real, tybit0(`1`)), ccos (complex_mul (Cx (real_of_num 2)) z) = vector_sub (complex_mul (Cx (real_of_num 2)) (complex_pow (ccos z) 2)) (Cx (real_of_num 1))
  #|thm CCOS_DOUBLE_CSIN = |- ∀ z : cart(real, tybit0(`1`)), ccos (complex_mul (Cx (real_of_num 2)) z) = vector_sub (Cx (real_of_num 1)) (complex_mul (Cx (real_of_num 2)) (complex_pow (csin z) 2))
  #|thm CEXP_EULER = |- ∀ z : cart(real, tybit0(`1`)), cexp (complex_mul ii z) = vector_add (ccos z) (complex_mul ii (csin z))
  #|thm DEMOIVRE = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, complex_pow (vector_add (ccos z) (complex_mul ii (csin z))) n = vector_add (ccos (complex_mul (Cx (real_of_num n)) z)) (complex_mul ii (csin (complex_mul (Cx (real_of_num n)) z)))
  #|thm exp = |- ∀ x : real, exp x = Re (cexp (Cx x))
  #|thm CNJ_CEXP = |- ∀ z : cart(real, tybit0(`1`)), cnj (cexp z) = cexp (cnj z)
  #|thm REAL_EXP = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (cexp z)
  #|thm CX_EXP = |- ∀ x : real, Cx (exp x) = cexp (Cx x)
  #|thm REAL_EXP_ADD = |- ∀ x y : real, exp (real_add x y) = real_mul (exp x) (exp y)
  #|thm REAL_EXP_0 = |- exp (real_of_num 0) = real_of_num 1
  #|thm REAL_EXP_ADD_MUL = |- ∀ x y : real, real_mul (exp (real_add x y)) (exp (real_neg x)) = exp y
  #|thm REAL_EXP_NEG_MUL = |- ∀ x : real, real_mul (exp x) (exp (real_neg x)) = real_of_num 1
  #|thm REAL_EXP_NEG_MUL2 = |- ∀ x : real, real_mul (exp (real_neg x)) (exp x) = real_of_num 1
  #|thm REAL_EXP_NEG = |- ∀ x : real, exp (real_neg x) = real_inv (exp x)
  #|thm REAL_EXP_N = |- ∀ n : num, ∀ x : real, exp (real_mul (real_of_num n) x) = real_pow (exp x) n
  #|thm REAL_EXP_SUB = |- ∀ x y : real, exp (real_sub x y) = real_div (exp x) (exp y)
  #|thm REAL_EXP_NZ = |- ∀ x : real, ¬(exp x = real_of_num 0)
  #|thm REAL_EXP_POS_LE = |- ∀ x : real, real_le (real_of_num 0) (exp x)
  #|thm REAL_EXP_POS_LT = |- ∀ x : real, real_lt (real_of_num 0) (exp x)
  #|thm REAL_EXP_LE_X = |- ∀ x : real, real_le (real_add (real_of_num 1) x) (exp x)
  #|thm REAL_EXP_LT_1 = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 1) (exp x)
  #|thm REAL_EXP_MONO_IMP = |- ∀ x y : real, real_lt x y ==> real_lt (exp x) (exp y)
  #|thm REAL_EXP_MONO_LT = |- ∀ x y : real, real_lt (exp x) (exp y) <=> real_lt x y
  #|thm REAL_EXP_MONO_LE = |- ∀ x y : real, real_le (exp x) (exp y) <=> real_le x y
  #|thm REAL_EXP_INJ = |- ∀ x y : real, exp x = exp y <=> x = y
  #|thm REAL_EXP_EQ_1 = |- ∀ x : real, exp x = real_of_num 1 <=> x = real_of_num 0
  #|thm REAL_ABS_EXP = |- ∀ x : real, real_abs (exp x) = exp x
  #|thm REAL_EXP_SUM = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> exp (sum s f) = product s (λ x : '?1, exp (f x))
  #|thm REAL_EXP_BOUND_LEMMA = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_inv (real_of_num 2)) ==> real_le (exp x) (real_add (real_of_num 1) (real_mul (real_of_num 2) x))
  #|thm sin = |- ∀ x : real, sin x = Re (csin (Cx x))
  #|thm cos = |- ∀ x : real, cos x = Re (ccos (Cx x))
  #|thm CNJ_CSIN = |- ∀ z : cart(real, tybit0(`1`)), cnj (csin z) = csin (cnj z)
  #|thm CNJ_CCOS = |- ∀ z : cart(real, tybit0(`1`)), cnj (ccos z) = ccos (cnj z)
  #|thm REAL_SIN = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (csin z)
  #|thm REAL_COS = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (ccos z)
  #|thm CX_SIN = |- ∀ x : real, Cx (sin x) = csin (Cx x)
  #|thm CX_COS = |- ∀ x : real, Cx (cos x) = ccos (Cx x)
  #|thm HAS_COMPLEX_DERIVATIVE_CSIN = |- ∀ z : cart(real, tybit0(`1`)), has_complex_derivative csin (ccos z) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CSIN = |- ∀ z : cart(real, tybit0(`1`)), complex_differentiable csin (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CSIN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), complex_differentiable csin (within (at z) s)
  #|thm HAS_COMPLEX_DERIVATIVE_CCOS = |- ∀ z : cart(real, tybit0(`1`)), has_complex_derivative ccos (vector_neg (csin z)) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CCOS = |- ∀ z : cart(real, tybit0(`1`)), complex_differentiable ccos (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CCOS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), complex_differentiable ccos (within (at z) s)
  #|thm CONTINUOUS_AT_CSIN = |- ∀ z : cart(real, tybit0(`1`)), continuous csin (at z)
  #|thm CONTINUOUS_WITHIN_CSIN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), continuous csin (within (at z) s)
  #|thm CONTINUOUS_ON_CSIN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, continuous_on csin s
  #|thm HOLOMORPHIC_ON_CSIN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on csin s
  #|thm CONTINUOUS_AT_CCOS = |- ∀ z : cart(real, tybit0(`1`)), continuous ccos (at z)
  #|thm CONTINUOUS_WITHIN_CCOS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), continuous ccos (within (at z) s)
  #|thm CONTINUOUS_ON_CCOS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, continuous_on ccos s
  #|thm HOLOMORPHIC_ON_CCOS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on ccos s
  #|thm SIN_0 = |- sin (real_of_num 0) = real_of_num 0
  #|thm COS_0 = |- cos (real_of_num 0) = real_of_num 1
  #|thm SIN_CIRCLE = |- ∀ x : real, real_add (real_pow (sin x) 2) (real_pow (cos x) 2) = real_of_num 1
  #|thm SIN_ADD = |- ∀ x y : real, sin (real_add x y) = real_add (real_mul (sin x) (cos y)) (real_mul (cos x) (sin y))
  #|thm COS_ADD = |- ∀ x y : real, cos (real_add x y) = real_sub (real_mul (cos x) (cos y)) (real_mul (sin x) (sin y))
  #|thm SIN_NEG = |- ∀ x : real, sin (real_neg x) = real_neg (sin x)
  #|thm COS_NEG = |- ∀ x : real, cos (real_neg x) = cos x
  #|thm SIN_DOUBLE = |- ∀ x : real, sin (real_mul (real_of_num 2) x) = real_mul (real_of_num 2) (real_mul (sin x) (cos x))
  #|thm COS_DOUBLE = |- ∀ x : real, cos (real_mul (real_of_num 2) x) = real_sub (real_pow (cos x) 2) (real_pow (sin x) 2)
  #|thm COS_DOUBLE_COS = |- ∀ x : real, cos (real_mul (real_of_num 2) x) = real_sub (real_mul (real_of_num 2) (real_pow (cos x) 2)) (real_of_num 1)
  #|thm SIN_BOUND = |- ∀ x : real, real_le (real_abs (sin x)) (real_of_num 1)
  #|thm COS_BOUND = |- ∀ x : real, real_le (real_abs (cos x)) (real_of_num 1)
  #|thm SIN_BOUNDS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) (sin x) ∧ real_le (sin x) (real_of_num 1)
  #|thm COS_BOUNDS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) (cos x) ∧ real_le (cos x) (real_of_num 1)
  #|thm COS_ABS = |- ∀ x : real, cos (real_abs x) = cos x
  #|thm SIN_SUB = |- ∀ w z : real, sin (real_sub w z) = real_sub (real_mul (sin w) (cos z)) (real_mul (cos w) (sin z))
  #|thm COS_SUB = |- ∀ w z : real, cos (real_sub w z) = real_add (real_mul (cos w) (cos z)) (real_mul (sin w) (sin z))
  #|thm REAL_MUL_SIN_SIN = |- ∀ x y : real, real_mul (sin x) (sin y) = real_div (real_sub (cos (real_sub x y)) (cos (real_add x y))) (real_of_num 2)
  #|thm REAL_MUL_SIN_COS = |- ∀ x y : real, real_mul (sin x) (cos y) = real_div (real_add (sin (real_add x y)) (sin (real_sub x y))) (real_of_num 2)
  #|thm REAL_MUL_COS_SIN = |- ∀ x y : real, real_mul (cos x) (sin y) = real_div (real_sub (sin (real_add x y)) (sin (real_sub x y))) (real_of_num 2)
  #|thm REAL_MUL_COS_COS = |- ∀ x y : real, real_mul (cos x) (cos y) = real_div (real_add (cos (real_sub x y)) (cos (real_add x y))) (real_of_num 2)
  #|thm REAL_ADD_SIN = |- ∀ x y : real, real_add (sin x) (sin y) = real_mul (real_of_num 2) (real_mul (sin (real_div (real_add x y) (real_of_num 2))) (cos (real_div (real_sub x y) (real_of_num 2))))
  #|thm REAL_SUB_SIN = |- ∀ x y : real, real_sub (sin x) (sin y) = real_mul (real_of_num 2) (real_mul (sin (real_div (real_sub x y) (real_of_num 2))) (cos (real_div (real_add x y) (real_of_num 2))))
  #|thm REAL_ADD_COS = |- ∀ x y : real, real_add (cos x) (cos y) = real_mul (real_of_num 2) (real_mul (cos (real_div (real_add x y) (real_of_num 2))) (cos (real_div (real_sub x y) (real_of_num 2))))
  #|thm REAL_SUB_COS = |- ∀ x y : real, real_sub (cos x) (cos y) = real_mul (real_of_num 2) (real_mul (sin (real_div (real_add x y) (real_of_num 2))) (sin (real_div (real_sub y x) (real_of_num 2))))
  #|thm COS_DOUBLE_SIN = |- ∀ x : real, cos (real_mul (real_of_num 2) x) = real_sub (real_of_num 1) (real_mul (real_of_num 2) (real_pow (sin x) 2))
  #|thm EULER = |- ∀ z : cart(real, tybit0(`1`)), cexp z = complex_mul (Cx (exp (Re z))) (vector_add (Cx (cos (Im z))) (complex_mul ii (Cx (sin (Im z)))))
  #|thm RE_CEXP = |- ∀ z : cart(real, tybit0(`1`)), Re (cexp z) = real_mul (exp (Re z)) (cos (Im z))
  #|thm IM_CEXP = |- ∀ z : cart(real, tybit0(`1`)), Im (cexp z) = real_mul (exp (Re z)) (sin (Im z))
  #|thm RE_CSIN = |- ∀ z : cart(real, tybit0(`1`)), Re (csin z) = real_mul (real_div (real_add (exp (Im z)) (exp (real_neg (Im z)))) (real_of_num 2)) (sin (Re z))
  #|thm IM_CSIN = |- ∀ z : cart(real, tybit0(`1`)), Im (csin z) = real_mul (real_div (real_sub (exp (Im z)) (exp (real_neg (Im z)))) (real_of_num 2)) (cos (Re z))
  #|thm RE_CCOS = |- ∀ z : cart(real, tybit0(`1`)), Re (ccos z) = real_mul (real_div (real_add (exp (Im z)) (exp (real_neg (Im z)))) (real_of_num 2)) (cos (Re z))
  #|thm IM_CCOS = |- ∀ z : cart(real, tybit0(`1`)), Im (ccos z) = real_mul (real_div (real_sub (exp (real_neg (Im z))) (exp (Im z))) (real_of_num 2)) (sin (Re z))
  #|thm IVT_INCREASING_RE = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> continuous f (at (Cx x))) ∧ real_le (Re (f (Cx a))) y ∧ real_le y (Re (f (Cx b))) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ Re (f (Cx x)) = y)
  #|thm IVT_DECREASING_RE = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> continuous f (at (Cx x))) ∧ real_le (Re (f (Cx b))) y ∧ real_le y (Re (f (Cx a))) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ Re (f (Cx x)) = y)
  #|thm IVT_INCREASING_IM = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> continuous f (at (Cx x))) ∧ real_le (Im (f (Cx a))) y ∧ real_le y (Im (f (Cx b))) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ Im (f (Cx x)) = y)
  #|thm IVT_DECREASING_IM = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> continuous f (at (Cx x))) ∧ real_le (Im (f (Cx b))) y ∧ real_le y (Im (f (Cx a))) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ Im (f (Cx x)) = y)
  #|thm log_def = |- ∀ y : real, log y = `@` (λ x : real, exp x = y)
  #|thm EXP_LOG = |- ∀ x : real, real_lt (real_of_num 0) x ==> exp (log x) = x
  #|thm LOG_EXP = |- ∀ x : real, log (exp x) = x
  #|thm REAL_EXP_LOG = |- ∀ x : real, exp (log x) = x <=> real_lt (real_of_num 0) x
  #|thm LOG_MUL = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> log (real_mul x y) = real_add (log x) (log y)
  #|thm LOG_INJ = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (log x = log y <=> x = y)
  #|thm LOG_1 = |- log (real_of_num 1) = real_of_num 0
  #|thm LOG_INV = |- ∀ x : real, real_lt (real_of_num 0) x ==> log (real_inv x) = real_neg (log x)
  #|thm LOG_DIV = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> log (real_div x y) = real_sub (log x) (log y)
  #|thm LOG_MONO_LT = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (real_lt (log x) (log y) <=> real_lt x y)
  #|thm LOG_MONO_LT_IMP = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt x y ==> real_lt (log x) (log y)
  #|thm LOG_MONO_LT_REV = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ∧ real_lt (log x) (log y) ==> real_lt x y
  #|thm LOG_MONO_LE = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> (real_le (log x) (log y) <=> real_le x y)
  #|thm LOG_MONO_LE_IMP = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_le x y ==> real_le (log x) (log y)
  #|thm LOG_MONO_LE_REV = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ∧ real_le (log x) (log y) ==> real_le x y
  #|thm LOG_POW = |- ∀ n : num, ∀ x : real, real_lt (real_of_num 0) x ==> log (real_pow x n) = real_mul (real_of_num n) (log x)
  #|thm LOG_LE_STRONG = |- ∀ x : real, real_lt (real_of_num 0) (real_add (real_of_num 1) x) ==> real_le (log (real_add (real_of_num 1) x)) x
  #|thm LOG_LE = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (log (real_add (real_of_num 1) x)) x
  #|thm LOG_LT_X = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (log x) x
  #|thm LOG_POS = |- ∀ x : real, real_le (real_of_num 1) x ==> real_le (real_of_num 0) (log x)
  #|thm LOG_POS_LT = |- ∀ x : real, real_lt (real_of_num 1) x ==> real_lt (real_of_num 0) (log x)
  #|thm LOG_PRODUCT = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> real_lt (real_of_num 0) (f x)) ==> log (product s f) = sum s (λ x : 'A, log (f x))
  #|thm SIN_NEARZERO = |- ∃ x : real, real_lt (real_of_num 0) x ∧ (∀ y : real, real_lt (real_of_num 0) y ∧ real_le y x ==> real_lt (real_of_num 0) (sin y))
  #|thm SIN_NONTRIVIAL = |- ∃ x : real, real_lt (real_of_num 0) x ∧ ¬(sin x = real_of_num 0)
  #|thm COS_NONTRIVIAL = |- ∃ x : real, real_lt (real_of_num 0) x ∧ ¬(cos x = real_of_num 1)
  #|thm COS_DOUBLE_BOUND = |- ∀ x : real, real_le (real_of_num 0) (cos x) ==> real_le (real_mul (real_of_num 2) (real_sub (real_of_num 1) (cos x))) (real_sub (real_of_num 1) (cos (real_mul (real_of_num 2) x)))
  #|thm COS_GOESNEGATIVE_LEMMA = |- ∀ x : real, real_lt (cos x) (real_of_num 1) ==> (∃ n : num, real_lt (cos (real_mul (real_pow (real_of_num 2) n) x)) (real_of_num 0))
  #|thm COS_GOESNEGATIVE = |- ∃ x : real, real_lt (real_of_num 0) x ∧ real_lt (cos x) (real_of_num 0)
  #|thm COS_HASZERO = |- ∃ x : real, real_lt (real_of_num 0) x ∧ cos x = real_of_num 0
  #|thm SIN_HASZERO = |- ∃ x : real, real_lt (real_of_num 0) x ∧ sin x = real_of_num 0
  #|thm SIN_HASZERO_MINIMAL = |- ∃ p : real, real_lt (real_of_num 0) p ∧ sin p = real_of_num 0 ∧ (∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x p ==> ¬(sin x = real_of_num 0))
  #|thm pi = |- pi = `@` (λ p : real, real_lt (real_of_num 0) p ∧ sin p = real_of_num 0 ∧ (∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x p ==> ¬(sin x = real_of_num 0)))
  #|thm PI_WORKS = |- real_lt (real_of_num 0) pi ∧ sin pi = real_of_num 0 ∧ (∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x pi ==> ¬(sin x = real_of_num 0))
  #|thm PI_POS = |- real_lt (real_of_num 0) pi
  #|thm PI_POS_LE = |- real_le (real_of_num 0) pi
  #|thm PI_NZ = |- ¬(pi = real_of_num 0)
  #|thm REAL_ABS_PI = |- real_abs pi = pi
  #|thm SIN_PI = |- sin pi = real_of_num 0
  #|thm SIN_POS_PI = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x pi ==> real_lt (real_of_num 0) (sin x)
  #|thm COS_PI2 = |- cos (real_div pi (real_of_num 2)) = real_of_num 0
  #|thm COS_PI = |- cos pi = real_neg (real_of_num 1)
  #|thm SIN_PI2 = |- sin (real_div pi (real_of_num 2)) = real_of_num 1
  #|thm SIN_COS = |- ∀ x : real, sin x = cos (real_sub (real_div pi (real_of_num 2)) x)
  #|thm COS_SIN = |- ∀ x : real, cos x = sin (real_sub (real_div pi (real_of_num 2)) x)
  #|thm SIN_PERIODIC_PI = |- ∀ x : real, sin (real_add x pi) = real_neg (sin x)
  #|thm COS_PERIODIC_PI = |- ∀ x : real, cos (real_add x pi) = real_neg (cos x)
  #|thm SIN_PERIODIC = |- ∀ x : real, sin (real_add x (real_mul (real_of_num 2) pi)) = sin x
  #|thm COS_PERIODIC = |- ∀ x : real, cos (real_add x (real_mul (real_of_num 2) pi)) = cos x
  #|thm SIN_NPI = |- ∀ n : num, sin (real_mul (real_of_num n) pi) = real_of_num 0
  #|thm COS_NPI = |- ∀ n : num, cos (real_mul (real_of_num n) pi) = real_pow (real_neg (real_of_num 1)) n
  #|thm COS_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (cos x)
  #|thm SIN_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (sin x)
  #|thm COS_POS_PI = |- ∀ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (cos x)
  #|thm COS_POS_PI_LE = |- ∀ x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ==> real_le (real_of_num 0) (cos x)
  #|thm SIN_POS_PI_LE = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x pi ==> real_le (real_of_num 0) (sin x)
  #|thm SIN_PIMUL_EQ_0 = |- ∀ n : real, sin (real_mul n pi) = real_of_num 0 <=> integer n
  #|thm SIN_EQ_0 = |- ∀ x : real, sin x = real_of_num 0 <=> (∃ n : real, integer n ∧ x = real_mul n pi)
  #|thm COS_EQ_0 = |- ∀ x : real, cos x = real_of_num 0 <=> (∃ n : real, integer n ∧ x = real_mul (real_add n (real_div (real_of_num 1) (real_of_num 2))) pi)
  #|thm SIN_ZERO_PI = |- ∀ x : real, sin x = real_of_num 0 <=> (∃ n : num, x = real_mul (real_of_num n) pi) ∨ (∃ n : num, x = real_neg (real_mul (real_of_num n) pi))
  #|thm COS_ZERO_PI = |- ∀ x : real, cos x = real_of_num 0 <=> (∃ n : num, x = real_mul (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))) pi) ∨ (∃ n : num, x = real_neg (real_mul (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))) pi))
  #|thm SIN_ZERO = |- ∀ x : real, sin x = real_of_num 0 <=> (∃ n : num, EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2))) ∨ (∃ n : num, EVEN n ∧ x = real_neg (real_mul (real_of_num n) (real_div pi (real_of_num 2))))
  #|thm COS_ZERO = |- ∀ x : real, cos x = real_of_num 0 <=> (∃ n : num, ¬EVEN n ∧ x = real_mul (real_of_num n) (real_div pi (real_of_num 2))) ∨ (∃ n : num, ¬EVEN n ∧ x = real_neg (real_mul (real_of_num n) (real_div pi (real_of_num 2))))
  #|thm COS_ONE_2PI = |- ∀ x : real, cos x = real_of_num 1 <=> (∃ n : num, x = real_mul (real_of_num n) (real_mul (real_of_num 2) pi)) ∨ (∃ n : num, x = real_neg (real_mul (real_of_num n) (real_mul (real_of_num 2) pi)))
  #|thm SIN_COS_SQRT = |- ∀ x : real, real_le (real_of_num 0) (sin x) ==> sin x = sqrt (real_sub (real_of_num 1) (real_pow (cos x) 2))
  #|thm SIN_EQ_0_PI = |- ∀ x : real, real_lt (real_neg pi) x ∧ real_lt x pi ∧ sin x = real_of_num 0 ==> x = real_of_num 0
  #|thm COS_TREBLE_COS = |- ∀ x : real, cos (real_mul (real_of_num 3) x) = real_sub (real_mul (real_of_num 4) (real_pow (cos x) 3)) (real_mul (real_of_num 3) (cos x))
  #|thm COS_PI6 = |- cos (real_div pi (real_of_num 6)) = real_div (sqrt (real_of_num 3)) (real_of_num 2)
  #|thm SIN_PI6 = |- sin (real_div pi (real_of_num 6)) = real_div (real_of_num 1) (real_of_num 2)
  #|thm SIN_POS_PI_REV = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_mul (real_of_num 2) pi) ∧ real_lt (real_of_num 0) (sin x) ==> real_lt (real_of_num 0) x ∧ real_lt x pi
  #|thm SIN_PI3 = |- sin (real_div pi (real_of_num 3)) = real_div (sqrt (real_of_num 3)) (real_of_num 2)
  #|thm COS_PI3 = |- cos (real_div pi (real_of_num 3)) = real_div (real_of_num 1) (real_of_num 2)
  #|thm CEXP_II_PI = |- cexp (complex_mul ii (Cx pi)) = vector_neg (Cx (real_of_num 1))
  #|thm SIN_TOTAL_POS = |- ∀ y : real, real_le (real_of_num 0) y ∧ real_le y (real_of_num 1) ==> (∃ x : real, real_le (real_of_num 0) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ sin x = y)
  #|thm SINCOS_TOTAL_PI2 = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_add (real_pow x 2) (real_pow y 2) = real_of_num 1 ==> (∃ t : real, real_le (real_of_num 0) t ∧ real_le t (real_div pi (real_of_num 2)) ∧ x = cos t ∧ y = sin t)
  #|thm SINCOS_TOTAL_PI = |- ∀ x y : real, real_le (real_of_num 0) y ∧ real_add (real_pow x 2) (real_pow y 2) = real_of_num 1 ==> (∃ t : real, real_le (real_of_num 0) t ∧ real_le t pi ∧ x = cos t ∧ y = sin t)
  #|thm SINCOS_TOTAL_2PI = |- ∀ x y : real, real_add (real_pow x 2) (real_pow y 2) = real_of_num 1 ==> (∃ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ x = cos t ∧ y = sin t)
  #|thm CIRCLE_SINCOS = |- ∀ x y : real, real_add (real_pow x 2) (real_pow y 2) = real_of_num 1 ==> (∃ t : real, x = cos t ∧ y = sin t)
  #|thm CX_PI_NZ = |- ¬(Cx pi = Cx (real_of_num 0))
  #|thm COMPLEX_UNIMODULAR_POLAR = |- ∀ z : cart(real, tybit0(`1`)), vector_norm z = real_of_num 1 ==> (∃ x : real, z = complex (cos x, sin x))
  #|thm SIN_INTEGER_2PI = |- ∀ n : real, integer n ==> sin (real_mul (real_mul (real_of_num 2) pi) n) = real_of_num 0
  #|thm SIN_INTEGER_PI = |- ∀ n : real, integer n ==> sin (real_mul n pi) = real_of_num 0
  #|thm COS_INTEGER_2PI = |- ∀ n : real, integer n ==> cos (real_mul (real_mul (real_of_num 2) pi) n) = real_of_num 1
  #|thm SINCOS_PRINCIPAL_VALUE = |- ∀ x : real, ∃ y : real, (real_lt (real_neg pi) y ∧ real_le y pi) ∧ sin y = sin x ∧ cos y = cos x
  #|thm CEXP_COMPLEX = |- ∀ r t : real, cexp (complex (r, t)) = complex_mul (Cx (exp r)) (complex (cos t, sin t))
  #|thm NORM_COSSIN = |- ∀ t : real, vector_norm (complex (cos t, sin t)) = real_of_num 1
  #|thm NORM_CEXP = |- ∀ z : cart(real, tybit0(`1`)), vector_norm (cexp z) = exp (Re z)
  #|thm NORM_CEXP_II = |- ∀ t : real, vector_norm (cexp (complex_mul ii (Cx t))) = real_of_num 1
  #|thm NORM_CEXP_IMAGINARY = |- ∀ z : cart(real, tybit0(`1`)), vector_norm (cexp z) = real_of_num 1 ==> Re z = real_of_num 0
  #|thm CEXP_EQ_1 = |- ∀ z : cart(real, tybit0(`1`)), cexp z = Cx (real_of_num 1) <=> Re z = real_of_num 0 ∧ (∃ n : real, integer n ∧ Im z = real_mul (real_of_num 2) (real_mul n pi))
  #|thm CEXP_EQ = |- ∀ w z : cart(real, tybit0(`1`)), cexp w = cexp z <=> (∃ n : real, integer n ∧ w = vector_add z (complex_mul (Cx (real_mul (real_of_num 2) (real_mul n pi))) ii))
  #|thm COMPLEX_EQ_CEXP = |- ∀ w z : cart(real, tybit0(`1`)), real_lt (real_abs (real_sub (Im w) (Im z))) (real_mul (real_of_num 2) pi) ∧ cexp w = cexp z ==> w = z
  #|thm CEXP_INTEGER_2PI = |- ∀ n : real, integer n ==> cexp (complex_mul (Cx (real_mul (real_of_num 2) (real_mul n pi))) ii) = Cx (real_of_num 1)
  #|thm CEXP_LIPSCHITZ_BOUNDED = |- ∀ M : real, ∀ a b : cart(real, tybit0(`1`)), real_le (vector_norm a) M ∧ real_le (vector_norm b) M ==> real_le (vector_norm (vector_sub (cexp a) (cexp b))) (real_mul (exp M) (vector_norm (vector_sub a b)))
  #|thm SIN_COS_EQ = |- ∀ x y : real, sin y = sin x ∧ cos y = cos x <=> (∃ n : real, integer n ∧ y = real_add x (real_mul (real_of_num 2) (real_mul n pi)))
  #|thm SIN_COS_INJ = |- ∀ x y : real, sin x = sin y ∧ cos x = cos y ∧ real_lt (real_abs (real_sub x y)) (real_mul (real_of_num 2) pi) ==> x = y
  #|thm CEXP_II_NE_1 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_mul (real_of_num 2) pi) ==> ¬(cexp (complex_mul ii (Cx x)) = Cx (real_of_num 1))
  #|thm CSIN_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), csin z = Cx (real_of_num 0) <=> (∃ n : real, integer n ∧ z = Cx (real_mul n pi))
  #|thm CCOS_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), ccos z = Cx (real_of_num 0) <=> (∃ n : real, integer n ∧ z = Cx (real_mul (real_add n (real_div (real_of_num 1) (real_of_num 2))) pi))
  #|thm CCOS_EQ_1 = |- ∀ z : cart(real, tybit0(`1`)), ccos z = Cx (real_of_num 1) <=> (∃ n : real, integer n ∧ z = Cx (real_mul (real_of_num 2) (real_mul n pi)))
  #|thm CSIN_EQ_1 = |- ∀ z : cart(real, tybit0(`1`)), csin z = Cx (real_of_num 1) <=> (∃ n : real, integer n ∧ z = Cx (real_mul (real_add (real_mul (real_of_num 2) n) (real_div (real_of_num 1) (real_of_num 2))) pi))
  #|thm CSIN_EQ_MINUS1 = |- ∀ z : cart(real, tybit0(`1`)), csin z = vector_neg (Cx (real_of_num 1)) <=> (∃ n : real, integer n ∧ z = Cx (real_mul (real_add (real_mul (real_of_num 2) n) (real_div (real_of_num 3) (real_of_num 2))) pi))
  #|thm CCOS_EQ_MINUS1 = |- ∀ z : cart(real, tybit0(`1`)), ccos z = vector_neg (Cx (real_of_num 1)) <=> (∃ n : real, integer n ∧ z = Cx (real_mul (real_add (real_mul (real_of_num 2) n) (real_of_num 1)) pi))
  #|thm COS_EQ_1 = |- ∀ x : real, cos x = real_of_num 1 <=> (∃ n : real, integer n ∧ x = real_mul (real_of_num 2) (real_mul n pi))
  #|thm SIN_EQ_1 = |- ∀ x : real, sin x = real_of_num 1 <=> (∃ n : real, integer n ∧ x = real_mul (real_add (real_mul (real_of_num 2) n) (real_div (real_of_num 1) (real_of_num 2))) pi)
  #|thm SIN_EQ_MINUS1 = |- ∀ x : real, sin x = real_neg (real_of_num 1) <=> (∃ n : real, integer n ∧ x = real_mul (real_add (real_mul (real_of_num 2) n) (real_div (real_of_num 3) (real_of_num 2))) pi)
  #|thm COS_EQ_MINUS1 = |- ∀ x : real, cos x = real_neg (real_of_num 1) <=> (∃ n : real, integer n ∧ x = real_mul (real_add (real_mul (real_of_num 2) n) (real_of_num 1)) pi)
  #|thm DIST_CEXP_II_1 = |- ∀ t : real, vector_norm (vector_sub (cexp (complex_mul ii (Cx t))) (Cx (real_of_num 1))) = real_mul (real_of_num 2) (real_abs (sin (real_div t (real_of_num 2))))
  #|thm CX_SINH = [x : real] |- Cx (real_div (real_sub (exp x) (real_inv (exp x))) (real_of_num 2)) = complex_mul (vector_neg ii) (csin (complex_mul ii (Cx x)))
  #|thm CX_COSH = [x : real] |- Cx (real_div (real_add (exp x) (real_inv (exp x))) (real_of_num 2)) = ccos (complex_mul ii (Cx x))
  #|thm NORM_CCOS_POW_2 = |- ∀ z : cart(real, tybit0(`1`)), real_pow (vector_norm (ccos z)) 2 = real_add (real_pow (cos (Re z)) 2) (real_div (real_pow (real_sub (exp (Im z)) (real_inv (exp (Im z)))) 2) (real_of_num 4))
  #|thm NORM_CSIN_POW_2 = |- ∀ z : cart(real, tybit0(`1`)), real_pow (vector_norm (csin z)) 2 = real_div (real_add (exp (real_mul (real_of_num 2) (Im z))) (real_sub (real_inv (exp (real_mul (real_of_num 2) (Im z)))) (real_mul (real_of_num 2) (cos (real_mul (real_of_num 2) (Re z)))))) (real_of_num 4)
  #|thm CSIN_EQ = |- ∀ w z : cart(real, tybit0(`1`)), csin w = csin z <=> (∃ n : real, integer n ∧ (w = vector_add z (Cx (real_mul (real_of_num 2) (real_mul n pi))) ∨ w = vector_add (vector_neg z) (Cx (real_mul (real_add (real_mul (real_of_num 2) n) (real_of_num 1)) pi))))
  #|thm CCOS_EQ = |- ∀ w z : cart(real, tybit0(`1`)), ccos w = ccos z <=> (∃ n : real, integer n ∧ (w = vector_add z (Cx (real_mul (real_of_num 2) (real_mul n pi))) ∨ w = vector_add (vector_neg z) (Cx (real_mul (real_of_num 2) (real_mul n pi)))))
  #|thm SIN_EQ = |- ∀ x y : real, sin x = sin y <=> (∃ n : real, integer n ∧ (x = real_add y (real_mul (real_of_num 2) (real_mul n pi)) ∨ x = real_add (real_neg y) (real_mul (real_add (real_mul (real_of_num 2) n) (real_of_num 1)) pi)))
  #|thm COS_EQ = |- ∀ x y : real, cos x = cos y <=> (∃ n : real, integer n ∧ (x = real_add y (real_mul (real_of_num 2) (real_mul n pi)) ∨ x = real_add (real_neg y) (real_mul (real_of_num 2) (real_mul n pi))))
  #|thm NORM_CCOS_LE = |- ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (ccos z)) (exp (vector_norm z))
  #|thm NORM_CCOS_PLUS1_LE = |- ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_add (Cx (real_of_num 1)) (ccos z))) (real_mul (real_of_num 2) (exp (vector_norm z)))
  #|thm TAYLOR_CEXP = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_sub (cexp z) (vsum (`..` 0 n) (λ k : num, complex_div (complex_pow z k) (Cx (real_of_num (FACT k))))))) (real_mul (exp (real_abs (Re z))) (real_div (real_pow (vector_norm z) (n + 1)) (real_of_num (FACT n))))
  #|thm E_APPROX_32 = |- real_le (real_abs (real_sub (exp (real_of_num 1)) (real_div (real_of_num 5837465777) (real_of_num 2147483648)))) (real_inv (real_pow (real_of_num 2) 32))
  #|thm TAYLOR_CSIN_RAW = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_sub (csin z) (vsum (`..` 0 n) (λ k : num, COND (ODD k) (complex_mul (vector_neg ii) (complex_div (complex_pow (complex_mul ii z) k) (Cx (real_of_num (FACT k))))) (Cx (real_of_num 0)))))) (real_mul (exp (real_abs (Im z))) (real_div (real_pow (vector_norm z) (n + 1)) (real_of_num (FACT n))))
  #|thm TAYLOR_CSIN = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_sub (csin z) (vsum (`..` 0 n) (λ k : num, complex_mul (complex_pow (vector_neg (Cx (real_of_num 1))) k) (complex_div (complex_pow z (2 * k + 1)) (Cx (real_of_num (FACT (2 * k + 1))))))))) (real_mul (exp (real_abs (Im z))) (real_div (real_pow (vector_norm z) (2 * n + 3)) (real_of_num (FACT (2 * n + 2)))))
  #|thm CSIN_CONVERGES = |- ∀ z : cart(real, tybit0(`1`)), sums (λ n : num, complex_mul (complex_pow (vector_neg (Cx (real_of_num 1))) n) (complex_div (complex_pow z (2 * n + 1)) (Cx (real_of_num (FACT (2 * n + 1)))))) (csin z) (from 0)
  #|thm TAYLOR_CCOS_RAW = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_sub (ccos z) (vsum (`..` 0 n) (λ k : num, COND (EVEN k) (complex_div (complex_pow (complex_mul ii z) k) (Cx (real_of_num (FACT k)))) (Cx (real_of_num 0)))))) (real_mul (exp (real_abs (Im z))) (real_div (real_pow (vector_norm z) (n + 1)) (real_of_num (FACT n))))
  #|thm TAYLOR_CCOS = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_le (vector_norm (vector_sub (ccos z) (vsum (`..` 0 n) (λ k : num, complex_mul (complex_pow (vector_neg (Cx (real_of_num 1))) k) (complex_div (complex_pow z (2 * k)) (Cx (real_of_num (FACT (2 * k))))))))) (real_mul (exp (real_abs (Im z))) (real_div (real_pow (vector_norm z) (2 * n + 2)) (real_of_num (FACT (2 * n + 1)))))
  #|thm CCOS_CONVERGES = |- ∀ z : cart(real, tybit0(`1`)), sums (λ n : num, complex_mul (complex_pow (vector_neg (Cx (real_of_num 1))) n) (complex_div (complex_pow z (2 * n)) (Cx (real_of_num (FACT (2 * n)))))) (ccos z) (from 0)
  #|thm Arg_DEF = |- ∀ z : cart(real, tybit0(`1`)), Arg z = COND (z = Cx (real_of_num 0)) (real_of_num 0) (`@` (λ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ z = complex_mul (Cx (vector_norm z)) (cexp (complex_mul ii (Cx t)))))
  #|thm ARG_0 = |- Arg (Cx (real_of_num 0)) = real_of_num 0
  #|thm ARG = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Arg z) ∧ real_lt (Arg z) (real_mul (real_of_num 2) pi) ∧ z = complex_mul (Cx (vector_norm z)) (cexp (complex_mul ii (Cx (Arg z))))
  #|thm COMPLEX_NORM_EQ_1_CEXP = |- ∀ z : cart(real, tybit0(`1`)), vector_norm z = real_of_num 1 <=> (∃ t : real, z = cexp (complex_mul ii (Cx t)))
  #|thm ARG_UNIQUE = |- ∀ a r : real, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) r ∧ complex_mul (Cx r) (cexp (complex_mul ii (Cx a))) = z ∧ real_le (real_of_num 0) a ∧ real_lt a (real_mul (real_of_num 2) pi) ==> Arg z = a
  #|thm ARG_MUL_CX = |- ∀ r : real, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) r ==> Arg (complex_mul (Cx r) z) = Arg z
  #|thm ARG_DIV_CX = |- ∀ r : real, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) r ==> Arg (complex_div z (Cx r)) = Arg z
  #|thm ARG_LT_NZ = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Arg z) <=> ¬(Arg z = real_of_num 0)
  #|thm ARG_LE_PI = |- ∀ z : cart(real, tybit0(`1`)), real_le (Arg z) pi <=> real_le (real_of_num 0) (Im z)
  #|thm ARG_LT_PI = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Arg z) ∧ real_lt (Arg z) pi <=> real_lt (real_of_num 0) (Im z)
  #|thm ARG_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), Arg z = real_of_num 0 <=> real z ∧ real_le (real_of_num 0) (Re z)
  #|thm ARG_NUM = |- ∀ n : num, Arg (Cx (real_of_num n)) = real_of_num 0
  #|thm ARG_EQ_PI = |- ∀ z : cart(real, tybit0(`1`)), Arg z = pi <=> real z ∧ real_lt (Re z) (real_of_num 0)
  #|thm ARG_EQ_0_PI = |- ∀ z : cart(real, tybit0(`1`)), Arg z = real_of_num 0 ∨ Arg z = pi <=> real z
  #|thm ARG_INV = |- ∀ z : cart(real, tybit0(`1`)), ¬(real z ∧ real_le (real_of_num 0) (Re z)) ==> Arg (complex_inv z) = real_sub (real_mul (real_of_num 2) pi) (Arg z)
  #|thm ARG_EQ = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> (Arg w = Arg z <=> (∃ x : real, real_lt (real_of_num 0) x ∧ w = complex_mul (Cx x) z))
  #|thm ARG_INV_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), Arg (complex_inv z) = real_of_num 0 <=> Arg z = real_of_num 0
  #|thm ARG_LE_DIV_SUM = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ∧ real_le (Arg w) (Arg z) ==> Arg z = real_add (Arg w) (Arg (complex_div z w))
  #|thm ARG_LE_DIV_SUM_EQ = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> (real_le (Arg w) (Arg z) <=> Arg z = real_add (Arg w) (Arg (complex_div z w)))
  #|thm REAL_SUB_ARG = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> real_sub (Arg w) (Arg z) = COND (real_le (Arg z) (Arg w)) (Arg (complex_div w z)) (real_sub (Arg (complex_div w z)) (real_mul (real_of_num 2) pi))
  #|thm REAL_ADD_ARG = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> real_add (Arg w) (Arg z) = COND (real_lt (real_add (Arg w) (Arg z)) (real_mul (real_of_num 2) pi)) (Arg (complex_mul w z)) (real_add (Arg (complex_mul w z)) (real_mul (real_of_num 2) pi))
  #|thm ARG_MUL = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> Arg (complex_mul w z) = COND (real_lt (real_add (Arg w) (Arg z)) (real_mul (real_of_num 2) pi)) (real_add (Arg w) (Arg z)) (real_sub (real_add (Arg w) (Arg z)) (real_mul (real_of_num 2) pi))
  #|thm ARG_CNJ = |- ∀ z : cart(real, tybit0(`1`)), Arg (cnj z) = COND (real z ∧ real_le (real_of_num 0) (Re z)) (Arg z) (real_sub (real_mul (real_of_num 2) pi) (Arg z))
  #|thm ARG_REAL = |- ∀ z : cart(real, tybit0(`1`)), real z ==> Arg z = COND (real_le (real_of_num 0) (Re z)) (real_of_num 0) pi
  #|thm ARG_CEXP = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Im z) ∧ real_lt (Im z) (real_mul (real_of_num 2) pi) ==> Arg (cexp z) = Im z
  #|thm rotate2d = |- ∀ x : cart(real, tybit0(`1`)), ∀ t : real, rotate2d t x = vector[real, tybit0(`1`)] (CONS (real_sub (real_mul (`$` x 1) (cos t)) (real_mul (`$` x 2) (sin t))) (CONS (real_add (real_mul (`$` x 1) (sin t)) (real_mul (`$` x 2) (cos t))) NIL[real]))
  #|thm LINEAR_ROTATE2D = |- ∀ t : real, linear (rotate2d t)
  #|thm ROTATE2D_ADD_VECTORS = |- ∀ t : real, ∀ w z : cart(real, tybit0(`1`)), rotate2d t (vector_add w z) = vector_add (rotate2d t w) (rotate2d t z)
  #|thm ROTATE2D_SUB = |- ∀ t : real, ∀ w z : cart(real, tybit0(`1`)), rotate2d t (vector_sub w z) = vector_sub (rotate2d t w) (rotate2d t z)
  #|thm NORM_ROTATE2D = |- ∀ t : real, ∀ z : cart(real, tybit0(`1`)), vector_norm (rotate2d t z) = vector_norm z
  #|thm ROTATE2D_0 = |- ∀ t : real, rotate2d t (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm ROTATE2D_EQ_0 = |- ∀ t : real, ∀ z : cart(real, tybit0(`1`)), rotate2d t z = Cx (real_of_num 0) <=> z = Cx (real_of_num 0)
  #|thm ROTATE2D_ZERO = |- ∀ z : cart(real, tybit0(`1`)), rotate2d (real_of_num 0) z = z
  #|thm ORTHOGONAL_TRANSFORMATION_ROTATE2D = |- ∀ t : real, orthogonal_transformation (rotate2d t)
  #|thm ROTATE2D_POLAR = |- ∀ r t s : real, rotate2d t (vector[real, tybit0(`1`)] (CONS (real_mul r (cos s)) (CONS (real_mul r (sin s)) NIL[real]))) = vector[real, tybit0(`1`)] (CONS (real_mul r (cos (real_add t s))) (CONS (real_mul r (sin (real_add t s))) NIL[real]))
  #|thm MATRIX_ROTATE2D = |- ∀ t : real, matrix (rotate2d t) = vector[cart(real, tybit0(`1`)), tybit0(`1`)] (CONS (vector[real, tybit0(`1`)] (CONS (cos t) (CONS (real_neg (sin t)) NIL[real]))) (CONS (vector[real, tybit0(`1`)] (CONS (sin t) (CONS (cos t) NIL[real]))) NIL[cart(real, tybit0(`1`))]))
  #|thm DET_MATRIX_ROTATE2D = |- ∀ t : real, det (matrix (rotate2d t)) = real_of_num 1
  #|thm ROTATION_ROTATE2D = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ==> (∃ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ f = rotate2d t)
  #|thm ROTATE2D_ADD = |- ∀ s t : real, ∀ x : cart(real, tybit0(`1`)), rotate2d (real_add s t) x = rotate2d s (rotate2d t x)
  #|thm ROTATE2D_COMPLEX = |- ∀ t : real, ∀ z : cart(real, tybit0(`1`)), rotate2d t z = complex_mul (cexp (complex_mul ii (Cx t))) z
  #|thm ROTATE2D_PI2 = |- ∀ z : cart(real, tybit0(`1`)), rotate2d (real_div pi (real_of_num 2)) z = complex_mul ii z
  #|thm ROTATE2D_PI = |- ∀ z : cart(real, tybit0(`1`)), rotate2d pi z = vector_neg z
  #|thm ROTATE2D_NPI = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), rotate2d (real_mul (real_of_num n) pi) z = complex_mul (complex_pow (vector_neg (Cx (real_of_num 1))) n) z
  #|thm ROTATE2D_2PI = |- ∀ z : cart(real, tybit0(`1`)), rotate2d (real_mul (real_of_num 2) pi) z = z
  #|thm ARG_ROTATE2D = |- ∀ t : real, ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ∧ real_le (real_of_num 0) (real_add t (Arg z)) ∧ real_lt (real_add t (Arg z)) (real_mul (real_of_num 2) pi) ==> Arg (rotate2d t z) = real_add t (Arg z)
  #|thm ARG_ROTATE2D_UNIQUE = |- ∀ t a : real, ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ∧ Arg (rotate2d t z) = a ==> (∃ n : real, integer n ∧ t = real_add (real_mul (real_of_num 2) (real_mul n pi)) (real_sub a (Arg z)))
  #|thm ARG_ROTATE2D_UNIQUE_2PI = |- ∀ s t : real, ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ∧ real_le (real_of_num 0) s ∧ real_lt s (real_mul (real_of_num 2) pi) ∧ real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ Arg (rotate2d s z) = Arg (rotate2d t z) ==> s = t
  #|thm COMPLEX_DIV_ROTATION = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ w z : cart(real, tybit0(`1`)), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ==> complex_div (f w) (f z) = complex_div w z
  #|thm ROTATION_ROTATE2D_EXISTS_GEN = |- ∀ x y : cart(real, tybit0(`1`)), ∃ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ `%` (vector_norm y) (rotate2d t x) = `%` (vector_norm x) y
  #|thm ROTATION_ROTATE2D_EXISTS = |- ∀ x y : cart(real, tybit0(`1`)), vector_norm x = vector_norm y ==> (∃ t : real, real_le (real_of_num 0) t ∧ real_lt t (real_mul (real_of_num 2) pi) ∧ rotate2d t x = y)
  #|thm ROTATION_ROTATE2D_EXISTS_ORTHOGONAL = |- ∀ e1 e2 : cart(real, tybit0(`1`)), vector_norm e1 = real_of_num 1 ∧ vector_norm e2 = real_of_num 1 ∧ orthogonal e1 e2 ==> e1 = rotate2d (real_div pi (real_of_num 2)) e2 ∨ e2 = rotate2d (real_div pi (real_of_num 2)) e1
  #|thm ROTATION_ROTATE2D_EXISTS_ORTHOGONAL_ORIENTED = |- ∀ e1 e2 : cart(real, tybit0(`1`)), vector_norm e1 = real_of_num 1 ∧ vector_norm e2 = real_of_num 1 ∧ orthogonal e1 e2 ∧ real_lt (real_of_num 0) (real_sub (real_mul (`$` e1 1) (`$` e2 2)) (real_mul (`$` e1 2) (`$` e2 1))) ==> e2 = rotate2d (real_div pi (real_of_num 2)) e1
  #|thm ROTATE2D_EQ = |- ∀ t : real, ∀ x y : cart(real, tybit0(`1`)), rotate2d t x = rotate2d t y <=> x = y
  #|thm ROTATE2D_SUB_ARG = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> rotate2d (real_sub (Arg w) (Arg z)) = rotate2d (Arg (complex_div w z))
  #|thm ROTATION_MATRIX_ROTATE2D = |- ∀ t : real, rotation_matrix (matrix (rotate2d t))
  #|thm ROTATION_MATRIX_ROTATE2D_EQ = |- ∀ A : cart(cart(real, tybit0(`1`)), tybit0(`1`)), rotation_matrix A <=> (∃ t : real, A = matrix (rotate2d t))
  #|thm NULLHOMOTOPIC_ORTHOGONAL_TRANSFORMATION = |- ∀ f : cart(real, 'N) -> cart(real, 'N), orthogonal_transformation f ∧ det (matrix f) = real_of_num 1 ==> homotopic_with orthogonal_transformation['N] (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f I[cart(real, 'N)]
  #|thm HOMOTOPIC_SPECIAL_ORTHOGONAL_TRANSFORMATIONS = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with (λ h : cart(real, 'N) -> cart(real, 'N), orthogonal_transformation h ∧ det (matrix h) = det (matrix f)) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> homotopic_with orthogonal_transformation['N] (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g
  #|thm HOMOTOPIC_WITH_ORTHOGONAL_TRANSFORMATIONS_UNIV = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with orthogonal_transformation['N] (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> orthogonal_transformation f ∧ orthogonal_transformation g ∧ det (matrix f) = det (matrix g)
  #|thm HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_SPHERE = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), ∀ r : real, real_lt (real_of_num 0) r ==> (homotopic_with orthogonal_transformation['N] (subtopology euclidean['N] (sphere (vec['N] 0, r)), subtopology euclidean['N] (sphere (vec['N] 0, r))) f g <=> homotopic_with orthogonal_transformation['N] (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g)
  #|thm HOMOTOPIC_LINEAR_MAPS = |- ∀ f g : cart(real, 'M) -> cart(real, 'N), homotopic_with linear['M, 'N] (subtopology euclidean['M] UNIV[cart(real, 'M)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g
  #|thm HOMOTOPIC_LINEAR_POSITIVE_SEMIDEFINITE_MAPS = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with (λ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ positive_semidefinite (matrix f)) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g ∧ positive_semidefinite (matrix f) ∧ positive_semidefinite (matrix g)
  #|thm HOMOTOPIC_LINEAR_POSITIVE_DEFINITE_MAPS = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with (λ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ positive_definite (matrix f)) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g ∧ positive_definite (matrix f) ∧ positive_definite (matrix g)
  #|thm HOMOTOPIC_RESTRICTED_LINEAR_MAPS = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), ∀ b : real, homotopic_with (λ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ real_sgn (det (matrix f)) = b) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g ∧ real_sgn (det (matrix f)) = b ∧ real_sgn (det (matrix g)) = b
  #|thm HOMOTOPIC_INVERTIBLE_LINEAR_MAPS_ALT = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with (λ h : cart(real, 'N) -> cart(real, 'N), linear h ∧ invertible (matrix h)) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g ∧ real_lt (real_of_num 0) (real_mul (real_sgn (det (matrix f))) (real_sgn (det (matrix g))))
  #|thm HOMOTOPIC_INVERTIBLE_LINEAR_MAPS = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), homotopic_with (λ h : cart(real, 'N) -> cart(real, 'N), linear h ∧ invertible (matrix h)) (subtopology euclidean['N] UNIV[cart(real, 'N)], subtopology euclidean['N] UNIV[cart(real, 'N)]) f g <=> linear f ∧ linear g ∧ real_lt (real_of_num 0) (real_mul (det (matrix f)) (det (matrix g)))
  #|thm HOMOTOPIC_LINEAR_MAPS_EQ = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), linear f ∧ linear g ==> (homotopic_with (λ x : cart(real, 'N) -> cart(real, 'N), T) (subtopology euclidean['N] (DELETE UNIV[cart(real, 'N)] (vec['N] 0)), subtopology euclidean['N] (DELETE UNIV[cart(real, 'N)] (vec['N] 0))) f g <=> real_lt (real_of_num 0) (real_mul (det (matrix f)) (det (matrix g))))
  #|thm HOMOTOPIC_ORTHOGONAL_TRANSFORMATIONS_EQ = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), orthogonal_transformation f ∧ orthogonal_transformation g ==> (homotopic_with (λ x : cart(real, 'N) -> cart(real, 'N), T) (subtopology euclidean['N] (sphere (vec['N] 0, real_of_num 1)), subtopology euclidean['N] (sphere (vec['N] 0, real_of_num 1))) f g <=> det (matrix f) = det (matrix g))
  #|thm HOMOTOPIC_ANTIPODAL_IDENTITY_MAP = |- homotopic_with (λ x : cart(real, 'N) -> cart(real, 'N), T) (subtopology euclidean['N] (sphere (vec['N] 0, real_of_num 1)), subtopology euclidean['N] (sphere (vec['N] 0, real_of_num 1))) (λ x : cart(real, 'N), vector_neg x) (λ x : cart(real, 'N), x) <=> EVEN (dimindex UNIV['N])
  #|thm ctan = |- ∀ z : cart(real, tybit0(`1`)), ctan z = complex_div (csin z) (ccos z)
  #|thm CTAN_0 = |- ctan (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CTAN_NEG = |- ∀ z : cart(real, tybit0(`1`)), ctan (vector_neg z) = vector_neg (ctan z)
  #|thm CTAN_ADD = |- ∀ w z : cart(real, tybit0(`1`)), ¬(ccos w = Cx (real_of_num 0)) ∧ ¬(ccos z = Cx (real_of_num 0)) ∧ ¬(ccos (vector_add w z) = Cx (real_of_num 0)) ==> ctan (vector_add w z) = complex_div (vector_add (ctan w) (ctan z)) (vector_sub (Cx (real_of_num 1)) (complex_mul (ctan w) (ctan z)))
  #|thm CTAN_DOUBLE = |- ∀ z : cart(real, tybit0(`1`)), ctan (complex_mul (Cx (real_of_num 2)) z) = complex_div (complex_mul (Cx (real_of_num 2)) (ctan z)) (vector_sub (Cx (real_of_num 1)) (complex_pow (ctan z) 2))
  #|thm CCOT_DOUBLE = |- ∀ z : cart(real, tybit0(`1`)), complex_inv (ctan (complex_mul (Cx (real_of_num 2)) z)) = complex_div (vector_sub (complex_inv (ctan z)) (ctan z)) (Cx (real_of_num 2))
  #|thm CTAN_CCOT_DOUBLE = |- ∀ z : cart(real, tybit0(`1`)), ctan z = vector_sub (complex_div (Cx (real_of_num 1)) (ctan z)) (complex_div (Cx (real_of_num 2)) (ctan (complex_mul (Cx (real_of_num 2)) z)))
  #|thm CTAN_SUB = |- ∀ w z : cart(real, tybit0(`1`)), ¬(ccos w = Cx (real_of_num 0)) ∧ ¬(ccos z = Cx (real_of_num 0)) ∧ ¬(ccos (vector_sub w z) = Cx (real_of_num 0)) ==> ctan (vector_sub w z) = complex_div (vector_sub (ctan w) (ctan z)) (vector_add (Cx (real_of_num 1)) (complex_mul (ctan w) (ctan z)))
  #|thm COMPLEX_ADD_CTAN = |- ∀ w z : cart(real, tybit0(`1`)), ¬(ccos w = Cx (real_of_num 0)) ∧ ¬(ccos z = Cx (real_of_num 0)) ==> vector_add (ctan w) (ctan z) = complex_div (csin (vector_add w z)) (complex_mul (ccos w) (ccos z))
  #|thm COMPLEX_SUB_CTAN = |- ∀ w z : cart(real, tybit0(`1`)), ¬(ccos w = Cx (real_of_num 0)) ∧ ¬(ccos z = Cx (real_of_num 0)) ==> vector_sub (ctan w) (ctan z) = complex_div (csin (vector_sub w z)) (complex_mul (ccos w) (ccos z))
  #|thm CTAN_CEXP = |- ∀ z : cart(real, tybit0(`1`)), ctan z = complex_mul (vector_neg ii) (complex_div (vector_sub (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul ii z))) (Cx (real_of_num 1))) (vector_add (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul ii z))) (Cx (real_of_num 1))))
  #|thm HAS_COMPLEX_DERIVATIVE_CTAN = |- ∀ z : cart(real, tybit0(`1`)), ¬(ccos z = Cx (real_of_num 0)) ==> has_complex_derivative ctan (complex_inv (complex_pow (ccos z) 2)) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CTAN = |- ∀ z : cart(real, tybit0(`1`)), ¬(ccos z = Cx (real_of_num 0)) ==> complex_differentiable ctan (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CTAN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), ¬(ccos z = Cx (real_of_num 0)) ==> complex_differentiable ctan (within (at z) s)
  #|thm CONTINUOUS_AT_CTAN = |- ∀ z : cart(real, tybit0(`1`)), ¬(ccos z = Cx (real_of_num 0)) ==> continuous ctan (at z)
  #|thm CONTINUOUS_WITHIN_CTAN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), ¬(ccos z = Cx (real_of_num 0)) ==> continuous ctan (within (at z) s)
  #|thm CONTINUOUS_ON_CTAN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ==> ¬(ccos z = Cx (real_of_num 0))) ==> continuous_on ctan s
  #|thm HOLOMORPHIC_ON_CTAN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ==> ¬(ccos z = Cx (real_of_num 0))) ==> holomorphic_on ctan s
  #|thm tan_def = |- ∀ x : real, tan x = Re (ctan (Cx x))
  #|thm CNJ_CTAN = |- ∀ z : cart(real, tybit0(`1`)), cnj (ctan z) = ctan (cnj z)
  #|thm REAL_TAN = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (ctan z)
  #|thm CX_TAN = |- ∀ x : real, Cx (tan x) = ctan (Cx x)
  #|thm tan = |- ∀ x : real, tan x = real_div (sin x) (cos x)
  #|thm TAN_0 = |- tan (real_of_num 0) = real_of_num 0
  #|thm TAN_PI = |- tan pi = real_of_num 0
  #|thm TAN_NPI = |- ∀ n : num, tan (real_mul (real_of_num n) pi) = real_of_num 0
  #|thm TAN_NEG = |- ∀ x : real, tan (real_neg x) = real_neg (tan x)
  #|thm TAN_PERIODIC_PI = |- ∀ x : real, tan (real_add x pi) = tan x
  #|thm TAN_PERIODIC_NPI = |- ∀ x : real, ∀ n : num, tan (real_add x (real_mul (real_of_num n) pi)) = tan x
  #|thm TAN_ADD = |- ∀ x y : real, ¬(cos x = real_of_num 0) ∧ ¬(cos y = real_of_num 0) ∧ ¬(cos (real_add x y) = real_of_num 0) ==> tan (real_add x y) = real_div (real_add (tan x) (tan y)) (real_sub (real_of_num 1) (real_mul (tan x) (tan y)))
  #|thm TAN_SUB = |- ∀ x y : real, ¬(cos x = real_of_num 0) ∧ ¬(cos y = real_of_num 0) ∧ ¬(cos (real_sub x y) = real_of_num 0) ==> tan (real_sub x y) = real_div (real_sub (tan x) (tan y)) (real_add (real_of_num 1) (real_mul (tan x) (tan y)))
  #|thm TAN_DOUBLE = |- ∀ x : real, tan (real_mul (real_of_num 2) x) = real_div (real_mul (real_of_num 2) (tan x)) (real_sub (real_of_num 1) (real_pow (tan x) 2))
  #|thm COT_DOUBLE = |- ∀ z : real, real_inv (tan (real_mul (real_of_num 2) z)) = real_div (real_sub (real_inv (tan z)) (tan z)) (real_of_num 2)
  #|thm TAN_COT_DOUBLE = |- ∀ z : real, tan z = real_sub (real_div (real_of_num 1) (tan z)) (real_div (real_of_num 2) (tan (real_mul (real_of_num 2) z)))
  #|thm REAL_ADD_TAN = |- ∀ x y : real, ¬(cos x = real_of_num 0) ∧ ¬(cos y = real_of_num 0) ==> real_add (tan x) (tan y) = real_div (sin (real_add x y)) (real_mul (cos x) (cos y))
  #|thm REAL_SUB_TAN = |- ∀ x y : real, ¬(cos x = real_of_num 0) ∧ ¬(cos y = real_of_num 0) ==> real_sub (tan x) (tan y) = real_div (sin (real_sub x y)) (real_mul (cos x) (cos y))
  #|thm TAN_PI4 = |- tan (real_div pi (real_of_num 4)) = real_of_num 1
  #|thm TAN_POS_PI2 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_lt (real_of_num 0) (tan x)
  #|thm TAN_POS_PI2_LE = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> real_le (real_of_num 0) (tan x)
  #|thm COS_TAN = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 2)) ==> cos x = real_div (real_of_num 1) (sqrt (real_add (real_of_num 1) (real_pow (tan x) 2)))
  #|thm SIN_TAN = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 2)) ==> sin x = real_div (tan x) (sqrt (real_add (real_of_num 1) (real_pow (tan x) 2)))
  #|thm SIN_MONO_LT = |- ∀ x y : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x y ∧ real_le y (real_div pi (real_of_num 2)) ==> real_lt (sin x) (sin y)
  #|thm SIN_MONO_LE = |- ∀ x y : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x y ∧ real_le y (real_div pi (real_of_num 2)) ==> real_le (sin x) (sin y)
  #|thm SIN_MONO_LT_EQ = |- ∀ x y : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ real_le (real_neg (real_div pi (real_of_num 2))) y ∧ real_le y (real_div pi (real_of_num 2)) ==> (real_lt (sin x) (sin y) <=> real_lt x y)
  #|thm SIN_MONO_LE_EQ = |- ∀ x y : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ real_le (real_neg (real_div pi (real_of_num 2))) y ∧ real_le y (real_div pi (real_of_num 2)) ==> (real_le (sin x) (sin y) <=> real_le x y)
  #|thm SIN_INJ_PI = |- ∀ x y : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ∧ real_le (real_neg (real_div pi (real_of_num 2))) y ∧ real_le y (real_div pi (real_of_num 2)) ∧ sin x = sin y ==> x = y
  #|thm COS_MONO_LT = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_lt x y ∧ real_le y pi ==> real_lt (cos y) (cos x)
  #|thm COS_MONO_LE = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x y ∧ real_le y pi ==> real_le (cos y) (cos x)
  #|thm COS_MONO_LT_EQ = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ real_le (real_of_num 0) y ∧ real_le y pi ==> (real_lt (cos x) (cos y) <=> real_lt y x)
  #|thm COS_MONO_LE_EQ = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ real_le (real_of_num 0) y ∧ real_le y pi ==> (real_le (cos x) (cos y) <=> real_le y x)
  #|thm COS_INJ_PI = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x pi ∧ real_le (real_of_num 0) y ∧ real_le y pi ∧ cos x = cos y ==> x = y
  #|thm REAL_ABS_COS_MONO_LE_EQ = |- ∀ x y : real, real_le (real_abs x) (real_div pi (real_of_num 2)) ∧ real_le (real_abs y) (real_div pi (real_of_num 2)) ==> (real_le (real_abs (cos x)) (real_abs (cos y)) <=> real_le (real_abs y) (real_abs x))
  #|thm TAN_MONO_LT = |- ∀ x y : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x y ∧ real_lt y (real_div pi (real_of_num 2)) ==> real_lt (tan x) (tan y)
  #|thm TAN_MONO_LE = |- ∀ x y : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x y ∧ real_lt y (real_div pi (real_of_num 2)) ==> real_le (tan x) (tan y)
  #|thm TAN_MONO_LT_EQ = |- ∀ x y : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ real_lt (real_neg (real_div pi (real_of_num 2))) y ∧ real_lt y (real_div pi (real_of_num 2)) ==> (real_lt (tan x) (tan y) <=> real_lt x y)
  #|thm TAN_MONO_LE_EQ = |- ∀ x y : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ real_lt (real_neg (real_div pi (real_of_num 2))) y ∧ real_lt y (real_div pi (real_of_num 2)) ==> (real_le (tan x) (tan y) <=> real_le x y)
  #|thm TAN_BOUND_PI2 = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 4)) ==> real_lt (real_abs (tan x)) (real_of_num 1)
  #|thm TAN_COT = |- ∀ x : real, tan (real_sub (real_div pi (real_of_num 2)) x) = real_inv (tan x)
  #|thm REAL_ABS_SIN_BOUND_LT = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_lt (real_abs (sin x)) (real_abs x)
  #|thm REAL_ABS_SIN_BOUND_LE = |- ∀ x : real, real_le (real_abs (sin x)) (real_abs x)
  #|thm SIN_PI6_STRADDLE = |- ∀ a b : real, real_le (real_of_num 0) a ∧ real_le a b ∧ real_le b (real_of_num 4) ∧ real_le (sin (real_div a (real_of_num 6))) (real_div (real_of_num 1) (real_of_num 2)) ∧ real_le (real_div (real_of_num 1) (real_of_num 2)) (sin (real_div b (real_of_num 6))) ==> real_le a pi ∧ real_le pi b
  #|thm PI_APPROX_32 = |- real_le (real_abs (real_sub pi (real_div (real_of_num 13493037705) (real_of_num 4294967296)))) (real_inv (real_pow (real_of_num 2) 32))
  #|thm PI2_BOUNDS = |- real_lt (real_of_num 0) (real_div pi (real_of_num 2)) ∧ real_lt (real_div pi (real_of_num 2)) (real_of_num 2)
  #|thm clog = |- ∀ z : cart(real, tybit0(`1`)), clog z = `@` (λ w : cart(real, tybit0(`1`)), cexp w = z ∧ real_lt (real_neg pi) (Im w) ∧ real_le (Im w) pi)
  #|thm EXISTS_COMPLEX' = |- ∀ P : real -> real -> bool, (∃ z : cart(real, tybit0(`1`)), P (Re z) (Im z)) <=> (∃ x y : real, P x y)
  #|thm CLOG_WORKS = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> cexp (clog z) = z ∧ real_lt (real_neg pi) (Im (clog z)) ∧ real_le (Im (clog z)) pi
  #|thm CEXP_CLOG = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> cexp (clog z) = z
  #|thm CLOG_CEXP = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_neg pi) (Im z) ∧ real_le (Im z) pi ==> clog (cexp z) = z
  #|thm CLOG_EQ = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> (clog w = clog z <=> w = z)
  #|thm CLOG_UNIQUE = |- ∀ w z : cart(real, tybit0(`1`)), real_lt (real_neg pi) (Im z) ∧ real_le (Im z) pi ∧ cexp z = w ==> clog w = z
  #|thm RE_CLOG = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> Re (clog z) = log (vector_norm z)
  #|thm EXISTS_COMPLEX_ROOT = |- ∀ a : cart(real, tybit0(`1`)), ∀ n : num, ¬(n = 0) ==> (∃ z : cart(real, tybit0(`1`)), complex_pow z n = a)
  #|thm HAS_COMPLEX_DERIVATIVE_CLOG = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> has_complex_derivative clog (complex_inv z) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CLOG = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> complex_differentiable clog (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CLOG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> complex_differentiable clog (within (at z) s)
  #|thm CONTINUOUS_AT_CLOG = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous clog (at z)
  #|thm CONTINUOUS_WITHIN_CLOG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous clog (within (at z) s)
  #|thm CONTINUOUS_ON_CLOG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous_on clog s
  #|thm HOLOMORPHIC_ON_CLOG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> holomorphic_on clog s
  #|thm CX_LOG = |- ∀ z : real, real_lt (real_of_num 0) z ==> Cx (log z) = clog (Cx z)
  #|thm RE_CLOG_POS_LT = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (real_lt (real_abs (Im (clog z))) (real_div pi (real_of_num 2)) <=> real_lt (real_of_num 0) (Re z))
  #|thm RE_CLOG_POS_LE = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (real_le (real_abs (Im (clog z))) (real_div pi (real_of_num 2)) <=> real_le (real_of_num 0) (Re z))
  #|thm IM_CLOG_POS_LT = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (real_lt (real_of_num 0) (Im (clog z)) ∧ real_lt (Im (clog z)) pi <=> real_lt (real_of_num 0) (Im z))
  #|thm IM_CLOG_POS_LE = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (real_le (real_of_num 0) (Im (clog z)) <=> real_le (real_of_num 0) (Im z))
  #|thm RE_CLOG_POS_LT_IMP = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> real_lt (real_abs (Im (clog z))) (real_div pi (real_of_num 2))
  #|thm IM_CLOG_POS_LT_IMP = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Im z) ==> real_lt (real_of_num 0) (Im (clog z)) ∧ real_lt (Im (clog z)) pi
  #|thm IM_CLOG_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (Im (clog z) = real_of_num 0 <=> real_lt (real_of_num 0) (Re z) ∧ Im z = real_of_num 0)
  #|thm IM_CLOG_EQ_PI = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (Im (clog z) = pi <=> real_lt (Re z) (real_of_num 0) ∧ Im z = real_of_num 0)
  #|thm CNJ_CLOG = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> cnj (clog z) = clog (cnj z)
  #|thm CLOG_INV = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> clog (complex_inv z) = vector_neg (clog z)
  #|thm CLOG_1 = |- clog (Cx (real_of_num 1)) = Cx (real_of_num 0)
  #|thm CLOG_NEG_1 = |- clog (vector_neg (Cx (real_of_num 1))) = complex_mul ii (Cx pi)
  #|thm CLOG_II = |- clog ii = complex_mul ii (Cx (real_div pi (real_of_num 2)))
  #|thm CLOG_NEG_II = |- clog (vector_neg ii) = complex_mul (vector_neg ii) (Cx (real_div pi (real_of_num 2)))
  #|thm CSQRT_CEXP_CLOG = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> csqrt z = cexp (complex_div (clog z) (Cx (real_of_num 2)))
  #|thm CNJ_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_le (real_of_num 0) (Re z)) ==> cnj (csqrt z) = csqrt (cnj z)
  #|thm HAS_COMPLEX_DERIVATIVE_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> has_complex_derivative csqrt (complex_inv (complex_mul (Cx (real_of_num 2)) (csqrt z))) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> complex_differentiable csqrt (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CSQRT = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> complex_differentiable csqrt (within (at z) s)
  #|thm CONTINUOUS_AT_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous csqrt (at z)
  #|thm CONTINUOUS_WITHIN_CSQRT = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous csqrt (within (at z) s)
  #|thm CONTINUOUS_ON_CSQRT = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> continuous_on csqrt s
  #|thm HOLOMORPHIC_ON_CSQRT = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> holomorphic_on csqrt s
  #|thm CONTINUOUS_WITHIN_CSQRT_POSREAL = |- ∀ z : cart(real, tybit0(`1`)), continuous csqrt (within (at z) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ w : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real w ∧ real_le (real_of_num 0) (Re w)) w)))
  #|thm cpow = |- ∀ z w : cart(real, tybit0(`1`)), cpow w z = COND (w = Cx (real_of_num 0)) (Cx (real_of_num 0)) (cexp (complex_mul z (clog w)))
  #|thm CPOW_0 = |- ∀ z : cart(real, tybit0(`1`)), cpow (Cx (real_of_num 0)) z = Cx (real_of_num 0)
  #|thm CPOW_N = [n : num] |- ∀ z : cart(real, tybit0(`1`)), cpow z (Cx (real_of_num n)) = COND (z = Cx (real_of_num 0)) (Cx (real_of_num 0)) (complex_pow z n)
  #|thm CPOW_1 = |- ∀ z : cart(real, tybit0(`1`)), cpow (Cx (real_of_num 1)) z = Cx (real_of_num 1)
  #|thm CPOW_ADD = |- ∀ w z1 z2 : cart(real, tybit0(`1`)), cpow w (vector_add z1 z2) = complex_mul (cpow w z1) (cpow w z2)
  #|thm CPOW_SUC = |- ∀ w z : cart(real, tybit0(`1`)), cpow w (vector_add z (Cx (real_of_num 1))) = complex_mul w (cpow w z)
  #|thm CPOW_NEG = |- ∀ w z : cart(real, tybit0(`1`)), cpow w (vector_neg z) = complex_inv (cpow w z)
  #|thm CPOW_SUB = |- ∀ w z1 z2 : cart(real, tybit0(`1`)), cpow w (vector_sub z1 z2) = complex_div (cpow w z1) (cpow w z2)
  #|thm CEXP_MUL_CPOW = |- ∀ w z : cart(real, tybit0(`1`)), real_lt (real_neg pi) (Im w) ∧ real_le (Im w) pi ==> cexp (complex_mul w z) = cpow (cexp w) z
  #|thm CPOW_EQ_0 = |- ∀ w z : cart(real, tybit0(`1`)), cpow w z = Cx (real_of_num 0) <=> w = Cx (real_of_num 0)
  #|thm NORM_CPOW_REAL = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real_lt (real_of_num 0) (Re w) ==> vector_norm (cpow w z) = exp (real_mul (Re z) (log (Re w)))
  #|thm CPOW_REAL_REAL = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real z ∧ real_lt (real_of_num 0) (Re w) ==> cpow w z = Cx (exp (real_mul (Re z) (log (Re w))))
  #|thm NORM_CPOW_REAL_MONO = |- ∀ w z1 z2 : cart(real, tybit0(`1`)), real w ∧ real_lt (real_of_num 1) (Re w) ==> (real_le (vector_norm (cpow w z1)) (vector_norm (cpow w z2)) <=> real_le (Re z1) (Re z2))
  #|thm CPOW_MUL_REAL = |- ∀ x y z : cart(real, tybit0(`1`)), real x ∧ real y ∧ real_le (real_of_num 0) (Re x) ∧ real_le (real_of_num 0) (Re y) ==> cpow (complex_mul x y) z = complex_mul (cpow x z) (cpow y z)
  #|thm HAS_COMPLEX_DERIVATIVE_CPOW = |- ∀ s z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> has_complex_derivative (λ z : cart(real, tybit0(`1`)), cpow z s) (complex_mul s (cpow z (vector_sub s (Cx (real_of_num 1))))) (at z)
  #|thm HAS_COMPLEX_DERIVATIVE_CPOW_RIGHT = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ==> has_complex_derivative (λ z : cart(real, tybit0(`1`)), cpow w z) (complex_mul (clog w) (cpow w z)) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_CPOW_RIGHT = |- ∀ w z : cart(real, tybit0(`1`)), complex_differentiable (λ z : cart(real, tybit0(`1`)), cpow w z) (at z)
  #|thm HOLOMORPHIC_ON_CPOW_RIGHT = |- ∀ w : cart(real, tybit0(`1`)), ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on f s ==> holomorphic_on (λ z : cart(real, tybit0(`1`)), cpow w (f z)) s
  #|thm CONTINUOUS_ON_CPOW_RIGHT = |- ∀ w : cart(real, tybit0(`1`)), ∀ f : cart(real, '?1) -> cart(real, tybit0(`1`)), ∀ s : cart(real, '?1) -> bool, continuous_on f s ==> continuous_on (λ z : cart(real, '?1), cpow w (f z)) s
  #|thm CLOG_MUL = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul w z) = COND (real_le (Im (vector_add (clog w) (clog z))) (real_neg pi)) (vector_add (vector_add (clog w) (clog z)) (complex_mul ii (Cx (real_mul (real_of_num 2) pi)))) (COND (real_gt (Im (vector_add (clog w) (clog z))) pi) (vector_sub (vector_add (clog w) (clog z)) (complex_mul ii (Cx (real_mul (real_of_num 2) pi)))) (vector_add (clog w) (clog z)))
  #|thm CLOG_MUL_SIMPLE = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ∧ real_lt (real_neg pi) (real_add (Im (clog w)) (Im (clog z))) ∧ real_le (real_add (Im (clog w)) (Im (clog z))) pi ==> clog (complex_mul w z) = vector_add (clog w) (clog z)
  #|thm CLOG_MUL_CX = |- (∀ x : real, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) x ∧ ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul (Cx x) z) = vector_add (Cx (log x)) (clog z)) ∧ (∀ x : real, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) x ∧ ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul z (Cx x)) = vector_add (clog z) (Cx (log x)))
  #|thm CLOG_MUL_POS = |- ∀ w z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re w) ∧ real_lt (real_of_num 0) (Re z) ==> clog (complex_mul w z) = vector_add (clog w) (clog z)
  #|thm CLOG_DIV_POS = |- ∀ w z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re w) ∧ real_lt (real_of_num 0) (Re z) ==> clog (complex_div w z) = vector_sub (clog w) (clog z)
  #|thm CLOG_NEG = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> clog (vector_neg z) = COND (real_le (Im z) (real_of_num 0) ∧ ¬(real_lt (Re z) (real_of_num 0) ∧ Im z = real_of_num 0)) (vector_add (clog z) (complex_mul ii (Cx pi))) (vector_sub (clog z) (complex_mul ii (Cx pi)))
  #|thm CLOG_MUL_II = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul ii z) = COND (real_le (real_of_num 0) (Re z) ∨ real_lt (Im z) (real_of_num 0)) (vector_add (clog z) (complex_mul ii (Cx (real_div pi (real_of_num 2))))) (vector_sub (clog z) (complex_mul ii (Cx (real_mul (real_of_num 3) (real_div pi (real_of_num 2))))))
  #|thm unwinding = |- ∀ z : cart(real, tybit0(`1`)), unwinding z = complex_div (vector_sub z (clog (cexp z))) (complex_mul (Cx (real_mul (real_of_num 2) pi)) ii)
  #|thm UNWINDING_2PI = [z : cart(real, tybit0(`1`))] |- complex_mul (Cx (real_mul (real_of_num 2) pi)) (complex_mul ii (unwinding z)) = vector_sub z (clog (cexp z))
  #|thm CLOG_MUL_UNWINDING = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul w z) = vector_add (clog w) (vector_sub (clog z) (complex_mul (Cx (real_mul (real_of_num 2) pi)) (complex_mul ii (unwinding (vector_add (clog w) (clog z))))))
  #|thm catn = |- ∀ z : cart(real, tybit0(`1`)), catn z = complex_mul (complex_div ii (Cx (real_of_num 2))) (clog (complex_div (vector_sub (Cx (real_of_num 1)) (complex_mul ii z)) (vector_add (Cx (real_of_num 1)) (complex_mul ii z))))
  #|thm CATN_0 = |- catn (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm IM_COMPLEX_DIV_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), Im (complex_div (vector_sub (Cx (real_of_num 1)) (complex_mul ii z)) (vector_add (Cx (real_of_num 1)) (complex_mul ii z))) = real_of_num 0 <=> Re z = real_of_num 0
  #|thm RE_COMPLEX_DIV_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re (complex_div (vector_sub (Cx (real_of_num 1)) (complex_mul ii z)) (vector_add (Cx (real_of_num 1)) (complex_mul ii z)))) <=> real_lt (vector_norm z) (real_of_num 1)
  #|thm CTAN_CATN = |- ∀ z : cart(real, tybit0(`1`)), ¬(complex_pow z 2 = vector_neg (Cx (real_of_num 1))) ==> ctan (catn z) = z
  #|thm CATN_CTAN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_div pi (real_of_num 2)) ==> catn (ctan z) = z
  #|thm RE_CATN_BOUNDS = |- ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> real_lt (real_abs (Re (catn z))) (real_div pi (real_of_num 2))
  #|thm HAS_COMPLEX_DERIVATIVE_CATN = |- ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> has_complex_derivative catn (complex_inv (vector_add (Cx (real_of_num 1)) (complex_pow z 2))) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CATN = |- ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> complex_differentiable catn (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CATN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> complex_differentiable catn (within (at z) s)
  #|thm CONTINUOUS_AT_CATN = |- ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> continuous catn (at z)
  #|thm CONTINUOUS_WITHIN_CATN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> continuous catn (within (at z) s)
  #|thm CONTINUOUS_ON_CATN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> continuous_on catn s
  #|thm HOLOMORPHIC_ON_CATN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Re z = real_of_num 0 ==> real_lt (real_abs (Im z)) (real_of_num 1)) ==> holomorphic_on catn s
  #|thm atn = |- ∀ x : real, atn x = Re (catn (Cx x))
  #|thm CX_ATN = |- ∀ x : real, Cx (atn x) = catn (Cx x)
  #|thm ATN_TAN = |- ∀ y : real, tan (atn y) = y
  #|thm ATN_BOUND = |- ∀ y : real, real_lt (real_abs (atn y)) (real_div pi (real_of_num 2))
  #|thm ATN_BOUNDS = |- ∀ y : real, real_lt (real_neg (real_div pi (real_of_num 2))) (atn y) ∧ real_lt (atn y) (real_div pi (real_of_num 2))
  #|thm TAN_ATN = |- ∀ x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ==> atn (tan x) = x
  #|thm ATN_0 = |- atn (real_of_num 0) = real_of_num 0
  #|thm ATN_1 = |- atn (real_of_num 1) = real_div pi (real_of_num 4)
  #|thm ATN_NEG = |- ∀ x : real, atn (real_neg x) = real_neg (atn x)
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
  #|thm COS_ATN_NZ = |- ∀ x : real, ¬(cos (atn x) = real_of_num 0)
  #|thm TAN_SEC = |- ∀ x : real, ¬(cos x = real_of_num 0) ==> real_add (real_of_num 1) (real_pow (tan x) 2) = real_pow (real_inv (cos x)) 2
  #|thm COS_ATN = |- ∀ x : real, cos (atn x) = real_div (real_of_num 1) (sqrt (real_add (real_of_num 1) (real_pow x 2)))
  #|thm SIN_ATN = |- ∀ x : real, sin (atn x) = real_div x (sqrt (real_add (real_of_num 1) (real_pow x 2)))
  #|thm ATN_ABS = |- ∀ x : real, atn (real_abs x) = real_abs (atn x)
  #|thm ATN_ADD = |- ∀ x y : real, real_lt (real_abs (real_add (atn x) (atn y))) (real_div pi (real_of_num 2)) ==> real_add (atn x) (atn y) = atn (real_div (real_add x y) (real_sub (real_of_num 1) (real_mul x y)))
  #|thm ATN_INV = |- ∀ x : real, real_lt (real_of_num 0) x ==> atn (real_inv x) = real_sub (real_div pi (real_of_num 2)) (atn x)
  #|thm ATN_ADD_SMALL = |- ∀ x y : real, real_lt (real_abs (real_mul x y)) (real_of_num 1) ==> real_add (atn x) (atn y) = atn (real_div (real_add x y) (real_sub (real_of_num 1) (real_mul x y)))
  #|thm MACHIN = |- real_sub (real_mul (real_of_num 4) (atn (real_div (real_of_num 1) (real_of_num 5)))) (atn (real_div (real_of_num 1) (real_of_num 239))) = real_div pi (real_of_num 4)
  #|thm MACHIN_EULER = |- real_add (real_mul (real_of_num 5) (atn (real_div (real_of_num 1) (real_of_num 7)))) (real_mul (real_of_num 2) (atn (real_div (real_of_num 3) (real_of_num 79)))) = real_div pi (real_of_num 4)
  #|thm MACHIN_GAUSS = |- real_add (real_mul (real_of_num 12) (atn (real_div (real_of_num 1) (real_of_num 18)))) (real_sub (real_mul (real_of_num 8) (atn (real_div (real_of_num 1) (real_of_num 57)))) (real_mul (real_of_num 5) (atn (real_div (real_of_num 1) (real_of_num 239))))) = real_div pi (real_of_num 4)
  #|thm ATN_ABS_LE_X = |- ∀ x : real, real_le (real_abs (atn x)) (real_abs x)
  #|thm ATN_LE_X = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (atn x) x
  #|thm TAN_ABS_GE_X = |- ∀ x : real, real_lt (real_abs x) (real_div pi (real_of_num 2)) ==> real_le (real_abs x) (real_abs (tan x))
  #|thm TAN_TOTAL = |- ∀ y : real, ∃! x : real, real_lt (real_neg (real_div pi (real_of_num 2))) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = y
  #|thm TAN_TOTAL_POS = |- ∀ y : real, real_le (real_of_num 0) y ==> (∃ x : real, real_le (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ tan x = y)
  #|thm TAN_TOTAL_LEMMA = |- ∀ y : real, real_lt (real_of_num 0) y ==> (∃ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_div pi (real_of_num 2)) ∧ real_lt y (tan x))
  #|thm RE_POW_2 = [z : cart(real, tybit0(`1`))] |- Re (complex_pow z 2) = real_sub (real_pow (Re z) 2) (real_pow (Im z) 2)
  #|thm IM_POW_2 = [z : cart(real, tybit0(`1`))] |- Im (complex_pow z 2) = real_mul (real_of_num 2) (real_mul (Re z) (Im z))
  #|thm casn = |- ∀ z : cart(real, tybit0(`1`)), casn z = complex_mul (vector_neg ii) (clog (vector_add (complex_mul ii z) (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))))
  #|thm CASN_BODY_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), ¬(vector_add (complex_mul ii z) (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))) = Cx (real_of_num 0))
  #|thm CSIN_CASN = |- ∀ z : cart(real, tybit0(`1`)), csin (casn z) = z
  #|thm CASN_CSIN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_div pi (real_of_num 2)) ∨ real_abs (Re z) = real_div pi (real_of_num 2) ∧ Im z = real_of_num 0 ==> casn (csin z) = z
  #|thm CASN_UNIQUE = |- ∀ w z : cart(real, tybit0(`1`)), csin z = w ∧ (real_lt (real_abs (Re z)) (real_div pi (real_of_num 2)) ∨ real_abs (Re z) = real_div pi (real_of_num 2) ∧ Im z = real_of_num 0) ==> casn w = z
  #|thm CASN_0 = |- casn (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CASN_1 = |- casn (Cx (real_of_num 1)) = Cx (real_div pi (real_of_num 2))
  #|thm CASN_NEG_1 = |- casn (vector_neg (Cx (real_of_num 1))) = vector_neg (Cx (real_div pi (real_of_num 2)))
  #|thm HAS_COMPLEX_DERIVATIVE_CASN = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> has_complex_derivative casn (complex_inv (ccos (casn z))) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CASN = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> complex_differentiable casn (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CASN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> complex_differentiable casn (within (at z) s)
  #|thm CONTINUOUS_AT_CASN = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous casn (at z)
  #|thm CONTINUOUS_WITHIN_CASN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous casn (within (at z) s)
  #|thm CONTINUOUS_ON_CASN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous_on casn s
  #|thm HOLOMORPHIC_ON_CASN = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> holomorphic_on casn s
  #|thm cacs = |- ∀ z : cart(real, tybit0(`1`)), cacs z = complex_mul (vector_neg ii) (clog (vector_add z (complex_mul ii (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))))))
  #|thm CACS_BODY_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), ¬(vector_add z (complex_mul ii (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))) = Cx (real_of_num 0))
  #|thm CCOS_CACS = |- ∀ z : cart(real, tybit0(`1`)), ccos (cacs z) = z
  #|thm CACS_CCOS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∧ real_lt (Re z) pi ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ∨ Re z = pi ∧ real_le (Im z) (real_of_num 0) ==> cacs (ccos z) = z
  #|thm CACS_UNIQUE = |- ∀ w z : cart(real, tybit0(`1`)), ccos z = w ∧ (real_lt (real_of_num 0) (Re z) ∧ real_lt (Re z) pi ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ∨ Re z = pi ∧ real_le (Im z) (real_of_num 0)) ==> cacs w = z
  #|thm CACS_0 = |- cacs (Cx (real_of_num 0)) = Cx (real_div pi (real_of_num 2))
  #|thm CACS_1 = |- cacs (Cx (real_of_num 1)) = Cx (real_of_num 0)
  #|thm CACS_NEG_1 = |- cacs (vector_neg (Cx (real_of_num 1))) = Cx pi
  #|thm HAS_COMPLEX_DERIVATIVE_CACS = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> has_complex_derivative cacs (vector_neg (complex_inv (csin (cacs z)))) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CACS = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> complex_differentiable cacs (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CACS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> complex_differentiable cacs (within (at z) s)
  #|thm CONTINUOUS_AT_CACS = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous cacs (at z)
  #|thm CONTINUOUS_WITHIN_CACS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous cacs (within (at z) s)
  #|thm CONTINUOUS_ON_CACS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> continuous_on cacs s
  #|thm HOLOMORPHIC_ON_CACS = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ Im z = real_of_num 0 ==> real_lt (real_abs (Re z)) (real_of_num 1)) ==> holomorphic_on cacs s
  #|thm CASN_RANGE_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_of_num 1) ==> real_lt (real_of_num 0) (Re (vector_add (complex_mul ii z) (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))))
  #|thm CACS_RANGE_LEMMA = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_of_num 1) ==> real_lt (real_of_num 0) (Im (vector_add z (complex_mul ii (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))))))
  #|thm RE_CASN = |- ∀ z : cart(real, tybit0(`1`)), Re (casn z) = Im (clog (vector_add (complex_mul ii z) (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))))
  #|thm RE_CACS = |- ∀ z : cart(real, tybit0(`1`)), Re (cacs z) = Im (clog (vector_add z (complex_mul ii (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))))))
  #|thm CASN_BOUNDS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_of_num 1) ==> real_lt (real_abs (Re (casn z))) (real_div pi (real_of_num 2))
  #|thm CACS_BOUNDS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_abs (Re z)) (real_of_num 1) ==> real_lt (real_of_num 0) (Re (cacs z)) ∧ real_lt (Re (cacs z)) pi
  #|thm RE_CACS_BOUNDS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_neg pi) (Re (cacs z)) ∧ real_le (Re (cacs z)) pi
  #|thm RE_CACS_BOUND = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_abs (Re (cacs z))) pi
  #|thm RE_CASN_BOUNDS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_neg pi) (Re (casn z)) ∧ real_le (Re (casn z)) pi
  #|thm RE_CASN_BOUND = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_abs (Re (casn z))) pi
  #|thm CCOS_CASN_NZ = |- ∀ z : cart(real, tybit0(`1`)), ¬(complex_pow z 2 = Cx (real_of_num 1)) ==> ¬(ccos (casn z) = Cx (real_of_num 0))
  #|thm CSIN_CACS_NZ = |- ∀ z : cart(real, tybit0(`1`)), ¬(complex_pow z 2 = Cx (real_of_num 1)) ==> ¬(csin (cacs z) = Cx (real_of_num 0))
  #|thm CCOS_CSIN_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (cos (Re z)) ∨ cos (Re z) = real_of_num 0 ∧ real_le (real_mul (Im z) (sin (Re z))) (real_of_num 0) ==> ccos z = csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow (csin z) 2))
  #|thm CSIN_CCOS_CSQRT = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (sin (Re z)) ∨ sin (Re z) = real_of_num 0 ∧ real_le (real_of_num 0) (real_mul (Im z) (cos (Re z))) ==> csin z = csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow (ccos z) 2))
  #|thm CASN_CACS_SQRT_POS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ==> casn z = cacs (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))
  #|thm CACS_CASN_SQRT_POS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ==> cacs z = casn (csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2)))
  #|thm CSIN_CACS = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ==> csin (cacs z) = csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))
  #|thm CCOS_CASN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ∨ Re z = real_of_num 0 ∧ real_le (real_of_num 0) (Im z) ==> ccos (casn z) = csqrt (vector_sub (Cx (real_of_num 1)) (complex_pow z 2))
  #|thm asn = |- ∀ x : real, asn x = Re (casn (Cx x))
  #|thm REAL_ASN = |- ∀ z : cart(real, tybit0(`1`)), real z ∧ real_le (real_abs (Re z)) (real_of_num 1) ==> real (casn z)
  #|thm CX_ASN = |- ∀ x : real, real_le (real_abs x) (real_of_num 1) ==> Cx (asn x) = casn (Cx x)
  #|thm SIN_ASN = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> sin (asn y) = y
  #|thm ASN_SIN = |- ∀ x : real, real_le (real_neg (real_div pi (real_of_num 2))) x ∧ real_le x (real_div pi (real_of_num 2)) ==> asn (sin x) = x
  #|thm ASN_BOUNDS_LT = |- ∀ y : real, real_lt (real_neg (real_of_num 1)) y ∧ real_lt y (real_of_num 1) ==> real_lt (real_neg (real_div pi (real_of_num 2))) (asn y) ∧ real_lt (asn y) (real_div pi (real_of_num 2))
  #|thm ASN_0 = |- asn (real_of_num 0) = real_of_num 0
  #|thm ASN_1 = |- asn (real_of_num 1) = real_div pi (real_of_num 2)
  #|thm ASN_NEG_1 = |- asn (real_neg (real_of_num 1)) = real_neg (real_div pi (real_of_num 2))
  #|thm ASN_BOUNDS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_neg (real_div pi (real_of_num 2))) (asn y) ∧ real_le (asn y) (real_div pi (real_of_num 2))
  #|thm ASN_BOUNDS_PI2 = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ==> real_le (real_of_num 0) (asn x) ∧ real_le (asn x) (real_div pi (real_of_num 2))
  #|thm ASN_NEG = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> asn (real_neg x) = real_neg (asn x)
  #|thm COS_ASN_NZ = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> ¬(cos (asn x) = real_of_num 0)
  #|thm ASN_MONO_LT_EQ = |- ∀ x y : real, real_le (real_abs x) (real_of_num 1) ∧ real_le (real_abs y) (real_of_num 1) ==> (real_lt (asn x) (asn y) <=> real_lt x y)
  #|thm ASN_MONO_LE_EQ = |- ∀ x y : real, real_le (real_abs x) (real_of_num 1) ∧ real_le (real_abs y) (real_of_num 1) ==> (real_le (asn x) (asn y) <=> real_le x y)
  #|thm ASN_MONO_LT = |- ∀ x y : real, real_le (real_neg (real_of_num 1)) x ∧ real_lt x y ∧ real_le y (real_of_num 1) ==> real_lt (asn x) (asn y)
  #|thm ASN_MONO_LE = |- ∀ x y : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x y ∧ real_le y (real_of_num 1) ==> real_le (asn x) (asn y)
  #|thm COS_ASN = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> cos (asn x) = sqrt (real_sub (real_of_num 1) (real_pow x 2))
  #|thm acs = |- ∀ x : real, acs x = Re (cacs (Cx x))
  #|thm REAL_ACS = |- ∀ z : cart(real, tybit0(`1`)), real z ∧ real_le (real_abs (Re z)) (real_of_num 1) ==> real (cacs z)
  #|thm CX_ACS = |- ∀ x : real, real_le (real_abs x) (real_of_num 1) ==> Cx (acs x) = cacs (Cx x)
  #|thm COS_ACS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> cos (acs y) = y
  #|thm ACS_COS = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x pi ==> acs (cos x) = x
  #|thm ACS_BOUNDS_LT = |- ∀ y : real, real_lt (real_neg (real_of_num 1)) y ∧ real_lt y (real_of_num 1) ==> real_lt (real_of_num 0) (acs y) ∧ real_lt (acs y) pi
  #|thm ACS_0 = |- acs (real_of_num 0) = real_div pi (real_of_num 2)
  #|thm ACS_1 = |- acs (real_of_num 1) = real_of_num 0
  #|thm ACS_NEG_1 = |- acs (real_neg (real_of_num 1)) = pi
  #|thm ACS_BOUNDS = |- ∀ y : real, real_le (real_neg (real_of_num 1)) y ∧ real_le y (real_of_num 1) ==> real_le (real_of_num 0) (acs y) ∧ real_le (acs y) pi
  #|thm ACS_NEG = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> acs (real_neg x) = real_sub pi (acs x)
  #|thm SIN_ACS_NZ = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> ¬(sin (acs x) = real_of_num 0)
  #|thm ACS_MONO_LT_EQ = |- ∀ x y : real, real_le (real_abs x) (real_of_num 1) ∧ real_le (real_abs y) (real_of_num 1) ==> (real_lt (acs x) (acs y) <=> real_lt y x)
  #|thm ACS_MONO_LE_EQ = |- ∀ x y : real, real_le (real_abs x) (real_of_num 1) ∧ real_le (real_abs y) (real_of_num 1) ==> (real_le (acs x) (acs y) <=> real_le y x)
  #|thm ACS_MONO_LT = |- ∀ x y : real, real_le (real_neg (real_of_num 1)) x ∧ real_lt x y ∧ real_le y (real_of_num 1) ==> real_lt (acs y) (acs x)
  #|thm ACS_MONO_LE = |- ∀ x y : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x y ∧ real_le y (real_of_num 1) ==> real_le (acs y) (acs x)
  #|thm SIN_ACS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> sin (acs x) = sqrt (real_sub (real_of_num 1) (real_pow x 2))
  #|thm ACS_INJ = |- ∀ x y : real, real_le (real_abs x) (real_of_num 1) ∧ real_le (real_abs y) (real_of_num 1) ==> (acs x = acs y <=> x = y)
  #|thm ACS_ATN = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> acs x = real_sub (real_div pi (real_of_num 2)) (atn (real_div x (sqrt (real_sub (real_of_num 1) (real_pow x 2)))))
  #|thm ASN_PLUS_ACS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> real_add (asn x) (acs x) = real_div pi (real_of_num 2)
  #|thm ASN_ACS = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> asn x = real_sub (real_div pi (real_of_num 2)) (acs x)
  #|thm ACS_ASN = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 1) ==> acs x = real_sub (real_div pi (real_of_num 2)) (asn x)
  #|thm ASN_ATN = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 1) ==> asn x = atn (real_div x (sqrt (real_sub (real_of_num 1) (real_pow x 2))))
  #|thm ASN_ACS_SQRT_POS = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ==> asn x = acs (sqrt (real_sub (real_of_num 1) (real_pow x 2)))
  #|thm ASN_ACS_SQRT_NEG = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 0) ==> asn x = real_neg (acs (sqrt (real_sub (real_of_num 1) (real_pow x 2))))
  #|thm ACS_ASN_SQRT_POS = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ==> acs x = asn (sqrt (real_sub (real_of_num 1) (real_pow x 2)))
  #|thm ACS_ASN_SQRT_NEG = |- ∀ x : real, real_le (real_neg (real_of_num 1)) x ∧ real_le x (real_of_num 0) ==> acs x = real_sub pi (asn (sqrt (real_sub (real_of_num 1) (real_pow x 2))))
  #|thm CONTINUOUS_ON_CASN_REAL = |- continuous_on casn (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ w : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real w ∧ real_le (real_abs (Re w)) (real_of_num 1)) w))
  #|thm CONTINUOUS_WITHIN_CASN_REAL = |- ∀ z : cart(real, tybit0(`1`)), continuous casn (within (at z) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ w : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real w ∧ real_le (real_abs (Re w)) (real_of_num 1)) w)))
  #|thm CONTINUOUS_ON_CACS_REAL = |- continuous_on cacs (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ w : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real w ∧ real_le (real_abs (Re w)) (real_of_num 1)) w))
  #|thm CONTINUOUS_WITHIN_CACS_REAL = |- ∀ z : cart(real, tybit0(`1`)), continuous cacs (within (at z) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ w : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real w ∧ real_le (real_abs (Re w)) (real_of_num 1)) w)))
  #|thm LIM_CX_OVER_CEXP = |- `-->` (λ x : real, complex_div (Cx x) (cexp (Cx x))) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_Z_TIMES_CLOG = |- `-->` (λ z : cart(real, tybit0(`1`)), complex_mul z (clog z)) (Cx (real_of_num 0)) (at (Cx (real_of_num 0)))
  #|thm LIM_LOG_OVER_Z = |- `-->` (λ z : cart(real, tybit0(`1`)), complex_div (clog z) z) (Cx (real_of_num 0)) at_infinity[tybit0(`1`)]
  #|thm LIM_LOG_OVER_POWER = |- ∀ s : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re s) ==> `-->` (λ x : real, complex_div (clog (Cx x)) (cpow (Cx x) s)) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_LOG_OVER_X = |- `-->` (λ x : real, complex_div (clog (Cx x)) (Cx x)) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_LOG_OVER_POWER_N = |- ∀ s : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re s) ==> `-->` (λ n : num, complex_div (clog (Cx (real_of_num n))) (cpow (Cx (real_of_num n)) s)) (Cx (real_of_num 0)) sequentially
  #|thm LIM_LOG_OVER_N = |- `-->` (λ n : num, complex_div (clog (Cx (real_of_num n))) (Cx (real_of_num n))) (Cx (real_of_num 0)) sequentially
  #|thm LIM_1_OVER_POWER = |- ∀ s : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re s) ==> `-->` (λ n : num, complex_div (Cx (real_of_num 1)) (cpow (Cx (real_of_num n)) s)) (Cx (real_of_num 0)) sequentially
  #|thm LIM_INV_Z_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ w : cart(real, tybit0(`1`)), complex_inv (vector_add w z)) (Cx (real_of_num 0)) at_infinity[tybit0(`1`)]
  #|thm LIM_INV_Z = |- `-->` (λ z : cart(real, tybit0(`1`)), complex_inv z) (Cx (real_of_num 0)) at_infinity[tybit0(`1`)]
  #|thm LIM_INV_X_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ x : real, complex_inv (vector_add (Cx x) z)) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_INV_X = |- `-->` (λ x : real, complex_inv (Cx x)) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_INV_N_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ n : num, complex_inv (vector_add (Cx (real_of_num n)) z)) (Cx (real_of_num 0)) sequentially
  #|thm LIM_1_OVER_N = |- `-->` (λ n : num, complex_div (Cx (real_of_num 1)) (Cx (real_of_num n))) (Cx (real_of_num 0)) sequentially
  #|thm LIM_INV_N = |- `-->` (λ n : num, complex_inv (Cx (real_of_num n))) (Cx (real_of_num 0)) sequentially
  #|thm LIM_INV_Z_POW_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> `-->` (λ w : cart(real, tybit0(`1`)), complex_pow (complex_inv (vector_add w z)) n) (Cx (real_of_num 0)) at_infinity[tybit0(`1`)]
  #|thm LIM_INV_Z_POW = |- ∀ n : num, 1 <= n ==> `-->` (λ z : cart(real, tybit0(`1`)), complex_pow (complex_inv z) n) (Cx (real_of_num 0)) at_infinity[tybit0(`1`)]
  #|thm LIM_INV_X_POW_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ==> `-->` (λ x : real, complex_pow (complex_inv (vector_add (Cx x) z)) n) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_INV_X_POW = |- ∀ n : num, 1 <= n ==> `-->` (λ x : real, complex_pow (complex_inv (Cx x)) n) (Cx (real_of_num 0)) at_posinfinity
  #|thm LIM_INV_N_POW_OFFSET = |- ∀ z : cart(real, tybit0(`1`)), ∀ m : num, 1 <= m ==> `-->` (λ n : num, complex_pow (complex_inv (vector_add (Cx (real_of_num n)) z)) m) (Cx (real_of_num 0)) sequentially
  #|thm LIM_INV_N_POW = |- ∀ m : num, 1 <= m ==> `-->` (λ n : num, complex_pow (complex_inv (Cx (real_of_num n))) m) (Cx (real_of_num 0)) sequentially
  #|thm LIM_1_OVER_LOG = |- `-->` (λ n : num, complex_div (Cx (real_of_num 1)) (clog (Cx (real_of_num n)))) (Cx (real_of_num 0)) sequentially
  #|thm LIM_N_TIMES_POWN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (vector_norm z) (real_of_num 1) ==> `-->` (λ n : num, complex_mul (Cx (real_of_num n)) (complex_pow z n)) (Cx (real_of_num 0)) sequentially
  #|thm LIM_N_OVER_POWN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 1) (vector_norm z) ==> `-->` (λ n : num, complex_div (Cx (real_of_num n)) (complex_pow z n)) (Cx (real_of_num 0)) sequentially
  #|thm LIM_POWN = |- ∀ z : cart(real, tybit0(`1`)), real_lt (vector_norm z) (real_of_num 1) ==> `-->` (λ n : num, complex_pow z n) (Cx (real_of_num 0)) sequentially
  #|thm LIM_CSIN_OVER_X = |- `-->` (λ z : cart(real, tybit0(`1`)), complex_div (csin z) z) (Cx (real_of_num 1)) (at (Cx (real_of_num 0)))
  #|thm COMPLEX_ROOT_POLYFUN = |- ∀ n : num, ∀ z a : cart(real, tybit0(`1`)), 1 <= n ==> (complex_pow z n = a <=> vsum (`..` 0 n) (λ i : num, complex_mul (COND (i = 0) (vector_neg a) (COND (i = n) (Cx (real_of_num 1)) (Cx (real_of_num 0)))) (complex_pow z i)) = Cx (real_of_num 0))
  #|thm COMPLEX_ROOT_UNITY = |- ∀ n j : num, ¬(n = 0) ==> complex_pow (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n))))))) n = Cx (real_of_num 1)
  #|thm COMPLEX_ROOT_UNITY_EQ = |- ∀ n j k : num, ¬(n = 0) ==> (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n)))))) = cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num k) (real_of_num n)))))) <=> `==` j k (num_mod n))
  #|thm COMPLEX_ROOT_UNITY_EQ_1 = |- ∀ n j : num, ¬(n = 0) ==> (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n)))))) = Cx (real_of_num 1) <=> num_divides n j)
  #|thm FINITE_CARD_COMPLEX_ROOTS_UNITY = |- ∀ n : num, 1 <= n ==> FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z)) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%2` (complex_pow z n = Cx (real_of_num 1)) z)) <= n
  #|thm FINITE_COMPLEX_ROOTS_UNITY = |- ∀ n : num, ¬(n = 0) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z))
  #|thm FINITE_CARD_COMPLEX_ROOTS_UNITY_EXPLICIT = |- ∀ n : num, 1 <= n ==> FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ j : num, SETSPEC `GEN%PVAR%1` (j < n) (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n))))))))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ j : num, SETSPEC `GEN%PVAR%2` (j < n) (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n))))))))) = n
  #|thm COMPLEX_ROOTS_UNITY = |- ∀ n : num, 1 <= n ==> GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z) = GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ j : num, SETSPEC `GEN%PVAR%2` (j < n) (cexp (complex_mul (Cx (real_of_num 2)) (complex_mul (Cx pi) (complex_mul ii (Cx (real_div (real_of_num j) (real_of_num n))))))))
  #|thm CARD_COMPLEX_ROOTS_UNITY = |- ∀ n : num, 1 <= n ==> CARD (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z)) = n
  #|thm HAS_SIZE_COMPLEX_ROOTS_UNITY = |- ∀ n : num, 1 <= n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (complex_pow z n = Cx (real_of_num 1)) z)) n
  #|thm COMPLEX_NOT_ROOT_UNITY = |- ∀ n : num, 1 <= n ==> (∃ u : cart(real, tybit0(`1`)), vector_norm u = real_of_num 1 ∧ ¬(complex_pow u n = Cx (real_of_num 1)))
  #|thm ARG_CLOG = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Arg z) ==> Arg z = real_add (Im (clog (vector_neg z))) pi
  #|thm CONTINUOUS_AT_ARG = |- ∀ z : cart(real, tybit0(`1`)), ¬(real z ∧ real_le (real_of_num 0) (Re z)) ==> continuous (o Cx Arg) (at z)
  #|thm CONTINUOUS_ON_ARG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ z : cart(real, tybit0(`1`)), IN z s ∧ real z ==> real_lt (Re z) (real_of_num 0)) ==> continuous_on (o Cx Arg) s
  #|thm CONTINUOUS_WITHIN_UPPERHALF_ARG = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> continuous (o Cx Arg) (within (at z) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (Im z)) z)))
  #|thm CONTINUOUS_ON_UPPERHALF_ARG = |- continuous_on (o Cx Arg) (DIFF (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (Im z)) z)) (INSERT (Cx (real_of_num 0)) EMPTY[cart(real, tybit0(`1`))]))
  #|thm CONTINUOUS_ON_COMPOSE_ARG = |- ∀ s : cart(real, tybit0(`1`)) -> bool, ∀ p : real -> cart(real, 'N), continuous_on (o p drop) (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))])) ∧ p (real_mul (real_of_num 2) pi) = p (real_of_num 0) ∧ ¬IN (Cx (real_of_num 0)) s ==> continuous_on (λ z : cart(real, tybit0(`1`)), p (Arg z)) s
  #|thm OPEN_ARG_LTT = |- ∀ s t : real, real_le (real_of_num 0) s ∧ real_le t (real_mul (real_of_num 2) pi) ==> open (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_lt s (Arg z) ∧ real_lt (Arg z) t) z))
  #|thm OPEN_ARG_GT = |- ∀ t : real, open (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_lt t (Arg z)) z))
  #|thm CLOSED_ARG_LE = |- ∀ t : real, closed (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_le (Arg z) t) z))
  #|thm ARG_ATAN_UPPERHALF = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Im z) ==> Arg z = real_sub (real_div pi (real_of_num 2)) (atn (real_div (Re z) (Im z)))
  #|thm root = |- ∀ x : real, ∀ n : num, root n x = real_mul (real_sgn x) (exp (real_div (log (real_abs x)) (real_of_num n)))
  #|thm ROOT_0 = |- ∀ n : num, root n (real_of_num 0) = real_of_num 0
  #|thm ROOT_1 = |- ∀ n : num, root n (real_of_num 1) = real_of_num 1
  #|thm ROOT_2 = |- ∀ x : real, root 2 x = sqrt x
  #|thm ROOT_NEG = |- ∀ n : num, ∀ x : real, root n (real_neg x) = real_neg (root n x)
  #|thm ROOT_WORKS = |- ∀ n : num, ∀ x : real, real_sgn (root n x) = real_sgn x ∧ real_pow (root n x) n = COND (n = 0) (real_of_num 1) (real_mul (real_pow (real_sgn x) n) (real_abs x))
  #|thm REAL_POW_ROOT = |- ∀ n : num, ∀ x : real, ODD n ∨ ¬(n = 0) ∧ real_le (real_of_num 0) x ==> real_pow (root n x) n = x
  #|thm ROOT_POS_LT = |- ∀ n : num, ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (root n x)
  #|thm ROOT_POS_LE = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (root n x)
  #|thm ROOT_LT_0 = |- ∀ n : num, ∀ x : real, real_lt (real_of_num 0) (root n x) <=> real_lt (real_of_num 0) x
  #|thm ROOT_LE_0 = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) (root n x) <=> real_le (real_of_num 0) x
  #|thm ROOT_EQ_0 = |- ∀ n : num, ∀ x : real, root n x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_ROOT_MUL = |- ∀ n : num, ∀ x y : real, root n (real_mul x y) = real_mul (root n x) (root n y)
  #|thm REAL_ROOT_POW_GEN = |- ∀ m n : num, ∀ x : real, root n (real_pow x m) = real_pow (root n x) m
  #|thm REAL_ROOT_POW = |- ∀ n : num, ∀ x : real, ODD n ∨ ¬(n = 0) ∧ real_le (real_of_num 0) x ==> root n (real_pow x n) = x
  #|thm ROOT_UNIQUE = |- ∀ n : num, ∀ x y : real, real_pow y n = x ∧ (ODD n ∨ ¬(n = 0) ∧ real_le (real_of_num 0) y) ==> root n x = y
  #|thm REAL_ROOT_INV = |- ∀ n : num, ∀ x : real, root n (real_inv x) = real_inv (root n x)
  #|thm REAL_ROOT_DIV = |- ∀ n : num, ∀ x y : real, root n (real_div x y) = real_div (root n x) (root n y)
  #|thm ROOT_MONO_LT = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ∧ real_lt x y ==> real_lt (root n x) (root n y)
  #|thm ROOT_MONO_LE = |- ∀ n : num, ∀ x y : real, real_le x y ==> real_le (root n x) (root n y)
  #|thm ROOT_MONO_LT_EQ = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ==> (real_lt (root n x) (root n y) <=> real_lt x y)
  #|thm ROOT_MONO_LE_EQ = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ==> (real_le (root n x) (root n y) <=> real_le x y)
  #|thm ROOT_INJ = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ==> (root n x = root n y <=> x = y)
  #|thm REAL_ROOT_LE = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ∧ real_le (real_of_num 0) y ==> (real_le (root n x) y <=> real_le x (real_pow y n))
  #|thm REAL_LE_ROOT = |- ∀ n : num, ∀ x y : real, ¬(n = 0) ∧ real_le (real_of_num 0) x ==> (real_le x (root n y) <=> real_le (real_pow x n) y)
  #|thm LOG_ROOT = |- ∀ n : num, ∀ x : real, ¬(n = 0) ∧ real_lt (real_of_num 0) x ==> log (root n x) = real_div (log x) (real_of_num n)
  #|thm ROOT_EXP_LOG = |- ∀ n : num, ∀ x : real, ¬(n = 0) ∧ real_lt (real_of_num 0) x ==> root n x = exp (real_div (log x) (real_of_num n))
  #|thm ROOT_PRODUCT = |- ∀ n : num, ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> root n (product s f) = product s (λ i : '?1, root n (f i))
  #|thm SQRT_PRODUCT = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> sqrt (product s f) = product s (λ i : '?1, sqrt (f i))
  #|thm rpow = |- ∀ y x : real, rpow x y = COND (real_lt (real_of_num 0) x) (exp (real_mul y (log x))) (COND (x = real_of_num 0) (COND (y = real_of_num 0) (real_of_num 1) (real_of_num 0)) (COND (∃ m n : num, ODD m ∧ ODD n ∧ real_abs y = real_div (real_of_num m) (real_of_num n)) (real_neg (exp (real_mul y (log (real_neg x))))) (exp (real_mul y (log (real_neg x))))))
  #|thm RPOW_POW = |- ∀ x : real, ∀ n : num, rpow x (real_of_num n) = real_pow x n
  #|thm RPOW_0 = |- ∀ x : real, rpow x (real_of_num 0) = real_of_num 1
  #|thm RPOW_NEG = |- ∀ x y : real, rpow x (real_neg y) = real_inv (rpow x y)
  #|thm RPOW_ZERO = |- ∀ y : real, rpow (real_of_num 0) y = COND (y = real_of_num 0) (real_of_num 1) (real_of_num 0)
  #|thm RPOW_POS_LT = |- ∀ x y : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (rpow x y)
  #|thm RPOW_POS_LE = |- ∀ x y : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (rpow x y)
  #|thm RPOW_LT2 = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_lt x y ∧ real_lt (real_of_num 0) z ==> real_lt (rpow x z) (rpow y z)
  #|thm RPOW_LE2 = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le x y ∧ real_le (real_of_num 0) z ==> real_le (rpow x z) (rpow y z)
  #|thm REAL_ABS_RPOW = |- ∀ x y : real, real_abs (rpow x y) = rpow (real_abs x) y
  #|thm RPOW_ONE = |- ∀ z : real, rpow (real_of_num 1) z = real_of_num 1
  #|thm RPOW_RPOW = |- ∀ x y z : real, real_le (real_of_num 0) x ==> rpow (rpow x y) z = rpow x (real_mul y z)
  #|thm RPOW_LNEG = |- ∀ x y : real, rpow (real_neg x) y = COND (∃ m n : num, ODD m ∧ ODD n ∧ real_abs y = real_div (real_of_num m) (real_of_num n)) (real_neg (rpow x y)) (rpow x y)
  #|thm RPOW_EQ_0 = |- ∀ x y : real, rpow x y = real_of_num 0 <=> x = real_of_num 0 ∧ ¬(y = real_of_num 0)
  #|thm RPOW_MUL = |- ∀ x y z : real, rpow (real_mul x y) z = real_mul (rpow x z) (rpow y z)
  #|thm RPOW_INV = |- ∀ x y : real, rpow (real_inv x) y = real_inv (rpow x y)
  #|thm REAL_INV_RPOW = |- ∀ x y : real, real_inv (rpow x y) = rpow (real_inv x) y
  #|thm RPOW_DIV = |- ∀ x y z : real, rpow (real_div x y) z = real_div (rpow x z) (rpow y z)
  #|thm RPOW_PRODUCT = |- ∀ s : 'A -> bool, ∀ x : 'A -> real, ∀ y : real, FINITE s ==> rpow (product s x) y = product s (λ i : 'A, rpow (x i) y)
  #|thm RPOW_ADD = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> rpow x (real_add y z) = real_mul (rpow x y) (rpow x z)
  #|thm RPOW_SUB = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> rpow x (real_sub y z) = real_div (rpow x y) (rpow x z)
  #|thm RPOW_ADD_ALT = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ (x = real_of_num 0 ∧ real_add y z = real_of_num 0 ==> y = real_of_num 0 ∨ z = real_of_num 0) ==> rpow x (real_add y z) = real_mul (rpow x y) (rpow x z)
  #|thm RPOW_SUB_ALT = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ (x = real_of_num 0 ∧ y = z ==> y = real_of_num 0 ∨ z = real_of_num 0) ==> rpow x (real_sub y z) = real_div (rpow x y) (rpow x z)
  #|thm RPOW_SQRT = |- ∀ x : real, real_le (real_of_num 0) x ==> rpow x (real_div (real_of_num 1) (real_of_num 2)) = sqrt x
  #|thm RPOW_MONO_LE = |- ∀ a b x : real, real_le (real_of_num 1) x ∧ real_le a b ==> real_le (rpow x a) (rpow x b)
  #|thm RPOW_MONO_LT = |- ∀ a b x : real, real_lt (real_of_num 1) x ∧ real_lt a b ==> real_lt (rpow x a) (rpow x b)
  #|thm RPOW_MONO_LE_EQ = |- ∀ a b x : real, real_lt (real_of_num 1) x ==> (real_le (rpow x a) (rpow x b) <=> real_le a b)
  #|thm RPOW_MONO_LT_EQ = |- ∀ a b x : real, real_lt (real_of_num 1) x ==> (real_lt (rpow x a) (rpow x b) <=> real_lt a b)
  #|thm RPOW_INJ = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> (rpow x y = rpow x z <=> x = real_of_num 1 ∨ y = z)
  #|thm RPOW_LE_1 = |- ∀ x y : real, real_le (real_of_num 1) x ∧ real_le (real_of_num 0) y ==> real_le (real_of_num 1) (rpow x y)
  #|thm RPOW_LT_1 = |- ∀ x y : real, real_lt (real_of_num 1) x ∧ real_lt (real_of_num 0) y ==> real_lt (real_of_num 1) (rpow x y)
  #|thm RPOW_MONO_INV = |- ∀ a b x : real, real_lt (real_of_num 0) x ∧ real_le x (real_of_num 1) ∧ real_le b a ==> real_le (rpow x a) (rpow x b)
  #|thm RPOW_1_LE = |- ∀ a x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ∧ real_le (real_of_num 0) a ==> real_le (rpow x a) (real_of_num 1)
  #|thm REAL_ROOT_RPOW = |- ∀ n : num, ∀ x : real, ¬(n = 0) ∧ (real_le (real_of_num 0) x ∨ ODD n) ==> root n x = rpow x (real_inv (real_of_num n))
  #|thm LOG_RPOW = |- ∀ x y : real, real_lt (real_of_num 0) x ==> log (rpow x y) = real_mul y (log x)
  #|thm LOG_SQRT = |- ∀ x : real, real_lt (real_of_num 0) x ==> log (sqrt x) = real_div (log x) (real_of_num 2)
  #|thm RPOW_ADD_INTEGER = |- ∀ x m n : real, integer m ∧ integer n ∧ ¬(x = real_of_num 0 ∧ real_add m n = real_of_num 0 ∧ ¬(n = real_of_num 0)) ==> rpow x (real_add m n) = real_mul (rpow x m) (rpow x n)
  #|thm NORM_CPOW = |- ∀ w z : cart(real, tybit0(`1`)), real w ∧ real_lt (real_of_num 0) (Re w) ==> vector_norm (cpow w z) = rpow (vector_norm w) (Re z)
  #|thm REAL_MAX_RPOW = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_le (real_of_num 0) z ==> real_max (rpow x z) (rpow y z) = rpow (real_max x y) z
  #|thm REAL_MIN_RPOW = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_le (real_of_num 0) z ==> real_min (rpow x z) (rpow y z) = rpow (real_min x y) z
  #|thm SUMMABLE_ZETA = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 1) (Re z) ==> summable (from n) (λ k : num, complex_inv (cpow (Cx (real_of_num k)) z))
  #|thm SUMMABLE_ZETA_INTEGER = |- ∀ n m : num, 2 <= m ==> summable (from n) (λ k : num, complex_inv (complex_pow (Cx (real_of_num k)) m))
  #|thm HOMOTOPIC_CIRCLEMAPS_IMP_HOMOTOPIC_LOOPS = |- ∀ f g : cart(real, tybit0(`1`)) -> cart(real, 'N), ∀ s : cart(real, 'N) -> bool, homotopic_with (λ h : cart(real, tybit0(`1`)) -> cart(real, 'N), T) (subtopology euclidean[tybit0(`1`)] (sphere (vec[tybit0(`1`)] 0, real_of_num 1)), subtopology euclidean['N] s) f g ==> homotopic_loops s (o f (o cexp (λ t : cart(real, `1`), complex_mul (Cx (real_mul (real_of_num 2) (real_mul pi (drop t)))) ii))) (o g (o cexp (λ t : cart(real, `1`), complex_mul (Cx (real_mul (real_of_num 2) (real_mul pi (drop t)))) ii)))
  #|thm HOMOTOPIC_LOOPS_IMP_HOMOTOPIC_CIRCLEMAPS = |- ∀ p q : cart(real, `1`) -> cart(real, 'N), ∀ s : cart(real, 'N) -> bool, homotopic_loops s p q ==> homotopic_with (λ h : cart(real, tybit0(`1`)) -> cart(real, 'N), T) (subtopology euclidean[tybit0(`1`)] (sphere (vec[tybit0(`1`)] 0, real_of_num 1)), subtopology euclidean['N] s) (o p (λ z : cart(real, tybit0(`1`)), lift (real_div (Arg z) (real_mul (real_of_num 2) pi)))) (o q (λ z : cart(real, tybit0(`1`)), lift (real_div (Arg z) (real_mul (real_of_num 2) pi))))
  #|thm SIMPLY_CONNECTED_EQ_HOMOTOPIC_CIRCLEMAPS = |- ∀ s : cart(real, 'N) -> bool, simply_connected s <=> (∀ f g : cart(real, tybit0(`1`)) -> cart(real, 'N), continuous_on f (sphere (vec[tybit0(`1`)] 0, real_of_num 1)) ∧ SUBSET (IMAGE f (sphere (vec[tybit0(`1`)] 0, real_of_num 1))) s ∧ continuous_on g (sphere (vec[tybit0(`1`)] 0, real_of_num 1)) ∧ SUBSET (IMAGE g (sphere (vec[tybit0(`1`)] 0, real_of_num 1))) s ==> homotopic_with (λ h : cart(real, tybit0(`1`)) -> cart(real, 'N), T) (subtopology euclidean[tybit0(`1`)] (sphere (vec[tybit0(`1`)] 0, real_of_num 1)), subtopology euclidean['N] s) f g)
  #|thm SIMPLY_CONNECTED_EQ_CONTRACTIBLE_CIRCLEMAP = |- ∀ s : cart(real, 'N) -> bool, simply_connected s <=> path_connected s ∧ (∀ f : cart(real, tybit0(`1`)) -> cart(real, 'N), continuous_on f (sphere (vec[tybit0(`1`)] 0, real_of_num 1)) ∧ SUBSET (IMAGE f (sphere (vec[tybit0(`1`)] 0, real_of_num 1))) s ==> (∃ a : cart(real, 'N), homotopic_with (λ h : cart(real, tybit0(`1`)) -> cart(real, 'N), T) (subtopology euclidean[tybit0(`1`)] (sphere (vec[tybit0(`1`)] 0, real_of_num 1)), subtopology euclidean['N] s) f (λ x : cart(real, tybit0(`1`)), a)))
  #|thm HOMOTOPY_EQUIVALENT_SIMPLE_CONNECTEDNESS = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, homotopy_equivalent s t ==> (simply_connected s <=> simply_connected t)
  #|thm HAS_DERIVATIVE_POLAR = |- ∀ z : cart(real, tybit0(`1`)), has_derivative (λ w : cart(real, tybit0(`1`)), complex_mul (Cx (Re w)) (cexp (complex_mul ii (Cx (Im w))))) (λ h : cart(real, tybit0(`1`)), matrix_vector_mul (vector[cart(real, tybit0(`1`)), tybit0(`1`)] (CONS (vector[real, tybit0(`1`)] (CONS (cos (Im z)) (CONS (real_mul (real_neg (Re z)) (sin (Im z))) NIL[real]))) (CONS (vector[real, tybit0(`1`)] (CONS (sin (Im z)) (CONS (real_mul (Re z) (cos (Im z))) NIL[real]))) NIL[cart(real, tybit0(`1`))]))) h) (at z)
  #|thm HAS_ABSOLUTE_INTEGRAL_CHANGE_OF_VARIABLES_POLAR = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, 'N), ∀ b : cart(real, 'N), absolutely_integrable_on f UNIV[cart(real, tybit0(`1`))] ∧ integral UNIV[cart(real, tybit0(`1`))] f = b <=> absolutely_integrable_on (λ z : cart(real, tybit0(`1`)), `%` (Re z) (f (complex_mul (Cx (Re z)) (cexp (complex_mul ii (Cx (Im z))))))) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (Re z) ∧ real_le (real_of_num 0) (Im z) ∧ real_le (Im z) (real_mul (real_of_num 2) pi)) z)) ∧ integral (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%2` (real_le (real_of_num 0) (Re z) ∧ real_le (real_of_num 0) (Im z) ∧ real_le (Im z) (real_mul (real_of_num 2) pi)) z)) (λ z : cart(real, tybit0(`1`)), `%` (Re z) (f (complex_mul (Cx (Re z)) (cexp (complex_mul ii (Cx (Im z))))))) = b
  #|thm ABSOLUTELY_INTEGRABLE_CHANGE_OF_VARIABLES_POLAR = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, 'N), absolutely_integrable_on f UNIV[cart(real, tybit0(`1`))] <=> absolutely_integrable_on (λ z : cart(real, tybit0(`1`)), `%` (Re z) (f (complex_mul (Cx (Re z)) (cexp (complex_mul ii (Cx (Im z))))))) (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (Re z) ∧ real_le (real_of_num 0) (Im z) ∧ real_le (Im z) (real_mul (real_of_num 2) pi)) z))
  #|thm FUBINI_POLAR = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, 'N), absolutely_integrable_on f UNIV[cart(real, tybit0(`1`))] ==> negligible (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ r : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop r) ∧ ¬absolutely_integrable_on (λ t : cart(real, `1`), `%` (drop r) (f (complex_mul (Cx (drop r)) (cexp (complex_mul ii (Cx (drop t))))))) (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))]))) r)) ∧ absolutely_integrable_on (λ r : cart(real, `1`), integral (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))])) (λ t : cart(real, `1`), `%` (drop r) (f (complex_mul (Cx (drop r)) (cexp (complex_mul ii (Cx (drop t)))))))) (GSPEC (λ `GEN%PVAR%2` : cart(real, `1`), ∃ r : cart(real, `1`), SETSPEC `GEN%PVAR%2` (real_le (real_of_num 0) (drop r)) r)) ∧ integral (GSPEC (λ `GEN%PVAR%3` : cart(real, `1`), ∃ r : cart(real, `1`), SETSPEC `GEN%PVAR%3` (real_le (real_of_num 0) (drop r)) r)) (λ r : cart(real, `1`), integral (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))])) (λ t : cart(real, `1`), `%` (drop r) (f (complex_mul (Cx (drop r)) (cexp (complex_mul ii (Cx (drop t)))))))) = integral UNIV[cart(real, tybit0(`1`))] f
  #|thm FUBINI_TONELLI_POLAR = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, 'N), measurable_on f UNIV[cart(real, tybit0(`1`))] ==> (absolutely_integrable_on f UNIV[cart(real, tybit0(`1`))] <=> negligible (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ r : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop r) ∧ ¬absolutely_integrable_on (λ t : cart(real, `1`), `%` (drop r) (f (complex_mul (Cx (drop r)) (cexp (complex_mul ii (Cx (drop t))))))) (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))]))) r)) ∧ integrable_on (λ r : cart(real, `1`), integral (closed_interval (CONS (vec[`1`] 0, lift (real_mul (real_of_num 2) pi)) NIL[prod(cart(real, `1`), cart(real, `1`))])) (λ t : cart(real, `1`), `%` (drop r) (lift (vector_norm (f (complex_mul (Cx (drop r)) (cexp (complex_mul ii (Cx (drop t)))))))))) (GSPEC (λ `GEN%PVAR%2` : cart(real, `1`), ∃ r : cart(real, `1`), SETSPEC `GEN%PVAR%2` (real_le (real_of_num 0) (drop r)) r)))
  #|
  #|state pair_def cexp
  #|state pair_def ccos
  #|state pair_def csin
  #|state pair_def exp
  #|state pair_def sin
  #|state pair_def cos
  #|state pair_def log_def
  #|state pair_def pi
  #|state pair_def Arg_DEF
  #|state pair_def rotate2d
  #|state pair_def ctan
  #|state pair_def tan_def
  #|state pair_def clog
  #|state pair_def cpow
  #|state pair_def unwinding
  #|state pair_def catn
  #|state pair_def atn
  #|state pair_def casn
  #|state pair_def cacs
  #|state pair_def asn
  #|state pair_def acs
  #|state pair_def root
  #|state pair_def rpow

///|
fn init {
  @theory.register_interface("Multivariate/transcendentals", theory_interface)
}
