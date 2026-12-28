// Checked-in human-readable theory interface for Formal_ineqs/trig/sin_cos.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/sin_cos`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/sin_cos"
  #|
  #|thm cos_pi_2 = |- ∀ x : real, cos (real_add x (real_div pi (real_of_num 2))) = real_neg (sin x)
  #|thm cos_derivatives = |- ∀ x : real, ∀ n : num, has_real_derivative (λ x : real, cos (real_add x (real_mul (real_of_num n) (real_div pi (real_of_num 2))))) (cos (real_add x (real_mul (real_of_num (n + 1)) (real_div pi (real_of_num 2))))) (atreal x)
  #|thm taylor_cos_raw = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (cos x) (sum (`..` 0 n) (λ k : num, COND (EVEN k) (real_div (real_mul (real_pow (real_neg (real_of_num 1)) (DIV k 2)) (real_pow x k)) (real_of_num (FACT k))) (real_of_num 0))))) (real_div (real_pow (real_abs x) (n + 1)) (real_of_num (FACT (n + 1))))
  #|thm sum_pair_from_0 = |- ∀ f : num -> real, ∀ n : num, sum (`..` 0 (2 * n + 1)) f = sum (`..` 0 n) (λ i : num, real_add (f (2 * i)) (f (2 * i + 1)))
  #|thm taylor_cos = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (cos x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i)))) (real_pow x (2 * i)))))) (real_div (real_pow (real_abs x) (2 * n + 2)) (real_of_num (FACT (2 * n + 2))))
  #|thm cos_poly_upper_bound = |- ∀ x : real, ∀ n : num, EVEN n ==> real_le (cos x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i)))) (real_pow x (2 * i))))
  #|thm cos_poly_lower_bound = |- ∀ x : real, ∀ n : num, ODD n ==> real_le (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i)))) (real_pow x (2 * i)))) (cos x)
  #|thm sin_pi_2 = |- ∀ x : real, sin (real_add x (real_div pi (real_of_num 2))) = cos x
  #|thm sin_derivatives = |- ∀ x : real, ∀ n : num, has_real_derivative (λ x : real, sin (real_add x (real_mul (real_of_num n) (real_div pi (real_of_num 2))))) (sin (real_add x (real_mul (real_of_num (n + 1)) (real_div pi (real_of_num 2))))) (atreal x)
  #|thm taylor_sin_raw = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (sin x) (sum (`..` 0 n) (λ k : num, COND (ODD k) (real_div (real_mul (real_pow (real_neg (real_of_num 1)) (DIV k 2)) (real_pow x k)) (real_of_num (FACT k))) (real_of_num 0))))) (real_div (real_pow (real_abs x) (n + 1)) (real_of_num (FACT (n + 1))))
  #|thm taylor_sin = |- ∀ x : real, ∀ n : num, real_le (real_abs (real_sub (sin x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i + 1)))) (real_pow x (2 * i + 1)))))) (real_div (real_pow (real_abs x) (2 * n + 3)) (real_of_num (FACT (2 * n + 3))))
  #|thm sin_pos_poly_upper_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ EVEN n ==> real_le (sin x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i + 1)))) (real_pow x (2 * i + 1))))
  #|thm sin_pos_poly_lower_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ ODD n ==> real_le (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i + 1)))) (real_pow x (2 * i + 1)))) (sin x)
  #|thm sin_neg_poly_upper_bound = |- ∀ x : real, ∀ n : num, real_le x (real_of_num 0) ∧ ODD n ==> real_le (sin x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i + 1)))) (real_pow x (2 * i + 1))))
  #|thm sin_neg_poly_lower_bound = |- ∀ x : real, ∀ n : num, real_le x (real_of_num 0) ∧ EVEN n ==> real_le (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (FACT (2 * i + 1)))) (real_pow x (2 * i + 1)))) (sin x)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/sin_cos", theory_interface)
}
