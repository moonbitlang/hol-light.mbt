// Checked-in human-readable theory interface for 100/arithmetic_geometric_mean.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/arithmetic_geometric_mean`.

///|
pub let theory_interface : String =
  #|theory "100/arithmetic_geometric_mean"
  #|
  #|thm LEMMA_1 = |- ∀ x : real, ∀ n : num, real_add (real_sub (real_pow x (n + 1)) (real_mul (real_add (real_of_num n) (real_of_num 1)) x)) (real_of_num n) = real_mul (real_pow (real_sub x (real_of_num 1)) 2) (sum (`..` 1 n) (λ k : num, real_mul (real_of_num k) (real_pow x (n - k))))
  #|thm LEMMA_2 = |- ∀ n : num, ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (real_add (real_sub (real_pow x (n + 1)) (real_mul (real_add (real_of_num n) (real_of_num 1)) x)) (real_of_num n))
  #|thm LEMMA_3 = |- ∀ n : num, ∀ x : num -> real, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n + 1 ==> real_le (real_of_num 0) (x i)) ==> real_le (real_mul (x (n + 1)) (real_pow (real_div (sum (`..` 1 n) x) (real_of_num n)) n)) (real_pow (real_div (sum (`..` 1 (n + 1)) x) (real_add (real_of_num n) (real_of_num 1))) (n + 1))
  #|thm AGM = |- ∀ n : num, ∀ a : num -> real, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n ==> real_le (real_of_num 0) (a i)) ==> real_le (product (`..` 1 n) a) (real_pow (real_div (sum (`..` 1 n) a) (real_of_num n)) n)
  #|thm AGM_ROOT = |- ∀ n : num, ∀ a : num -> real, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n ==> real_le (real_of_num 0) (a i)) ==> real_le (root n (product (`..` 1 n) a)) (real_div (sum (`..` 1 n) a) (real_of_num n))

///|
fn init {
  @theory.register_interface("100/arithmetic_geometric_mean", theory_interface)
}
