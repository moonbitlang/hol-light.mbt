// Checked-in human-readable theory interface for Formal_ineqs/trig/matan.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/matan`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/matan"
  #|
  #|const matan : real -> real
  #|const dmatan : real -> real
  #|const ddmatan : real -> real
  #|
  #|def matan = (λ _v1 : real, COND (_v1 = real_of_num 0) (real_of_num 1) (COND (real_gt _v1 (real_of_num 0)) (real_div (atn (sqrt _v1)) (sqrt _v1)) (real_div (log (real_div (real_add (real_of_num 1) (sqrt (real_neg _v1))) (real_sub (real_of_num 1) (sqrt (real_neg _v1))))) (real_mul (real_of_num 2) (sqrt (real_neg _v1))))))
  #|def dmatan = real_derivative matan
  #|def ddmatan = real_derivative (real_derivative matan)
  #|
  #|thm matan = |- ∀ x : real, matan x = COND (x = real_of_num 0) (real_of_num 1) (COND (real_gt x (real_of_num 0)) (real_div (atn (sqrt x)) (sqrt x)) (real_div (log (real_div (real_add (real_of_num 1) (sqrt (real_neg x))) (real_sub (real_of_num 1) (sqrt (real_neg x))))) (real_mul (real_of_num 2) (sqrt (real_neg x)))))
  #|thm dmatan = |- dmatan = real_derivative matan
  #|thm ddmatan = |- ddmatan = real_derivative (real_derivative matan)
  #|thm log_matan_series = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ∧ ¬(x = real_of_num 0) ==> real_sums (λ k : num, real_div (real_pow x (2 * k)) (real_of_num (2 * k + 1))) (real_div (log (real_div (real_add (real_of_num 1) x) (real_sub (real_of_num 1) x))) (real_mul (real_of_num 2) x)) UNIV[num]
  #|thm matan_power_series = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_sums (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (2 * k + 1))) (real_pow x k)) (matan x) UNIV[num]
  #|thm matan_abs1_bound = |- ∀ m : num, ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_le (real_abs (real_sub (matan x) (sum (`..` 0 m) (λ k : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) k) (real_of_num (2 * k + 1))) (real_pow x k))))) (real_div (real_pow (real_abs x) (SUC m)) (real_mul (real_of_num (2 * m + 3)) (real_sub (real_of_num 1) (real_abs x))))
  #|thm matan_has_derivative_gt0 = |- ∀ x : real, real_lt (real_of_num 0) x ==> has_real_derivative matan (real_sub (real_inv (real_mul (real_of_num 2) (real_mul x (real_add x (real_of_num 1))))) (real_div (atn (sqrt x)) (real_mul (real_of_num 2) (real_mul x (sqrt x))))) (atreal x)
  #|thm matan_real_derivative_gt0 = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_derivative matan x = real_sub (real_inv (real_mul (real_of_num 2) (real_mul x (real_add x (real_of_num 1))))) (real_div (atn (sqrt x)) (real_mul (real_of_num 2) (real_mul x (sqrt x))))
  #|thm matan_real_derivative_abs1 = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_differentiable matan (atreal x) ∧ real_sums (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) (SUC i)) (real_div (real_of_num (SUC i)) (real_of_num (2 * i + 3)))) (real_pow x i)) (real_derivative matan x) (from 0)
  #|thm matan_real_derivative_abs1_bound = |- ∀ x : real, ∀ m : num, real_lt (real_abs x) (real_of_num 1) ==> real_le (real_abs (real_sub (real_derivative matan x) (sum (`..` 0 m) (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) (SUC i)) (real_div (real_of_num (SUC i)) (real_of_num (2 * i + 3)))) (real_pow x i))))) (real_div (real_pow (real_abs x) (SUC m)) (real_mul (real_of_num 2) (real_sub (real_of_num 1) (real_abs x))))
  #|thm matan_has_derivative2_gt0 = |- ∀ x : real, real_lt (real_of_num 0) x ==> has_real_derivative (λ x : real, real_sub (real_inv (real_mul (real_of_num 2) (real_mul x (real_add x (real_of_num 1))))) (real_div (atn (sqrt x)) (real_mul (real_of_num 2) (real_mul x (sqrt x))))) (real_sub (real_sub (real_mul (real_div (real_of_num 3) (real_of_num 4)) (real_div (atn (sqrt x)) (real_mul (real_pow x 2) (sqrt x)))) (real_mul (real_div (real_of_num 3) (real_of_num 4)) (real_inv (real_mul (real_pow x 2) (real_add x (real_of_num 1)))))) (real_mul (real_div (real_of_num 1) (real_of_num 2)) (real_inv (real_mul x (real_pow (real_add x (real_of_num 1)) 2))))) (atreal x)
  #|thm matan_second_derivative_gt0 = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_derivative (real_derivative matan) x = real_sub (real_sub (real_mul (real_div (real_of_num 3) (real_of_num 4)) (real_div (atn (sqrt x)) (real_mul (real_pow x 2) (sqrt x)))) (real_mul (real_div (real_of_num 3) (real_of_num 4)) (real_inv (real_mul (real_pow x 2) (real_add x (real_of_num 1)))))) (real_mul (real_div (real_of_num 1) (real_of_num 2)) (real_inv (real_mul x (real_pow (real_add x (real_of_num 1)) 2))))
  #|thm matan_second_derivative_abs1 = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_differentiable (real_derivative matan) (atreal x) ∧ real_sums (λ i : num, real_mul (real_mul (real_pow (real_neg (real_of_num 1)) (i + 2)) (real_div (real_of_num ((i + 1) * (i + 2))) (real_of_num (2 * i + 5)))) (real_pow x i)) (real_derivative (real_derivative matan) x) (from 0)
  #|thm matan_second_derivative_abs1_alt = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_derivative (real_derivative matan) x = real_add (real_div (real_sub (real_of_num 1) x) (real_mul (real_of_num 4) (real_pow (real_add (real_of_num 1) x) 2))) (real_mul (real_div (real_of_num 3) (real_of_num 4)) (real_infsum UNIV[num] (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 5))) (real_pow x i)))) ∧ real_summable UNIV[num] (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 5))) (real_pow x i))
  #|thm matan_d2_bound_ge1_high = |- ∀ x : real, real_le (real_of_num 1) x ==> real_le (real_derivative (real_derivative matan) x) (DECIMAL 65 100)
  #|thm matan_d2_bound_ge1_low = |- ∀ x : real, real_le (real_of_num 1) x ==> real_le (real_neg (DECIMAL 65 100)) (real_derivative (real_derivative matan) x)
  #|thm matan_d2_bound_01 = |- ∀ x : real, real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1) ==> real_le (real_abs (real_derivative (real_derivative matan) x)) (DECIMAL 65 100)
  #|thm matan_d2_bound_neg_low = |- ∀ x : real, real_lt (real_neg (real_of_num 1)) x ∧ real_lt x (real_of_num 0) ==> real_le (real_of_num 0) (real_derivative (real_derivative matan) x)
  #|thm matan_d2_bound_neg_high = |- ∀ x : real, real_le (real_neg (DECIMAL 2 10)) x ∧ real_lt x (real_of_num 0) ==> real_le (real_derivative (real_derivative matan) x) (DECIMAL 65 100)
  #|thm matan_d2_bound = |- ∀ x : real, real_le (real_neg (DECIMAL 2 10)) x ==> real_le (real_abs (real_derivative (real_derivative matan) x)) (DECIMAL 65 100)
  #|
  #|state pair_def matan
  #|state pair_def dmatan
  #|state pair_def ddmatan

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/matan", theory_interface)
}
