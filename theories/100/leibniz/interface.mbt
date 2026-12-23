// Checked-in human-readable theory interface for 100/leibniz.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/leibniz`.

///|
pub let theory_interface : String =
  #|theory "100/leibniz"
  #|
  #|thm ALTERNATING_SUM_BOUNDS = |- ∀ a : num -> real, (∀ n : num, real_le (a (2 * n + 1)) (real_of_num 0) ∧ real_le (real_of_num 0) (a (2 * n))) ∧ (∀ n : num, real_le (real_abs (a (n + 1))) (real_abs (a n))) ==> (∀ m n : num, (EVEN m ==> real_le (real_of_num 0) (psum (m, n) a) ∧ real_le (psum (m, n) a) (a m)) ∧ (ODD m ==> real_le (a m) (psum (m, n) a) ∧ real_le (psum (m, n) a) (real_of_num 0)))
  #|thm ALTERNATING_SUM_BOUND = |- ∀ a : num -> real, (∀ n : num, real_le (a (2 * n + 1)) (real_of_num 0) ∧ real_le (real_of_num 0) (a (2 * n))) ∧ (∀ n : num, real_le (real_abs (a (n + 1))) (real_abs (a n))) ==> (∀ m n : num, real_le (real_abs (psum (m, n) a)) (real_abs (a m)))
  #|thm SUMMABLE_ALTERNATING = [a : num -> real] |- ∀ v : '?1, (∀ n : num, real_le (a (2 * n + 1)) (real_of_num 0) ∧ real_le (real_of_num 0) (a (2 * n))) ∧ (∀ n : num, real_le (real_abs (a (n + 1))) (real_abs (a n))) ∧ tends_num_real a (real_of_num 0) ==> summable a
  #|thm REAL_ATN_POWSER_ALT = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> sums (λ n : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (2 * n + 1))) (real_pow x (2 * n + 1))) (atn x)
  #|thm SUMMABLE_LEIBNIZ = |- summable (λ n : num, real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (2 * n + 1)))
  #|thm SUM_DIFFERENCES = |- ∀ a : num -> real, ∀ m n : num, m <= n + 1 ==> sum (`..` m n) (λ i : num, real_sub (a i) (a (i + 1))) = real_sub (a m) (a (n + 1))
  #|thm SUM_REARRANGE_LEMMA = |- ∀ a v : num -> real, ∀ m n : num, m <= n + 1 ==> sum (`..` m (n + 1)) (λ i : num, real_mul (a i) (v i)) = real_add (sum (`..` m n) (λ k : num, real_mul (sum (`..` m k) a) (real_sub (v k) (v (k + 1))))) (real_mul (sum (`..` m (n + 1)) a) (v (n + 1)))
  #|thm SUM_BOUNDS_LEMMA = |- ∀ a v : num -> real, ∀ l u : real, ∀ m n : num, m <= n ∧ (∀ i : num, m <= i ∧ i <= n ==> real_le (real_of_num 0) (v i) ∧ real_le (v (i + 1)) (v i)) ∧ (∀ k : num, m <= k ∧ k <= n ==> real_le l (sum (`..` m k) a) ∧ real_le (sum (`..` m k) a) u) ==> real_le (real_mul l (v m)) (sum (`..` m n) (λ i : num, real_mul (a i) (v i))) ∧ real_le (sum (`..` m n) (λ i : num, real_mul (a i) (v i))) (real_mul u (v m))
  #|thm SUM_BOUND_LEMMA = |- ∀ a v : num -> real, ∀ b : real, ∀ m n : num, m <= n ∧ (∀ i : num, m <= i ∧ i <= n ==> real_le (real_of_num 0) (v i) ∧ real_le (v (i + 1)) (v i)) ∧ (∀ k : num, m <= k ∧ k <= n ==> real_le (real_abs (sum (`..` m k) a)) b) ==> real_le (real_abs (sum (`..` m n) (λ i : num, real_mul (a i) (v i)))) (real_mul b (real_abs (v m)))
  #|thm LEIBNIZ_PI = |- sums (λ n : num, real_div (real_pow (real_neg (real_of_num 1)) n) (real_of_num (2 * n + 1))) (real_div pi (real_of_num 4))

///|
fn init {
  @theory.register_interface("100/leibniz", theory_interface)
}
