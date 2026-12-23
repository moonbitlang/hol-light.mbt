// Checked-in human-readable theory interface for 100/triangular.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/triangular`.

///|
pub let theory_interface : String =
  #|theory "100/triangular"
  #|
  #|const triangle : num -> num
  #|
  #|def triangle = (λ _v1 : num, DIV (_v1 * (_v1 + 1)) 2)
  #|
  #|thm triangle = |- ∀ n : num, triangle n = DIV (n * (n + 1)) 2
  #|thm REAL_TRIANGLE = [n : num] |- real_of_num (triangle n) = real_div (real_mul (real_of_num n) (real_add (real_of_num n) (real_of_num 1))) (real_of_num 2)
  #|thm TRIANGLE_FINITE_SUM = |- ∀ n : num, sum (`..` 1 n) (λ k : num, real_div (real_of_num 1) (real_of_num (triangle k))) = real_sub (real_of_num 2) (real_div (real_of_num 2) (real_add (real_of_num n) (real_of_num 1)))
  #|thm TRIANGLE_CONVERGES = |- ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, n >= N ==> real_lt (real_abs (real_sub (sum (`..` 1 n) (λ k : num, real_div (real_of_num 1) (real_of_num (triangle k)))) (real_of_num 2))) e)
  #|thm TRIANGLE_CONVERGES' = |- tends_num_real (λ n : num, sum (`..` 1 n) (λ k : num, real_div (real_of_num 1) (real_of_num (triangle k)))) (real_of_num 2)
  #|
  #|state pair_def triangle

///|
fn init {
  @theory.register_interface("100/triangular", theory_interface)
}
