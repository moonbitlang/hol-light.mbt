// Checked-in human-readable theory interface for Complex/fundamental.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/fundamental`.

///|
pub let theory_interface : String =
  #|theory "Complex/fundamental"
  #|
  #|const constant : ('?1 -> '?2) -> bool
  #|
  #|def constant['?1, '?2] = (λ _v1 : '?1 -> '?2, ∀ w z : '?1, _v1 w = _v1 z)
  #|
  #|thm SQRT_SOS_LT_1 = |- ∀ x y : real, real_lt (sqrt (real_add (real_pow x 2) (real_pow y 2))) (real_of_num 1) <=> real_lt (real_add (real_pow x 2) (real_pow y 2)) (real_of_num 1)
  #|thm SQRT_SOS_EQ_1 = |- ∀ x y : real, sqrt (real_add (real_pow x 2) (real_pow y 2)) = real_of_num 1 <=> real_add (real_pow x 2) (real_pow y 2) = real_of_num 1
  #|thm UNIMODULAR_REDUCE_NORM = |- ∀ z : complex, complex_norm z = real_of_num 1 ==> real_lt (complex_norm (complex_add z (Cx (real_of_num 1)))) (real_of_num 1) ∨ real_lt (complex_norm (complex_sub z (Cx (real_of_num 1)))) (real_of_num 1) ∨ real_lt (complex_norm (complex_add z ii)) (real_of_num 1) ∨ real_lt (complex_norm (complex_sub z ii)) (real_of_num 1)
  #|thm REDUCE_POLY_SIMPLE = |- ∀ b : complex, ∀ n : num, ¬(b = Cx (real_of_num 0)) ∧ ¬(n = 0) ==> (∃ z : complex, real_lt (complex_norm (complex_add (Cx (real_of_num 1)) (complex_mul b (complex_pow z n)))) (real_of_num 1))
  #|thm POLY_CMUL_MAP = |- ∀ p : list(complex), ∀ c x : complex, poly (MAP (complex_mul c) p) x = complex_mul c (poly p x)
  #|thm POLY_0 = |- ∀ p : list(complex), ∀ x : complex, ALL (λ b : complex, b = Cx (real_of_num 0)) p ==> poly p x = Cx (real_of_num 0)
  #|thm POLY_BOUND_EXISTS = |- ∀ p : list(complex), ∀ r : real, ∃ m : real, real_lt (real_of_num 0) m ∧ (∀ z : complex, real_le (complex_norm z) r ==> real_le (complex_norm (poly p z)) m)
  #|thm POLY_OFFSET_LEMMA = |- ∀ a : complex, ∀ p : list(complex), ∃ b : complex, ∃ q : list(complex), LENGTH q = LENGTH p ∧ (∀ x : complex, poly (CONS b q) x = complex_mul (complex_add a x) (poly p x))
  #|thm POLY_OFFSET = |- ∀ a : complex, ∀ p : list(complex), ∃ q : list(complex), LENGTH q = LENGTH p ∧ (∀ x : complex, poly q x = poly p (complex_add a x))
  #|thm METRIC_BOUND_LEMMA = |- ∀ x y : complex, real_le (complex_norm (complex_sub x y)) (real_add (real_abs (real_sub (Re x) (Re y))) (real_abs (real_sub (Im x) (Im y))))
  #|thm BOLZANO_WEIERSTRASS_COMPLEX_DISC = |- ∀ s : num -> complex, ∀ r : real, (∀ n : num, real_le (complex_norm (s n)) r) ==> (∃ f : num -> num, ∃ z : complex, subseq f ∧ (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, n >= N ==> real_lt (complex_norm (complex_sub (s (f n)) z)) e)))
  #|thm POLY_CONT = |- ∀ p : list(complex), ∀ z : complex, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ w : complex, real_lt (real_of_num 0) (complex_norm (complex_sub w z)) ∧ real_lt (complex_norm (complex_sub w z)) d ==> real_lt (complex_norm (complex_sub (poly p w) (poly p z))) e))
  #|thm POLY_MINIMUM_MODULUS_DISC = |- ∀ p : list(complex), ∀ r : real, ∃ z : complex, ∀ w : complex, real_le (complex_norm w) r ==> real_le (complex_norm (poly p z)) (complex_norm (poly p w))
  #|thm POLY_INFINITY = |- ∀ p : list(complex), ∀ a : complex, EX (λ b : complex, ¬(b = Cx (real_of_num 0))) p ==> (∀ d : real, ∃ r : real, ∀ z : complex, real_le r (complex_norm z) ==> real_le d (complex_norm (poly (CONS a p) z)))
  #|thm POLY_MINIMUM_MODULUS = |- ∀ p : list(complex), ∃ z : complex, ∀ w : complex, real_le (complex_norm (poly p z)) (complex_norm (poly p w))
  #|thm constant = |- ∀ f : '?1 -> '?2, constant f <=> (∀ w z : '?1, f w = f z)
  #|thm NONCONSTANT_LENGTH = |- ∀ p : list(complex), ¬constant (poly p) ==> 2 <= LENGTH p
  #|thm POLY_DECOMPOSE_LEMMA = |- ∀ p : list(complex), ¬(∀ z : complex, ¬(z = Cx (real_of_num 0)) ==> poly p z = Cx (real_of_num 0)) ==> (∃ k : num, ∃ a : complex, ∃ q : list(complex), ¬(a = Cx (real_of_num 0)) ∧ SUC (LENGTH q + k) = LENGTH p ∧ (∀ z : complex, poly p z = complex_mul (complex_pow z k) (poly (CONS a q) z)))
  #|thm POLY_DECOMPOSE = |- ∀ p : list(complex), ¬constant (poly p) ==> (∃ k : num, ∃ a : complex, ∃ q : list(complex), ¬(a = Cx (real_of_num 0)) ∧ ¬(k = 0) ∧ LENGTH q + (k + 1) = LENGTH p ∧ (∀ z : complex, poly p z = complex_add (poly p (Cx (real_of_num 0))) (complex_mul (complex_pow z k) (poly (CONS a q) z))))
  #|thm POLY_REPLICATE_APPEND = |- ∀ n : num, ∀ p : list(complex), ∀ x : complex, poly (APPEND (REPLICATE n (Cx (real_of_num 0))) p) x = complex_mul (complex_pow x n) (poly p x)
  #|thm FUNDAMENTAL_THEOREM_OF_ALGEBRA = |- ∀ p : list(complex), ¬constant (poly p) ==> (∃ z : complex, poly p z = Cx (real_of_num 0))
  #|thm FUNDAMENTAL_THEOREM_OF_ALGEBRA_ALT = |- ∀ p : list(complex), ¬(∃ a : complex, ∃ l : list(complex), ¬(a = Cx (real_of_num 0)) ∧ ALL (λ b : complex, b = Cx (real_of_num 0)) l ∧ p = CONS a l) ==> (∃ z : complex, poly p z = Cx (real_of_num 0))
  #|
  #|state pair_def constant

///|
fn init {
  @theory.register_interface("Complex/fundamental", theory_interface)
}
