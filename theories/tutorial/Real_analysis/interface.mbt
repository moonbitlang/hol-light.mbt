// Checked-in human-readable theory interface for Tutorial/Real_analysis.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Real_analysis`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Real_analysis"
  #|
  #|const cheb : num -> real -> real
  #|
  #|def cheb = `@` (λ cheb : prod(num, prod(num, prod(num, num))) -> num -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : real, cheb _v1 0 x = real_of_num 1) ∧ (∀ x : real, cheb _v1 1 x = x) ∧ (∀ n : num, ∀ x : real, cheb _v1 (n + 2) x = real_sub (real_mul (real_of_num 2) (real_mul x (cheb _v1 (n + 1) x))) (cheb _v1 n x))) (99, 104, 101, 98)
  #|
  #|thm cheb = |- (∀ x : real, cheb 0 x = real_of_num 1) ∧ (∀ x : real, cheb 1 x = x) ∧ (∀ n : num, ∀ x : real, cheb (n + 2) x = real_sub (real_mul (real_of_num 2) (real_mul x (cheb (n + 1) x))) (cheb n x))
  #|thm CHEB_INDUCT = |- ∀ P : num -> bool, P 0 ∧ P 1 ∧ (∀ n : num, P n ∧ P (n + 1) ==> P (n + 2)) ==> (∀ n : num, P n)
  #|thm CHEB_COS = |- ∀ n : num, ∀ x : real, cheb n (cos x) = cos (real_mul (real_of_num n) x)
  #|thm CHEB_RIPPLE = [n : num] |- ∀ x : real, real_le (real_abs x) (real_of_num 1) ==> real_le (real_abs (cheb n x)) (real_of_num 1)
  #|thm CHEB_2N1 = |- ∀ n : num, ∀ x : real, real_mul (real_sub x (real_of_num 1)) (real_sub (cheb (2 * n + 1) x) (real_of_num 1)) = real_pow (real_sub (cheb (n + 1) x) (cheb n x)) 2 ∧ real_mul (real_of_num 2) (real_mul (real_sub (real_pow x 2) (real_of_num 1)) (real_sub (cheb (2 * n + 2) x) (real_of_num 1))) = real_pow (real_sub (cheb (n + 2) x) (cheb n x)) 2
  #|thm IVT_LEMMA1 = |- ∀ f : real -> real, (∀ x : real, contl f x) ==> (∀ x y : real, real_le (f x) (real_of_num 0) ∧ real_le (real_of_num 0) (f y) ==> (∃ x : real, f x = real_of_num 0))
  #|thm IVT_LEMMA2 = |- ∀ f : real -> real, (∀ x : real, contl f x) ∧ (∃ x : real, real_le (f x) x) ∧ (∃ y : real, real_le y (f y)) ==> (∃ x : real, f x = x)
  #|thm SARKOVSKII_TRIVIAL = |- ∀ f : real -> real, (∀ x : real, contl f x) ∧ (∃ x : real, f (f (f x)) = x) ==> (∃ x : real, f x = x)
  #|
  #|state pair_def (|- cheb = `@` (λ cheb : prod(num, prod(num, prod(num, num))) -> num -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : real, cheb _v1 0 x = real_of_num 1) ∧ (∀ x : real, cheb _v1 1 x = x) ∧ (∀ n : num, ∀ x : real, cheb _v1 (n + 2) x = real_sub (real_mul (real_of_num 2) (real_mul x (cheb _v1 (n + 1) x))) (cheb _v1 n x))) (99, 104, 101, 98))
  #|state pair_def cheb
  #|state spec ["cheb"] (|- ∃ cheb : num -> real -> real, (∀ x : real, cheb 0 x = real_of_num 1) ∧ (∀ x : real, cheb 1 x = x) ∧ (∀ n : num, ∀ x : real, cheb (n + 2) x = real_sub (real_mul (real_of_num 2) (real_mul x (cheb (n + 1) x))) (cheb n x))) => cheb

///|
fn init {
  @theory.register_interface("Tutorial/Real_analysis", theory_interface)
}
