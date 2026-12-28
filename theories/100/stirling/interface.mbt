// Checked-in human-readable theory interface for 100/stirling.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/stirling`.

///|
pub let theory_interface : String =
  #|theory "100/stirling"
  #|
  #|const stirling : num -> real
  #|
  #|def stirling = (λ _v1 : num, real_sub (ln (real_of_num (FACT _v1))) (real_sub (real_mul (real_add (real_of_num _v1) (real_div (real_of_num 1) (real_of_num 2))) (ln (real_of_num _v1))) (real_of_num _v1)))
  #|
  #|thm ODDEVEN_INDUCT = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ n : num, P n ==> P (n + 2)) ==> (∀ n : num, P n)
  #|thm LN_LIM_BOUND = |- ∀ n : num, ¬(n = 0) ==> real_le (real_abs (real_sub (real_mul (real_of_num n) (ln (real_add (real_of_num 1) (real_div (real_of_num 1) (real_of_num n))))) (real_of_num 1))) (real_div (real_of_num 1) (real_mul (real_of_num 2) (real_of_num n)))
  #|thm LN_LIM_LEMMA = |- tends_num_real (λ n : num, real_mul (real_of_num n) (ln (real_add (real_of_num 1) (real_div (real_of_num 1) (real_of_num n))))) (real_of_num 1)
  #|thm POSITIVE_DIFF_LEMMA = |- ∀ f f' : real -> real, (∀ x : real, real_lt (real_of_num 0) x ==> diffl f (f' x) x ∧ real_lt (f' x) (real_of_num 0)) ∧ tends_num_real (λ n : num, f (real_of_num n)) (real_of_num 0) ==> (∀ n : num, ¬(n = 0) ==> real_lt (real_of_num 0) (f (real_of_num n)))
  #|thm stirling = |- ∀ n : num, stirling n = real_sub (ln (real_of_num (FACT n))) (real_sub (real_mul (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))) (ln (real_of_num n))) (real_of_num n))
  #|thm STIRLING_DIFF = |- ∀ n : num, ¬(n = 0) ==> real_sub (stirling n) (stirling (n + 1)) = real_sub (real_mul (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))) (ln (real_div (real_add (real_of_num n) (real_of_num 1)) (real_of_num n)))) (real_of_num 1)
  #|thm STIRLING_DELTA_DERIV = |- ∀ x : real, real_lt (real_of_num 0) x ==> diffl (λ x : real, real_sub (ln (real_div (real_add x (real_of_num 1)) x)) (real_div (real_of_num 1) (real_add x (real_div (real_of_num 1) (real_of_num 2))))) (real_div (real_neg (real_of_num 1)) (real_mul x (real_mul (real_add x (real_of_num 1)) (real_pow (real_add (real_mul (real_of_num 2) x) (real_of_num 1)) 2)))) x
  #|thm STIRLING_DELTA_LIMIT = |- tends_num_real (λ n : num, real_sub (ln (real_div (real_add (real_of_num n) (real_of_num 1)) (real_of_num n))) (real_div (real_of_num 1) (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))))) (real_of_num 0)
  #|thm STIRLING_DECREASES = |- ∀ n : num, ¬(n = 0) ==> real_lt (stirling (n + 1)) (stirling n)
  #|thm OTHER_DERIV_LEMMA = |- ∀ x : real, real_lt (real_of_num 0) x ==> diffl (λ x : real, real_div (real_of_num 1) (real_mul (real_of_num 12) (real_mul x (real_mul (real_add x (real_of_num 1)) (real_add x (real_div (real_of_num 1) (real_of_num 2))))))) (real_div (real_neg (real_add (real_mul (real_of_num 3) (real_pow x 2)) (real_add (real_mul (real_of_num 3) x) (real_div (real_of_num 1) (real_of_num 2))))) (real_mul (real_of_num 12) (real_pow (real_mul x (real_mul (real_add x (real_of_num 1)) (real_add x (real_div (real_of_num 1) (real_of_num 2))))) 2))) x
  #|thm STIRLING_INCREASES = |- ∀ n : num, ¬(n = 0) ==> real_gt (real_sub (stirling (n + 1)) (real_div (real_of_num 1) (real_mul (real_of_num 12) (real_of_num (n + 1))))) (real_sub (stirling n) (real_div (real_of_num 1) (real_mul (real_of_num 12) (real_of_num n))))
  #|thm STIRLING_UPPERBOUND = |- ∀ n : num, real_le (stirling (SUC n)) (real_of_num 1)
  #|thm STIRLING_LOWERBOUND = |- ∀ n : num, real_le (real_neg (real_of_num 1)) (stirling (SUC n))
  #|thm STIRLING_MONO = |- ∀ m n : num, ¬(m = 0) ∧ m <= n ==> real_le (stirling n) (stirling m)
  #|thm STIRLING_CONVERGES = |- ∃ c : real, tends_num_real stirling c
  #|thm PI2_LT = |- real_lt (real_of_num 0) (real_div pi (real_of_num 2))
  #|thm PI2_LE = |- real_le (real_of_num 0) (real_div pi (real_of_num 2))
  #|thm PI2_NZ = |- ¬(real_div pi (real_of_num 2) = real_of_num 0)
  #|thm WALLIS_PARTS = |- ∀ n : num, real_mul (real_add (real_of_num n) (real_of_num 2)) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 2))) = real_mul (real_add (real_of_num n) (real_of_num 1)) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n))
  #|thm WALLIS_PARTS' = |- ∀ n : num, integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 2)) = real_mul (real_div (real_add (real_of_num n) (real_of_num 1)) (real_add (real_of_num n) (real_of_num 2))) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n))
  #|thm WALLIS_0 = |- integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) 0) = real_div pi (real_of_num 2)
  #|thm WALLIS_1 = |- integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) 1) = real_of_num 1
  #|thm WALLIS_EVEN = |- ∀ n : num, integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n)) = real_mul (real_div (real_of_num (FACT (2 * n))) (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 2)) (real_div pi (real_of_num 2))
  #|thm WALLIS_ODD = |- ∀ n : num, integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n + 1)) = real_div (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 2) (real_of_num (FACT (2 * n + 1)))
  #|thm WALLIS_QUOTIENT = |- ∀ n : num, real_div (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n))) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n + 1))) = real_mul (real_div (real_mul (real_of_num (FACT (2 * n))) (real_of_num (FACT (2 * n + 1)))) (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 4)) (real_div pi (real_of_num 2))
  #|thm WALLIS_QUOTIENT' = |- ∀ n : num, real_mul (real_div (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n))) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (2 * n + 1)))) (real_div (real_of_num 2) pi) = real_div (real_mul (real_of_num (FACT (2 * n))) (real_of_num (FACT (2 * n + 1)))) (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 4)
  #|thm WALLIS_MONO = |- ∀ m n : num, m <= n ==> real_le (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n)) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) m))
  #|thm WALLIS_LT = |- ∀ n : num, real_lt (real_of_num 0) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n))
  #|thm WALLIS_NZ = |- ∀ n : num, ¬(integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n) = real_of_num 0)
  #|thm WALLIS_BOUNDS = |- ∀ n : num, real_le (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 1))) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n)) ∧ real_le (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n)) (real_mul (real_div (real_add (real_of_num n) (real_of_num 2)) (real_add (real_of_num n) (real_of_num 1))) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 1))))
  #|thm WALLIS_RATIO_BOUNDS = |- ∀ n : num, real_le (real_of_num 1) (real_div (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n)) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 1)))) ∧ real_le (real_div (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) n)) (integral (real_of_num 0, real_div pi (real_of_num 2)) (λ x : real, real_pow (sin x) (n + 1)))) (real_div (real_add (real_of_num n) (real_of_num 2)) (real_add (real_of_num n) (real_of_num 1)))
  #|thm WALLIS = |- tends_num_real (λ n : num, real_div (real_pow (real_mul (real_pow (real_of_num 2) n) (real_of_num (FACT n))) 4) (real_mul (real_of_num (FACT (2 * n))) (real_of_num (FACT (2 * n + 1))))) (real_div pi (real_of_num 2))
  #|thm LN_WALLIS = |- tends_num_real (λ n : num, real_add (real_mul (real_of_num 4) (real_mul (real_of_num n) (ln (real_of_num 2)))) (real_sub (real_mul (real_of_num 4) (ln (real_of_num (FACT n)))) (real_add (ln (real_of_num (FACT (2 * n)))) (ln (real_of_num (FACT (2 * n + 1))))))) (ln (real_div pi (real_of_num 2)))
  #|thm STIRLING = |- tends_num_real (λ n : num, real_sub (ln (real_of_num (FACT n))) (real_add (real_sub (real_mul (real_add (real_of_num n) (real_div (real_of_num 1) (real_of_num 2))) (ln (real_of_num n))) (real_of_num n)) (real_div (ln (real_mul (real_of_num 2) pi)) (real_of_num 2)))) (real_of_num 0)
  #|
  #|state pair_def stirling

///|
fn init {
  @theory.register_interface("100/stirling", theory_interface)
}
