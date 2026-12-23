// Checked-in human-readable theory interface for 100/bernoulli.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/bernoulli`.

///|
pub let theory_interface : String =
  #|theory "100/bernoulli"
  #|
  #|const bernoulli : num -> real
  #|const bernpoly : num -> real -> real
  #|
  #|def bernoulli = `@` (λ bernoulli : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), bernoulli _v1 0 = real_of_num 1 ∧ (∀ n : num, bernoulli _v1 (SUC n) = real_div (real_neg (sum (`..` 0 n) (λ j : num, real_mul (real_of_num (binom (n + 2, j))) (bernoulli _v1 j)))) (real_add (real_of_num n) (real_of_num 2)))) (98, 101, 114, 110, 111, 117, 108, 108, 105)
  #|def bernpoly = (λ _v1 : num, λ _v2 : real, sum (`..` 0 _v1) (λ k : num, real_mul (real_of_num (binom (_v1, k))) (real_mul (bernoulli k) (real_pow _v2 (_v1 - k)))))
  #|
  #|thm SUM_DIFFS = |- ∀ a : num -> real, ∀ m n : num, m <= n + 1 ==> sum (`..` m n) (λ i : num, real_sub (a (i + 1)) (a i)) = real_sub (a (n + 1)) (a m)
  #|thm DIFF_SUM = [x : real] |- ∀ f : real -> num -> real, ∀ f' : num -> real, ∀ a b : num, (∀ k : num, a <= k ∧ k <= b ==> diffl (λ x : real, f x k) (f' k) x) ==> diffl (λ x : real, sum (`..` a b) (f x)) (sum (`..` a b) f') x
  #|thm bernoulli = |- bernoulli 0 = real_of_num 1 ∧ (∀ n : num, bernoulli (SUC n) = real_div (real_neg (sum (`..` 0 n) (λ j : num, real_mul (real_of_num (binom (n + 2, j))) (bernoulli j)))) (real_add (real_of_num n) (real_of_num 2)))
  #|thm BERNOULLI = |- ∀ n : num, sum (`..` 0 n) (λ j : num, real_mul (real_of_num (binom (n + 1, j))) (bernoulli j)) = COND (n = 0) (real_of_num 1) (real_of_num 0)
  #|thm bernpoly = |- ∀ x : real, ∀ n : num, bernpoly n x = sum (`..` 0 n) (λ k : num, real_mul (real_of_num (binom (n, k))) (real_mul (bernoulli k) (real_pow x (n - k))))
  #|thm DIFF_BERNPOLY = |- ∀ n : num, ∀ x : real, diffl (bernpoly (SUC n)) (real_mul (real_of_num (SUC n)) (bernpoly n x)) x
  #|thm INTEGRALS_EQ = |- ∀ f g : real -> real, (∀ x : real, diffl (λ x : real, real_sub (f x) (g x)) (real_of_num 0) x) ∧ f (real_of_num 0) = g (real_of_num 0) ==> (∀ x : real, f x = g x)
  #|thm RECURRENCE_BERNPOLY = |- ∀ n : num, ∀ x : real, real_sub (bernpoly n (real_add x (real_of_num 1))) (bernpoly n x) = real_mul (real_of_num n) (real_pow x (n - 1))
  #|thm SUM_OF_POWERS = [m : num] |- ∀ n : num, sum (`..` 0 n) (λ k : num, real_pow (real_of_num k) m) = real_div (real_sub (bernpoly (SUC m) (real_add (real_of_num n) (real_of_num 1))) (bernpoly (SUC m) (real_of_num 0))) (real_add (real_of_num m) (real_of_num 1))
  #|
  #|state pair_def (|- bernoulli = `@` (λ bernoulli : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), bernoulli _v1 0 = real_of_num 1 ∧ (∀ n : num, bernoulli _v1 (SUC n) = real_div (real_neg (sum (`..` 0 n) (λ j : num, real_mul (real_of_num (binom (n + 2, j))) (bernoulli _v1 j)))) (real_add (real_of_num n) (real_of_num 2)))) (98, 101, 114, 110, 111, 117, 108, 108, 105))
  #|state pair_def bernoulli
  #|state pair_def bernpoly
  #|state spec ["bernoulli"] (|- ∃ bernoulli : num -> real, bernoulli 0 = real_of_num 1 ∧ (∀ n : num, bernoulli (SUC n) = real_div (real_neg (sum (`..` 0 n) (λ j : num, real_mul (real_of_num (binom (n + 2, j))) (bernoulli j)))) (real_add (real_of_num n) (real_of_num 2)))) => bernoulli

///|
fn init {
  @theory.register_interface("100/bernoulli", theory_interface)
}
