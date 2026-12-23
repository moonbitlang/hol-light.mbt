// Checked-in human-readable theory interface for 100/divharmonic.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/divharmonic`.

///|
pub let theory_interface : String =
  #|theory "100/divharmonic"
  #|
  #|thm HARMONIC_DIVERGES = |- ¬(∃ s : real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, N <= n ==> real_lt (real_abs (real_sub (sum (`..` 1 n) (λ i : num, real_div (real_of_num 1) (real_of_num i))) s)) e))
  #|thm HARMONIC_DIVERGES' = |- ¬convergent (λ n : num, sum (`..` 1 n) (λ i : num, real_div (real_of_num 1) (real_of_num i)))
  #|thm HARMONIC_LEMMA = |- ∀ m : num, real_ge (sum (`..` 1 (EXP 2 m)) (λ n : num, real_div (real_of_num 1) (real_of_num n))) (real_div (real_of_num m) (real_of_num 2))
  #|thm LOG_BOUND = [x : real] |- real_lt (real_of_num 0) x ∧ real_lt x (real_of_num 1) ==> real_ge (ln (real_add (real_of_num 1) x)) (real_div x (real_of_num 2))

///|
fn init {
  @theory.register_interface("100/divharmonic", theory_interface)
}
