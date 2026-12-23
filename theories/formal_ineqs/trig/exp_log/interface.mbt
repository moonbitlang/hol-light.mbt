// Checked-in human-readable theory interface for Formal_ineqs/trig/exp_log.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/exp_log`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/exp_log"
  #|
  #|thm exp_pos_poly_lower_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ==> real_le (sum (`..` 0 n) (λ k : num, real_mul (real_inv (real_of_num (FACT k))) (real_pow x k))) (exp x)
  #|thm exp_ge1 = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 1) (exp x)
  #|thm neg_exp_le1 = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (exp (real_neg x)) (real_of_num 1)
  #|thm neg_exp_series = |- ∀ x : real, real_sums (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k)) (exp (real_neg x)) (from 0)
  #|thm neg_exp_infsum = |- ∀ x : real, real_infsum (from 0) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k)) = exp (real_neg x)
  #|thm n_le_fact = |- ∀ n : num, n <= FACT n
  #|thm exp_alt_sign_lemma = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ==> (∀ k : num, real_le (real_abs (real_mul (real_div (real_pow (real_neg (real_of_num 1)) (k + 1)) (real_of_num (FACT (k + 1)))) (real_pow x (k + 1)))) (real_abs (real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k))) ∧ real_le (real_mul (real_mul (real_div (real_pow (real_neg (real_of_num 1)) (k + 1)) (real_of_num (FACT (k + 1)))) (real_pow x (k + 1))) (real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k))) (real_of_num 0)) ∧ `--->` (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k)) (real_of_num 0) sequentially
  #|thm exp_neg_poly_upper_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ∧ EVEN n ==> real_le (exp (real_neg x)) (sum (`..` 0 n) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k)))
  #|thm exp_neg_poly_lower_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ∧ ODD n ==> real_le (sum (`..` 0 n) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (FACT k))) (real_pow x k))) (exp (real_neg x))
  #|thm exp_reduce = |- ∀ x : real, ∀ k : num, 0 < k ==> real_pow (exp (real_div x (real_of_num k))) k = exp x
  #|thm exp_full_reduce = |- ∀ x : real, ∀ k : num, 0 < k ==> real_inv (real_pow (exp (real_div (real_neg x) (real_of_num k))) k) = exp x
  #|thm log_alt_sign_lemma = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_le x (real_of_num 1) ==> LET (λ f : num -> real, LET_END ((∀ k : num, real_le (real_abs (f (k + 1))) (real_abs (f k)) ∧ real_le (real_mul (f (k + 1)) (f k)) (real_of_num 0)) ∧ `--->` f (real_of_num 0) sequentially)) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (k + 1))) (real_pow x (k + 1)))
  #|thm log_poly_upper_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1) ∧ EVEN n ∧ 0 < n ==> real_le (log (real_add (real_of_num 1) x)) (real_mul x (sum (`..` 0 n) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (k + 1))) (real_pow x k))))
  #|thm log_poly_lower_bound = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1) ∧ ODD n ==> real_le (real_mul x (sum (`..` 0 n) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (k + 1))) (real_pow x k)))) (log (real_add (real_of_num 1) x))
  #|thm log_reduce_pos_pow = |- ∀ k : num, ∀ y : real, real_lt (real_of_num 0) y ==> log (real_mul (real_pow (real_of_num 2) k) y) = real_add (real_mul (real_of_num k) (log (real_of_num 2))) (log y)
  #|thm log_reduce_neg_pow = |- ∀ k : num, ∀ y : real, real_lt (real_of_num 0) y ==> log (real_div y (real_pow (real_of_num 2) k)) = real_sub (log y) (real_mul (real_of_num k) (log (real_of_num 2)))

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/exp_log", theory_interface)
}
