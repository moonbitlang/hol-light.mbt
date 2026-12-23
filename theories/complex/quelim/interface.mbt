// Checked-in human-readable theory interface for Complex/quelim.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/quelim`.

///|
pub let theory_interface : String =
  #|theory "Complex/quelim"
  #|
  #|thm NULLSTELLENSATZ_LEMMA = |- ∀ n : num, ∀ p q : list(complex), (∀ x : complex, poly p x = Cx (real_of_num 0) ==> poly q x = Cx (real_of_num 0)) ∧ degree p = n ∧ ¬(n = 0) ==> poly_divides p (poly_exp q n)
  #|thm NULLSTELLENSATZ_UNIVARIATE = |- ∀ p q : list(complex), (∀ x : complex, poly p x = Cx (real_of_num 0) ==> poly q x = Cx (real_of_num 0)) <=> poly_divides p (poly_exp q (degree p)) ∨ poly p = poly NIL[complex] ∧ poly q = poly NIL[complex]
  #|thm CONSTANT_DEGREE = |- ∀ p : list(complex), constant (poly p) <=> degree p = 0
  #|thm DIVIDES_DEGREE_LEMMA = |- ∀ n : num, ∀ p q : list(complex), degree p = n ==> n <= degree (poly_mul p q) ∨ poly (poly_mul p q) = poly NIL[complex]
  #|thm DIVIDES_DEGREE = |- ∀ p q : list(complex), poly_divides p q ==> degree p <= degree q ∨ poly q = poly NIL[complex]

///|
fn init {
  @theory.register_interface("Complex/quelim", theory_interface)
}
