// Checked-in human-readable theory interface for 100/lhopital.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/lhopital`.

///|
pub let theory_interface : String =
  #|theory "100/lhopital"
  #|
  #|thm MVT2 = |- ∀ f g : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x ∧ contl g x) ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> differentiable f x ∧ differentiable g x) ==> (∃ z f' g' : real, real_lt a z ∧ real_lt z b ∧ diffl f f' z ∧ diffl g g' z ∧ real_mul (real_sub (f b) (f a)) g' = real_mul (real_sub (g b) (g a)) f')
  #|thm LHOPITAL_WEAK = |- ∀ f g f' g' : real -> real, ∀ c L d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, real_lt (real_of_num 0) (real_abs (real_sub x c)) ∧ real_lt (real_abs (real_sub x c)) d ==> diffl f (f' x) x ∧ diffl g (g' x) x ∧ ¬(g' x = real_of_num 0)) ∧ f c = real_of_num 0 ∧ g c = real_of_num 0 ∧ tends_real_real f (real_of_num 0) c ∧ tends_real_real g (real_of_num 0) c ∧ tends_real_real (λ x : real, real_div (f' x) (g' x)) L c ==> tends_real_real (λ x : real, real_div (f x) (g x)) L c
  #|thm LHOPITAL = |- ∀ f g f' g' : real -> real, ∀ c L d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, real_lt (real_of_num 0) (real_abs (real_sub x c)) ∧ real_lt (real_abs (real_sub x c)) d ==> diffl f (f' x) x ∧ diffl g (g' x) x ∧ ¬(g' x = real_of_num 0)) ∧ tends_real_real f (real_of_num 0) c ∧ tends_real_real g (real_of_num 0) c ∧ tends_real_real (λ x : real, real_div (f' x) (g' x)) L c ==> tends_real_real (λ x : real, real_div (f x) (g x)) L c

///|
fn init {
  @theory.register_interface("100/lhopital", theory_interface)
}
