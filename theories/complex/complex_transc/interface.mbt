// Checked-in human-readable theory interface for Complex/complex_transc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/complex_transc`.

///|
pub let theory_interface : String =
  #|theory "Complex/complex_transc"
  #|
  #|const csqrt : complex -> complex
  #|const cexp : complex -> complex
  #|const ccos : complex -> complex
  #|const csin : complex -> complex
  #|const clog : complex -> complex
  #|const unwinding : complex -> complex
  #|
  #|def csqrt = (λ _v1 : complex, COND (Im _v1 = real_of_num 0) (COND (real_le (real_of_num 0) (Re _v1)) (complex (sqrt (Re _v1), real_of_num 0)) (complex (real_of_num 0, sqrt (real_neg (Re _v1))))) (complex (sqrt (real_div (real_add (complex_norm _v1) (Re _v1)) (real_of_num 2)), real_mul (real_div (Im _v1) (real_abs (Im _v1))) (sqrt (real_div (real_sub (complex_norm _v1) (Re _v1)) (real_of_num 2))))))
  #|def cexp = (λ _v1 : complex, complex_mul (Cx (exp (Re _v1))) (complex (cos (Im _v1), sin (Im _v1))))
  #|def ccos = (λ _v1 : complex, complex_div (complex_add (cexp (complex_mul ii _v1)) (cexp (complex_mul (complex_neg ii) _v1))) (Cx (real_of_num 2)))
  #|def csin = (λ _v1 : complex, complex_div (complex_sub (cexp (complex_mul ii _v1)) (cexp (complex_mul (complex_neg ii) _v1))) (complex_mul (Cx (real_of_num 2)) ii))
  #|def clog = (λ _v1 : complex, `@` (λ w : complex, cexp w = _v1 ∧ real_lt (real_neg pi) (Im w) ∧ real_le (Im w) pi))
  #|def unwinding = (λ _v1 : complex, complex_div (complex_sub _v1 (clog (cexp _v1))) (complex_mul (Cx (real_mul (real_of_num 2) pi)) ii))
  #|
  #|thm csqrt = |- ∀ z : complex, csqrt z = COND (Im z = real_of_num 0) (COND (real_le (real_of_num 0) (Re z)) (complex (sqrt (Re z), real_of_num 0)) (complex (real_of_num 0, sqrt (real_neg (Re z))))) (complex (sqrt (real_div (real_add (complex_norm z) (Re z)) (real_of_num 2)), real_mul (real_div (Im z) (real_abs (Im z))) (sqrt (real_div (real_sub (complex_norm z) (Re z)) (real_of_num 2)))))
  #|thm COMPLEX_NORM_GE_RE_IM = |- ∀ z : complex, real_le (real_abs (Re z)) (complex_norm z) ∧ real_le (real_abs (Im z)) (complex_norm z)
  #|thm CSQRT = |- ∀ z : complex, complex_pow (csqrt z) 2 = z
  #|thm cexp = |- ∀ z : complex, cexp z = complex_mul (Cx (exp (Re z))) (complex (cos (Im z), sin (Im z)))
  #|thm CX_CEXP = |- ∀ x : real, Cx (exp x) = cexp (Cx x)
  #|thm CEXP_0 = |- cexp (Cx (real_of_num 0)) = Cx (real_of_num 1)
  #|thm CEXP_ADD = |- ∀ w z : complex, cexp (complex_add w z) = complex_mul (cexp w) (cexp z)
  #|thm CEXP_MUL = |- ∀ n : num, ∀ z : complex, cexp (complex_mul (Cx (real_of_num n)) z) = complex_pow (cexp z) n
  #|thm CEXP_NONZERO = |- ∀ z : complex, ¬(cexp z = Cx (real_of_num 0))
  #|thm CEXP_NEG_LMUL = |- ∀ z : complex, complex_mul (cexp (complex_neg z)) (cexp z) = Cx (real_of_num 1)
  #|thm CEXP_NEG_RMUL = |- ∀ z : complex, complex_mul (cexp z) (cexp (complex_neg z)) = Cx (real_of_num 1)
  #|thm CEXP_NEG = |- ∀ z : complex, cexp (complex_neg z) = complex_inv (cexp z)
  #|thm CEXP_SUB = |- ∀ w z : complex, cexp (complex_sub w z) = complex_div (cexp w) (cexp z)
  #|thm ccos = |- ∀ z : complex, ccos z = complex_div (complex_add (cexp (complex_mul ii z)) (cexp (complex_mul (complex_neg ii) z))) (Cx (real_of_num 2))
  #|thm csin = |- ∀ z : complex, csin z = complex_div (complex_sub (cexp (complex_mul ii z)) (cexp (complex_mul (complex_neg ii) z))) (complex_mul (Cx (real_of_num 2)) ii)
  #|thm CX_CSIN = |- ∀ x : real, Cx (sin x) = csin (Cx x)
  #|thm CX_CCOS = |- ∀ x : real, Cx (cos x) = ccos (Cx x)
  #|thm CSIN_0 = |- csin (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CCOS_0 = |- ccos (Cx (real_of_num 0)) = Cx (real_of_num 1)
  #|thm CSIN_CIRCLE = |- ∀ z : complex, complex_add (complex_pow (csin z) 2) (complex_pow (ccos z) 2) = Cx (real_of_num 1)
  #|thm CSIN_ADD = |- ∀ w z : complex, csin (complex_add w z) = complex_add (complex_mul (csin w) (ccos z)) (complex_mul (ccos w) (csin z))
  #|thm CCOS_ADD = |- ∀ w z : complex, ccos (complex_add w z) = complex_sub (complex_mul (ccos w) (ccos z)) (complex_mul (csin w) (csin z))
  #|thm CSIN_NEG = |- ∀ z : complex, csin (complex_neg z) = complex_neg (csin z)
  #|thm CCOS_NEG = |- ∀ z : complex, ccos (complex_neg z) = ccos z
  #|thm CSIN_DOUBLE = |- ∀ z : complex, csin (complex_mul (Cx (real_of_num 2)) z) = complex_mul (Cx (real_of_num 2)) (complex_mul (csin z) (ccos z))
  #|thm CCOS_DOUBLE = |- ∀ z : complex, ccos (complex_mul (Cx (real_of_num 2)) z) = complex_sub (complex_pow (ccos z) 2) (complex_pow (csin z) 2)
  #|thm CEXP_EULER = |- ∀ z : complex, cexp (complex_mul ii z) = complex_add (ccos z) (complex_mul ii (csin z))
  #|thm DEMOIVRE = |- ∀ z : complex, ∀ n : num, complex_pow (complex_add (ccos z) (complex_mul ii (csin z))) n = complex_add (ccos (complex_mul (Cx (real_of_num n)) z)) (complex_mul ii (csin (complex_mul (Cx (real_of_num n)) z)))
  #|thm EXISTS_COMPLEX = |- ∀ P : real -> real -> bool, (∃ z : complex, P (Re z) (Im z)) <=> (∃ x y : real, P x y)
  #|thm COMPLEX_UNIMODULAR_POLAR = |- ∀ z : complex, complex_norm z = real_of_num 1 ==> (∃ x : real, z = complex (cos x, sin x))
  #|thm SIN_INTEGER_2PI = |- ∀ n : real, integer n ==> sin (real_mul (real_mul (real_of_num 2) pi) n) = real_of_num 0
  #|thm COS_INTEGER_2PI = |- ∀ n : real, integer n ==> cos (real_mul (real_mul (real_of_num 2) pi) n) = real_of_num 1
  #|thm SINCOS_PRINCIPAL_VALUE = |- ∀ x : real, ∃ y : real, (real_lt (real_neg pi) y ∧ real_le y pi) ∧ sin y = sin x ∧ cos y = cos x
  #|thm clog = |- ∀ z : complex, clog z = `@` (λ w : complex, cexp w = z ∧ real_lt (real_neg pi) (Im w) ∧ real_le (Im w) pi)
  #|thm CLOG_WORKS = |- ∀ z : complex, ¬(z = Cx (real_of_num 0)) ==> cexp (clog z) = z ∧ real_lt (real_neg pi) (Im (clog z)) ∧ real_le (Im (clog z)) pi
  #|thm CEXP_CLOG = |- ∀ z : complex, ¬(z = Cx (real_of_num 0)) ==> cexp (clog z) = z
  #|thm unwinding = |- ∀ z : complex, unwinding z = complex_div (complex_sub z (clog (cexp z))) (complex_mul (Cx (real_mul (real_of_num 2) pi)) ii)
  #|thm COMPLEX_II_NZ = |- ¬(ii = Cx (real_of_num 0))
  #|thm UNWINDING_2PI = [z : complex] |- complex_mul (Cx (real_mul (real_of_num 2) pi)) (complex_mul ii (unwinding z)) = complex_sub z (clog (cexp z))
  #|thm CLOG_MUL = |- ∀ w z : complex, ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> clog (complex_mul w z) = complex_add (clog w) (complex_sub (clog z) (complex_mul (Cx (real_mul (real_of_num 2) pi)) (complex_mul ii (unwinding (complex_add (clog w) (clog z))))))
  #|
  #|state pair_def csqrt
  #|state pair_def cexp
  #|state pair_def ccos
  #|state pair_def csin
  #|state pair_def clog
  #|state pair_def unwinding

///|
fn init {
  @theory.register_interface("Complex/complex_transc", theory_interface)
}
