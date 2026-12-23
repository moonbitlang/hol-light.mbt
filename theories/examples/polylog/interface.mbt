// Checked-in human-readable theory interface for Examples/polylog.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/polylog`.

///|
pub let theory_interface : String =
  #|theory "Examples/polylog"
  #|
  #|thm FACTOR_1X4_LEMMA = |- ∀ x : real, real_mul (real_add (real_mul x x) (real_add (real_mul x (sqrt (real_of_num 2))) (real_of_num 1))) (real_add (real_sub (real_mul x x) (real_mul x (sqrt (real_of_num 2)))) (real_of_num 1)) = real_add (real_of_num 1) (real_pow x 4)
  #|thm MAGIC_DERIVATIVE = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> diffl (λ x : real, real_add (ln (real_pow (real_sub x (real_of_num 1)) 2)) (real_add (ln (real_pow (real_add x (real_of_num 1)) 2)) (real_add (ln (real_div (real_add (real_pow x 2) (real_add (real_mul x (sqrt (real_of_num 2))) (real_of_num 1))) (real_add (real_sub (real_pow x 2) (real_mul x (sqrt (real_of_num 2)))) (real_of_num 1)))) (real_add (real_mul (real_of_num 2) (atn (real_add (real_mul x (sqrt (real_of_num 2))) (real_of_num 1)))) (real_add (real_mul (real_of_num 2) (atn (real_sub (real_mul x (sqrt (real_of_num 2))) (real_of_num 1)))) (real_sub (real_mul (real_of_num 2) (atn (real_pow x 2))) (ln (real_add (real_pow x 4) (real_of_num 1))))))))) (real_div (real_sub (real_sub (real_sub (real_mul (real_of_num 4) (sqrt (real_of_num 2))) (real_mul (real_of_num 8) (real_pow x 3))) (real_mul (real_of_num 4) (real_mul (sqrt (real_of_num 2)) (real_pow x 4)))) (real_mul (real_of_num 8) (real_pow x 5))) (real_sub (real_of_num 1) (real_pow x 8))) x
  #|thm POLYLOG_CONVERGES = |- ∀ a b : num, ∀ x : real, ¬(a = 0) ∧ ¬(b = 0) ∧ real_lt (real_abs x) (real_of_num 1) ==> summable (λ n : num, real_div (real_pow x (a * n + b)) (real_of_num (a * n + b)))
  #|thm POLYLOG_DERIVATIVE = |- ∀ a b : num, ∀ x : real, ¬(a = 0) ∧ ¬(b = 0) ∧ real_lt (real_abs x) (real_of_num 1) ==> diffl (λ x : real, suminf (λ n : num, real_div (real_pow x (a * n + b)) (real_of_num (a * n + b)))) (real_div (real_pow x (b - 1)) (real_sub (real_of_num 1) (real_pow x a))) x
  #|thm POLYLOG_THM = |- sums (λ n : num, real_mul (real_inv (real_pow (real_of_num 16) n)) (real_sub (real_sub (real_sub (real_div (real_of_num 4) (real_of_num (8 * n + 1))) (real_div (real_of_num 2) (real_of_num (8 * n + 4)))) (real_div (real_of_num 1) (real_of_num (8 * n + 5)))) (real_div (real_of_num 1) (real_of_num (8 * n + 6))))) pi

///|
fn init {
  @theory.register_interface("Examples/polylog", theory_interface)
}
