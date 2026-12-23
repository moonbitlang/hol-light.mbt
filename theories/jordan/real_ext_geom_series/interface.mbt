// Checked-in human-readable theory interface for Jordan/real_ext_geom_series.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/real_ext_geom_series`.

///|
pub let theory_interface : String =
  #|theory "Jordan/real_ext_geom_series"
  #|
  #|thm REAL_MUL_RTIMES = |- ∀ x a b : real, (¬(x = real_of_num 0) ==> real_mul a x = real_mul b x) ∧ ¬(x = real_of_num 0) ==> a = b
  #|thm GEOMETRIC_SUM = |- ∀ m n : num, ∀ x : real, ¬(x = real_of_num 1) ==> psum (m, n) (λ k : num, real_pow x k) = real_div (real_sub (real_pow x m) (real_pow x (m + n))) (real_sub (real_of_num 1) x)

///|
fn init {
  @theory.register_interface("Jordan/real_ext_geom_series", theory_interface)
}
