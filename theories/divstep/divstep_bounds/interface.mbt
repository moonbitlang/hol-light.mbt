// Checked-in human-readable theory interface for Divstep/divstep_bounds.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/divstep/divstep_bounds`.

///|
pub let theory_interface : String =
  #|theory "Divstep/divstep_bounds"
  #|
  #|thm INTEGER_DIVSTEP_DELTA = |- ∀ f g : int, ∀ n : num, integer (real_sub (FST (ITER n divstep (real_div (real_of_num 1) (real_of_num 2), f, g))) (real_div (real_of_num 1) (real_of_num 2)))
  #|thm ITER_DIVSTEP_ODD_ALT = |- ∀ f g : int, ∀ n : num, rem f (int_of_num 2) = int_of_num 1 ==> rem (FST (SND (ITER n divstep (real_div (real_of_num 1) (real_of_num 2), f, g)))) (int_of_num 2) = int_of_num 1
  #|thm DIVSTEP_ENDTOEND_BITS_SIMPLE = |- ∀ f g : int, ∀ b n : num, int_le (int_of_num 0) g ∧ int_le g f ∧ int_le f (int_pow (int_of_num 2) b) ∧ rem f (int_of_num 2) = int_of_num 1 ∧ 9437 * b + 1 <= 4096 * n ==> SND (SND (ITER n divstep (real_div (real_of_num 1) (real_of_num 2), f, g))) = int_of_num 0
  #|thm IDIVSTEP_ENDTOEND_BITS_SIMPLE = |- ∀ f g : int, ∀ b n : num, int_le (int_of_num 0) g ∧ int_le g f ∧ int_le f (int_pow (int_of_num 2) b) ∧ rem f (int_of_num 2) = int_of_num 1 ∧ 9437 * b + 1 <= 4096 * n ==> divstep_g n (int_of_num 1, f, g) = int_of_num 0 ∧ int_abs (divstep_f n (int_of_num 1, f, g)) = int_gcd (f, g)

///|
fn init {
  @theory.register_interface("Divstep/divstep_bounds", theory_interface)
}
