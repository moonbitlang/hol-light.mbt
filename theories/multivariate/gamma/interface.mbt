// Checked-in human-readable theory interface for Multivariate/gamma.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/gamma`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/gamma"
  #|
  #|const euler_mascheroni : real
  #|const lgamma : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const cgamma : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const gamma : real -> real
  #|
  #|def euler_mascheroni = reallim sequentially (λ n : num, real_sub (sum (`..` 1 n) (λ k : num, real_inv (real_of_num k))) (log (real_of_num n)))
  #|def lgamma = (λ _v1 : cart(real, tybit0(`1`)), lim sequentially (λ n : num, vector_sub (vector_sub (complex_mul _v1 (clog (Cx (real_of_num n)))) (clog _v1)) (vsum (`..` 1 n) (λ m : num, clog (complex_div (vector_add (Cx (real_of_num m)) _v1) (Cx (real_of_num m)))))))
  #|def cgamma = (λ _v1 : cart(real, tybit0(`1`)), lim sequentially (λ n : num, complex_div (complex_mul (cpow (Cx (real_of_num n)) _v1) (Cx (real_of_num (FACT n)))) (cproduct (`..` 0 n) (λ m : num, vector_add _v1 (Cx (real_of_num m))))))
  #|def gamma = (λ _v1 : real, Re (cgamma (Cx _v1)))
  #|
  #|thm euler_mascheroni = |- euler_mascheroni = reallim sequentially (λ n : num, real_sub (sum (`..` 1 n) (λ k : num, real_inv (real_of_num k))) (log (real_of_num n)))
  #|thm EULER_MASCHERONI = |- `--->` (λ n : num, real_sub (sum (`..` 1 n) (λ k : num, real_inv (real_of_num k))) (log (real_of_num n))) euler_mascheroni sequentially
  #|thm LOG2_APPROX_40 = |- real_le (real_abs (real_sub (log (real_of_num 2)) (real_div (real_of_num 381061692393) (real_of_num 549755813888)))) (real_inv (real_pow (real_of_num 2) 40))
  #|thm EULER_MASCHERONI_APPROX_32 = |- real_le (real_abs (real_sub euler_mascheroni (real_div (real_of_num 2479122403) (real_of_num 4294967296)))) (real_inv (real_pow (real_of_num 2) 32))
  #|thm lgamma = |- ∀ z : cart(real, tybit0(`1`)), lgamma z = lim sequentially (λ n : num, vector_sub (vector_sub (complex_mul z (clog (Cx (real_of_num n)))) (clog z)) (vsum (`..` 1 n) (λ m : num, clog (complex_div (vector_add (Cx (real_of_num m)) z) (Cx (real_of_num m))))))
  #|thm LGAMMA = |- ∀ z : cart(real, tybit0(`1`)), (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> `-->` (λ n : num, vector_sub (vector_sub (complex_mul z (clog (Cx (real_of_num n)))) (clog z)) (vsum (`..` 1 n) (λ m : num, clog (complex_div (vector_add (Cx (real_of_num m)) z) (Cx (real_of_num m)))))) (lgamma z) sequentially
  #|thm COMPLEX_DIFFERENTIABLE_AT_LGAMMA = |- ∀ z : cart(real, tybit0(`1`)), (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> complex_differentiable lgamma (at z)
  #|thm LGAMMA_ALT = |- ∀ z : cart(real, tybit0(`1`)), (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> `-->` (λ n : num, vector_sub (vector_add (complex_mul z (clog (Cx (real_of_num n)))) (clog (Cx (real_of_num (FACT n))))) (vsum (`..` 0 n) (λ m : num, clog (vector_add (Cx (real_of_num m)) z)))) (lgamma z) sequentially
  #|thm LGAMMA_ALT2 = |- ∀ z : cart(real, tybit0(`1`)), (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> `-->` (λ n : num, vector_sub (vsum (`..` 1 n) (λ m : num, vector_sub (complex_mul z (clog (vector_add (Cx (real_of_num 1)) (complex_div (Cx (real_of_num 1)) (Cx (real_of_num m)))))) (clog (vector_add (Cx (real_of_num 1)) (complex_div z (Cx (real_of_num m))))))) (clog z)) (lgamma z) sequentially
  #|thm cgamma = |- ∀ z : cart(real, tybit0(`1`)), cgamma z = lim sequentially (λ n : num, complex_div (complex_mul (cpow (Cx (real_of_num n)) z) (Cx (real_of_num (FACT n)))) (cproduct (`..` 0 n) (λ m : num, vector_add z (Cx (real_of_num m)))))
  #|thm CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ n : num, complex_div (complex_mul (cpow (Cx (real_of_num n)) z) (Cx (real_of_num (FACT n)))) (cproduct (`..` 0 n) (λ m : num, vector_add z (Cx (real_of_num m))))) (cgamma z) sequentially
  #|thm CGAMMA_EQ_0 = |- ∀ z : cart(real, tybit0(`1`)), cgamma z = Cx (real_of_num 0) <=> (∃ n : num, vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))
  #|thm CGAMMA_LGAMMA = |- ∀ z : cart(real, tybit0(`1`)), cgamma z = COND (∃ n : num, vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0)) (Cx (real_of_num 0)) (cexp (lgamma z))
  #|thm CGAMMA_RECURRENCE_ALT = |- ∀ z : cart(real, tybit0(`1`)), cgamma z = complex_div (cgamma (vector_add z (Cx (real_of_num 1)))) z
  #|thm CGAMMA_1 = |- cgamma (Cx (real_of_num 1)) = Cx (real_of_num 1)
  #|thm CGAMMA_RECURRENCE = |- ∀ z : cart(real, tybit0(`1`)), cgamma (vector_add z (Cx (real_of_num 1))) = COND (z = Cx (real_of_num 0)) (Cx (real_of_num 1)) (complex_mul z (cgamma z))
  #|thm CGAMMA_FACT = |- ∀ n : num, cgamma (Cx (real_of_num (n + 1))) = Cx (real_of_num (FACT n))
  #|thm CGAMMA_POLES = |- ∀ n : num, cgamma (vector_neg (Cx (real_of_num n))) = Cx (real_of_num 0)
  #|thm COMPLEX_DIFFERENTIABLE_AT_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> complex_differentiable cgamma (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> complex_differentiable cgamma (within (at z) s)
  #|thm HOLOMORPHIC_ON_CGAMMA = |- ∀ s : cart(real, tybit0(`1`)) -> bool, SUBSET s (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) z)) ==> holomorphic_on cgamma s
  #|thm CONTINUOUS_AT_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> continuous cgamma (at z)
  #|thm CONTINUOUS_WITHIN_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), ∀ s : cart(real, tybit0(`1`)) -> bool, (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) ==> continuous cgamma (within (at z) s)
  #|thm CONTINUOUS_ON_CGAMMA = |- ∀ s : cart(real, tybit0(`1`)) -> bool, SUBSET s (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (∀ n : num, ¬(vector_add z (Cx (real_of_num n)) = Cx (real_of_num 0))) z)) ==> continuous_on cgamma s
  #|thm CGAMMA_SIMPLE_POLES = |- ∀ n : num, `-->` (λ z : cart(real, tybit0(`1`)), complex_mul (vector_add z (Cx (real_of_num n))) (cgamma z)) (complex_div (complex_pow (vector_neg (Cx (real_of_num 1))) n) (Cx (real_of_num (FACT n)))) (at (vector_neg (Cx (real_of_num n))))
  #|thm CNJ_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), cnj (cgamma z) = cgamma (cnj z)
  #|thm REAL_GAMMA = |- ∀ z : cart(real, tybit0(`1`)), real z ==> real (cgamma z)
  #|thm RE_POS_CGAMMA_REAL = |- ∀ z : cart(real, tybit0(`1`)), real z ∧ real_le (real_of_num 0) (Re z) ==> real_le (real_of_num 0) (Re (cgamma z))
  #|thm CGAMMA_LEGENDRE_ALT = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cgamma z) (cgamma (vector_add z (complex_div (Cx (real_of_num 1)) (Cx (real_of_num 2))))) = complex_mul (cpow (Cx (real_of_num 2)) (vector_sub (Cx (real_of_num 1)) (complex_mul (Cx (real_of_num 2)) z))) (complex_mul (cgamma (complex_div (Cx (real_of_num 1)) (Cx (real_of_num 2)))) (cgamma (complex_mul (Cx (real_of_num 2)) z)))
  #|thm CGAMMA_REFLECTION = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cgamma z) (cgamma (vector_sub (Cx (real_of_num 1)) z)) = complex_div (Cx pi) (csin (complex_mul (Cx pi) z))
  #|thm CGAMMA_HALF = |- cgamma (complex_div (Cx (real_of_num 1)) (Cx (real_of_num 2))) = Cx (sqrt pi)
  #|thm CGAMMA_LEGENDRE = |- ∀ z : cart(real, tybit0(`1`)), complex_mul (cgamma z) (cgamma (vector_add z (complex_div (Cx (real_of_num 1)) (Cx (real_of_num 2))))) = complex_mul (cpow (Cx (real_of_num 2)) (vector_sub (Cx (real_of_num 1)) (complex_mul (Cx (real_of_num 2)) z))) (complex_mul (Cx (sqrt pi)) (cgamma (complex_mul (Cx (real_of_num 2)) z)))
  #|thm CGAMMA_WEIERSTRASS = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ n : num, complex_mul (complex_div (cexp (complex_mul (vector_neg (Cx euler_mascheroni)) z)) z) (cproduct (`..` 1 n) (λ k : num, complex_div (cexp (complex_div z (Cx (real_of_num k)))) (vector_add (Cx (real_of_num 1)) (complex_div z (Cx (real_of_num k))))))) (cgamma z) sequentially
  #|thm COMPLEX_DIFFERENTIABLE_AT_RECIP_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), complex_differentiable (o complex_inv cgamma) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_WITHIN_RECIP_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), ∀ s : cart(real, tybit0(`1`)) -> bool, complex_differentiable (o complex_inv cgamma) (within (at z) s)
  #|thm HOLOMORPHIC_ON_RECIP_CGAMMA = |- ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on (o complex_inv cgamma) s
  #|thm CONTINUOUS_AT_RECIP_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), continuous (o complex_inv cgamma) (at z)
  #|thm CONTINUOUS_WITHIN_RECIP_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), ∀ s : cart(real, tybit0(`1`)) -> bool, continuous (o complex_inv cgamma) (within (at z) s)
  #|thm CONTINUOUS_ON_RECIP_CGAMMA = |- ∀ s : cart(real, tybit0(`1`)) -> bool, continuous_on (o complex_inv cgamma) s
  #|thm RECIP_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ n : num, complex_div (cproduct (`..` 0 n) (λ m : num, vector_add z (Cx (real_of_num m)))) (complex_mul (cpow (Cx (real_of_num n)) z) (Cx (real_of_num (FACT n))))) (complex_inv (cgamma z)) sequentially
  #|thm RECIP_CGAMMA_WEIERSTRASS = [z : cart(real, tybit0(`1`))] |- ∀ n : '?1, `-->` (λ n : num, complex_mul z (complex_mul (cexp (complex_mul (Cx euler_mascheroni) z)) (cproduct (`..` 1 n) (λ k : num, complex_div (vector_add (Cx (real_of_num 1)) (complex_div z (Cx (real_of_num k)))) (cexp (complex_div z (Cx (real_of_num k)))))))) (complex_inv (cgamma z)) sequentially
  #|thm gamma = |- ∀ x : real, gamma x = Re (cgamma (Cx x))
  #|thm CX_GAMMA = |- ∀ x : real, Cx (gamma x) = cgamma (Cx x)
  #|thm GAMMA = |- ∀ x : real, `--->` (λ n : num, real_div (real_mul (rpow (real_of_num n) x) (real_of_num (FACT n))) (product (`..` 0 n) (λ m : num, real_add x (real_of_num m)))) (gamma x) sequentially
  #|thm GAMMA_EQ_0 = |- ∀ x : real, gamma x = real_of_num 0 <=> (∃ n : num, real_add x (real_of_num n) = real_of_num 0)
  #|thm REAL_DIFFERENTIABLE_AT_GAMMA = |- ∀ x : real, (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) ==> real_differentiable gamma (atreal x)
  #|thm REAL_DIFFERENTIABLE_WITHIN_GAMMA = |- ∀ x : real, ∀ s : real -> bool, (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) ==> real_differentiable gamma (within (atreal x) s)
  #|thm REAL_DIFFERENTIABLE_ON_GAMMA = |- ∀ s : real -> bool, SUBSET s (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) x)) ==> real_differentiable_on gamma s
  #|thm REAL_CONTINUOUS_ATREAL_GAMMA = |- ∀ x : real, (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) ==> real_continuous gamma (atreal x)
  #|thm REAL_CONTINUOUS_WITHIN_GAMMA = |- ∀ x : real, ∀ s : real -> bool, (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) ==> real_continuous gamma (within (atreal x) s)
  #|thm REAL_CONTINUOUS_ON_GAMMA = |- ∀ s : real -> bool, SUBSET s (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∀ n : num, ¬(real_add x (real_of_num n) = real_of_num 0)) x)) ==> real_continuous_on gamma s
  #|thm REAL_DIFFERENTIABLE_ATREAL_RECIP_GAMMA = |- ∀ x : real, real_differentiable (o real_inv gamma) (atreal x)
  #|thm REAL_DIFFERENTIABLE_WITHIN_RECIP_GAMMA = |- ∀ x : real, ∀ s : real -> bool, real_differentiable (o real_inv gamma) (within (atreal x) s)
  #|thm REAL_DIFFERENTIABLE_ON_RECIP_GAMMA = |- ∀ s : real -> bool, real_differentiable_on (o real_inv gamma) s
  #|thm REAL_CONTINUOUS_ATREAL_RECIP_GAMMA = |- ∀ x : real, real_continuous (o real_inv gamma) (atreal x)
  #|thm REAL_CONTINUOUS_WITHINREAL_RECIP_GAMMA = |- ∀ x : real, ∀ s : real -> bool, real_continuous (o real_inv gamma) (within (atreal x) s)
  #|thm REAL_CONTINUOUS_ON_RECIP_GAMMA = |- ∀ s : real -> bool, real_continuous_on (o real_inv gamma) s
  #|thm GAMMA_RECURRENCE_ALT = |- ∀ x : real, gamma x = real_div (gamma (real_add x (real_of_num 1))) x
  #|thm GAMMA_1 = |- gamma (real_of_num 1) = real_of_num 1
  #|thm GAMMA_RECURRENCE = |- ∀ x : real, gamma (real_add x (real_of_num 1)) = COND (x = real_of_num 0) (real_of_num 1) (real_mul x (gamma x))
  #|thm GAMMA_FACT = |- ∀ n : num, gamma (real_of_num (n + 1)) = real_of_num (FACT n)
  #|thm GAMMA_POLES = |- ∀ n : num, gamma (real_neg (real_of_num n)) = real_of_num 0
  #|thm GAMMA_SIMPLE_POLES = |- ∀ n : num, `--->` (λ x : real, real_mul (real_add x (real_of_num n)) (gamma x)) (real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (FACT n))) (atreal (real_neg (real_of_num n)))
  #|thm GAMMA_POS_LE = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (gamma x)
  #|thm GAMMA_POS_LT = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (gamma x)
  #|thm GAMMA_LEGENDRE_ALT = |- ∀ x : real, real_mul (gamma x) (gamma (real_add x (real_div (real_of_num 1) (real_of_num 2)))) = real_mul (rpow (real_of_num 2) (real_sub (real_of_num 1) (real_mul (real_of_num 2) x))) (real_mul (gamma (real_div (real_of_num 1) (real_of_num 2))) (gamma (real_mul (real_of_num 2) x)))
  #|thm GAMMA_REFLECTION = |- ∀ x : real, real_mul (gamma x) (gamma (real_sub (real_of_num 1) x)) = real_div pi (sin (real_mul pi x))
  #|thm GAMMA_HALF = |- gamma (real_div (real_of_num 1) (real_of_num 2)) = sqrt pi
  #|thm GAMMA_LEGENDRE = |- ∀ x : real, real_mul (gamma x) (gamma (real_add x (real_div (real_of_num 1) (real_of_num 2)))) = real_mul (rpow (real_of_num 2) (real_sub (real_of_num 1) (real_mul (real_of_num 2) x))) (real_mul (sqrt pi) (gamma (real_mul (real_of_num 2) x)))
  #|thm GAMMA_WEIERSTRASS = |- ∀ x : real, `--->` (λ n : num, real_mul (real_div (exp (real_mul (real_neg euler_mascheroni) x)) x) (product (`..` 1 n) (λ k : num, real_div (exp (real_div x (real_of_num k))) (real_add (real_of_num 1) (real_div x (real_of_num k)))))) (gamma x) sequentially
  #|thm REAL_LOG_CONVEX_GAMMA = |- ∀ s : real -> bool, (∀ x : real, IN x s ==> real_lt (real_of_num 0) x) ==> real_log_convex_on gamma s
  #|thm GAMMA_REAL_LOG_CONVEX_UNIQUE = |- ∀ f : real -> real, f (real_of_num 1) = real_of_num 1 ∧ (∀ x : real, real_lt (real_of_num 0) x ==> f (real_add x (real_of_num 1)) = real_mul x (f x)) ∧ (∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (f x)) ∧ real_log_convex_on f (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt (real_of_num 0) x) x)) ==> (∀ x : real, real_lt (real_of_num 0) x ==> f x = gamma x)
  #|thm EULER_HAS_INTEGRAL_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> has_integral (λ t : cart(real, `1`), complex_div (cpow (Cx (drop t)) (vector_sub z (Cx (real_of_num 1)))) (cexp (Cx (drop t)))) (cgamma z) (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ t : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop t)) t))
  #|thm EULER_INTEGRAL = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> integral (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ t : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop t)) t)) (λ t : cart(real, `1`), complex_div (cpow (Cx (drop t)) (vector_sub z (Cx (real_of_num 1)))) (cexp (Cx (drop t)))) = cgamma z
  #|thm EULER_INTEGRABLE = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> integrable_on (λ t : cart(real, `1`), complex_div (cpow (Cx (drop t)) (vector_sub z (Cx (real_of_num 1)))) (cexp (Cx (drop t)))) (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ t : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop t)) t))
  #|thm EULER_HAS_REAL_INTEGRAL_GAMMA = |- ∀ x : real, real_lt (real_of_num 0) x ==> has_real_integral (λ t : real, real_div (rpow t (real_sub x (real_of_num 1))) (exp t)) (gamma x) (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) t) t))
  #|thm EULER_REAL_INTEGRAL = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_integral (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) t) t)) (λ t : real, real_div (rpow t (real_sub x (real_of_num 1))) (exp t)) = gamma x
  #|thm EULER_REAL_INTEGRABLE = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_integrable_on (λ t : real, real_div (rpow t (real_sub x (real_of_num 1))) (exp t)) (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) t) t))
  #|thm EULER_ORIGINAL_REAL_INTEGRABLE = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_integrable_on (λ t : real, rpow (real_neg (log t)) (real_sub x (real_of_num 1))) (closed_real_interval (CONS (real_of_num 0, real_of_num 1) NIL[prod(real, real)]))
  #|thm EULER_ORIGINAL_INTEGRABLE = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> integrable_on (λ t : cart(real, `1`), cpow (vector_neg (clog (Cx (drop t)))) (vector_sub z (Cx (real_of_num 1)))) (closed_interval (CONS (vec[`1`] 0, vec[`1`] 1) NIL[prod(cart(real, `1`), cart(real, `1`))]))
  #|thm EULER_ORIGINAL_HAS_INTEGRAL_CGAMMA = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> has_integral (λ t : cart(real, `1`), cpow (vector_neg (clog (Cx (drop t)))) (vector_sub z (Cx (real_of_num 1)))) (cgamma z) (closed_interval (CONS (vec[`1`] 0, vec[`1`] 1) NIL[prod(cart(real, `1`), cart(real, `1`))]))
  #|thm EULER_ORIGINAL_INTEGRAL = |- ∀ z : cart(real, tybit0(`1`)), real_lt (real_of_num 0) (Re z) ==> integral (closed_interval (CONS (vec[`1`] 0, vec[`1`] 1) NIL[prod(cart(real, `1`), cart(real, `1`))])) (λ t : cart(real, `1`), cpow (vector_neg (clog (Cx (drop t)))) (vector_sub z (Cx (real_of_num 1)))) = cgamma z
  #|thm EULER_ORIGINAL_HAS_REAL_INTEGRAL_GAMMA = |- ∀ x : real, real_lt (real_of_num 0) x ==> has_real_integral (λ t : real, rpow (real_neg (log t)) (real_sub x (real_of_num 1))) (gamma x) (closed_real_interval (CONS (real_of_num 0, real_of_num 1) NIL[prod(real, real)]))
  #|thm EULER_ORIGINAL_REAL_INTEGRAL = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_integral (closed_real_interval (CONS (real_of_num 0, real_of_num 1) NIL[prod(real, real)])) (λ t : real, rpow (real_neg (log t)) (real_sub x (real_of_num 1))) = gamma x
  #|thm LGAMMA_STIRLING_INTEGRALS_EXIST = |- ∀ z : cart(real, tybit0(`1`)), ∀ n : num, 1 <= n ∧ (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> integrable_on (λ t : cart(real, `1`), complex_div (Cx (bernoulli n (frac (drop t)))) (complex_pow (vector_add z (Cx (drop t))) n)) (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ t : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop t)) t))
  #|thm LGAMMA_STIRLING = |- ∀ z : cart(real, tybit0(`1`)), ∀ p : num, (Im z = real_of_num 0 ==> real_lt (real_of_num 0) (Re z)) ==> lgamma z = vector_add (vector_add (vector_sub (complex_mul (vector_sub z (complex_div (Cx (real_of_num 1)) (Cx (real_of_num 2)))) (clog z)) z) (Cx (real_div (log (real_mul (real_of_num 2) pi)) (real_of_num 2)))) (vector_sub (vsum (`..` 1 p) (λ k : num, complex_div (Cx (real_div (bernoulli (2 * k) (real_of_num 0)) (real_sub (real_mul (real_of_num 4) (real_pow (real_of_num k) 2)) (real_mul (real_of_num 2) (real_of_num k))))) (complex_pow z (2 * k - 1)))) (complex_div (integral (GSPEC (λ `GEN%PVAR%1` : cart(real, `1`), ∃ t : cart(real, `1`), SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) (drop t)) t)) (λ t : cart(real, `1`), complex_div (Cx (bernoulli (2 * p + 1) (frac (drop t)))) (complex_pow (vector_add z (Cx (drop t))) (2 * p + 1)))) (Cx (real_of_num (2 * p + 1)))))
  #|thm LOG_GAMMA_STIRLING = |- ∀ x : real, ∀ p : num, real_lt (real_of_num 0) x ==> log (gamma x) = real_add (real_add (real_sub (real_mul (real_sub x (real_div (real_of_num 1) (real_of_num 2))) (log x)) x) (real_div (log (real_mul (real_of_num 2) pi)) (real_of_num 2))) (real_sub (sum (`..` 1 p) (λ k : num, real_div (real_div (bernoulli (2 * k) (real_of_num 0)) (real_sub (real_mul (real_of_num 4) (real_pow (real_of_num k) 2)) (real_mul (real_of_num 2) (real_of_num k)))) (real_pow x (2 * k - 1)))) (real_div (real_integral (GSPEC (λ `GEN%PVAR%1` : real, ∃ t : real, SETSPEC `GEN%PVAR%1` (real_le (real_of_num 0) t) t)) (λ t : real, real_div (bernoulli (2 * p + 1) (frac t)) (real_pow (real_add x t) (2 * p + 1)))) (real_of_num (2 * p + 1))))
  #|thm CSIN_PRODUCT = |- ∀ z : cart(real, tybit0(`1`)), `-->` (λ n : num, complex_mul z (cproduct (`..` 1 n) (λ m : num, vector_sub (Cx (real_of_num 1)) (complex_pow (complex_div z (Cx (real_mul pi (real_of_num m)))) 2)))) (csin z) sequentially
  #|thm SIN_PRODUCT = |- ∀ x : real, `--->` (λ n : num, real_mul x (product (`..` 1 n) (λ m : num, real_sub (real_of_num 1) (real_pow (real_div x (real_mul pi (real_of_num m))) 2)))) (sin x) sequentially
  #|thm WALLIS_ALT = |- `--->` (λ n : num, product (`..` 1 n) (λ k : num, real_mul (real_div (real_mul (real_of_num 2) (real_of_num k)) (real_sub (real_mul (real_of_num 2) (real_of_num k)) (real_of_num 1))) (real_div (real_mul (real_of_num 2) (real_of_num k)) (real_add (real_mul (real_of_num 2) (real_of_num k)) (real_of_num 1))))) (real_div pi (real_of_num 2)) sequentially
  #|thm WALLIS = |- `--->` (λ n : num, real_div (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 4) (real_mul (real_of_num (FACT (2 * n))) (real_of_num (FACT (2 * n + 1))))) (real_div pi (real_of_num 2)) sequentially
  #|thm GAUSSIAN_INTEGRAL = |- has_real_integral (λ x : real, exp (real_neg (real_pow x 2))) (sqrt pi) UNIV[real]
  #|
  #|state pair_def euler_mascheroni
  #|state pair_def lgamma
  #|state pair_def cgamma
  #|state pair_def gamma

///|
fn init {
  @theory.register_interface("Multivariate/gamma", theory_interface)
}
