// Checked-in human-readable theory interface for Divstep/divstep.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/divstep/divstep`.

///|
pub let theory_interface : String =
  #|theory "Divstep/divstep"
  #|
  #|const divstep : prod(real, prod(int, int)) -> prod(real, prod(int, int))
  #|const divstep1 : prod(real, prod(int, int)) -> prod(real, prod(int, int))
  #|const divstep2 : prod(real, prod(int, int)) -> prod(real, prod(int, int))
  #|
  #|def divstep = (λ _v1 : prod(real, prod(int, int)), COND (real_gt (FST _v1) (real_of_num 0) ∧ rem (SND (SND _v1)) (int_of_num 2) = int_of_num 1) (real_sub (real_of_num 1) (FST _v1), SND (SND _v1), div (int_sub (SND (SND _v1)) (FST (SND _v1))) (int_of_num 2)) (real_add (real_of_num 1) (FST _v1), FST (SND _v1), div (int_add (SND (SND _v1)) (int_mul (rem (SND (SND _v1)) (int_of_num 2)) (FST (SND _v1)))) (int_of_num 2)))
  #|def divstep1 = (λ _v1 : prod(real, prod(int, int)), COND (real_gt (FST _v1) (real_of_num 0) ∧ rem (SND (SND _v1)) (int_of_num 2) = int_of_num 1) (real_neg (FST _v1), SND (SND _v1), int_neg (FST (SND _v1))) (FST _v1, FST (SND _v1), SND (SND _v1)))
  #|def divstep2 = (λ _v1 : prod(real, prod(int, int)), (real_add (real_of_num 1) (FST _v1), FST (SND _v1), div (int_add (SND (SND _v1)) (int_mul (rem (SND (SND _v1)) (int_of_num 2)) (FST (SND _v1)))) (int_of_num 2)))
  #|
  #|thm divstep = |- ∀ d : real, ∀ g f : int, divstep (d, f, g) = COND (real_gt d (real_of_num 0) ∧ rem g (int_of_num 2) = int_of_num 1) (real_sub (real_of_num 1) d, g, div (int_sub g f) (int_of_num 2)) (real_add (real_of_num 1) d, f, div (int_add g (int_mul (rem g (int_of_num 2)) f)) (int_of_num 2))
  #|thm divstep1 = |- ∀ d : real, ∀ f g : int, divstep1 (d, f, g) = COND (real_gt d (real_of_num 0) ∧ rem g (int_of_num 2) = int_of_num 1) (real_neg d, g, int_neg f) (d, f, g)
  #|thm divstep2 = |- ∀ d : real, ∀ g f : int, divstep2 (d, f, g) = (real_add (real_of_num 1) d, f, div (int_add g (int_mul (rem g (int_of_num 2)) f)) (int_of_num 2))
  #|thm DIVSTEP1_DIVSTEP2 = |- ∀ d : real, ∀ f g : int, rem f (int_of_num 2) = int_of_num 1 ==> o divstep2 divstep1 (d, f, g) = divstep (d, f, g)
  #|thm DIVSTEP_STAYS_ODD = |- ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, rem f (int_of_num 2) = int_of_num 1 ∧ divstep (d, f, g) = (d', f', g') ==> rem f' (int_of_num 2) = int_of_num 1
  #|thm DIVSTEP_STAYS_ZERO = |- ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, g = int_of_num 0 ∧ divstep (d, f, g) = (d', f', g') ==> g' = int_of_num 0
  #|thm DIVSTEP_MAINTAINS_GCD = |- ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, rem f (int_of_num 2) = int_of_num 1 ∧ divstep (d, f, g) = (d', f', g') ==> int_gcd (f', g') = int_gcd (f, g)
  #|thm DIVSTEP_RANGE_2SCOMPLEMENT = |- ∀ B : int, ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, divstep (d, f, g) = (d', f', g') ∧ int_le (int_neg B) f ∧ int_lt f B ∧ int_le (int_neg B) g ∧ int_lt g B ==> int_le (int_neg B) f' ∧ int_lt f' B ∧ int_le (int_neg B) g' ∧ int_lt g' B
  #|thm DIVSTEP_RANGE_SIGNMAGNITUDE = |- ∀ B : int, ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, divstep (d, f, g) = (d', f', g') ∧ int_lt (int_neg B) f ∧ int_lt f B ∧ int_lt (int_neg B) g ∧ int_lt g B ==> int_lt (int_neg B) f' ∧ int_lt f' B ∧ int_lt (int_neg B) g' ∧ int_lt g' B
  #|thm ITER_DIVSTEP_ODD = |- ∀ n : num, ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, rem f (int_of_num 2) = int_of_num 1 ∧ ITER n divstep (d, f, g) = (d', f', g') ==> rem f' (int_of_num 2) = int_of_num 1
  #|thm ITER_DIVSTEP_ZERO = |- ∀ n : num, ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, g = int_of_num 0 ∧ ITER n divstep (d, f, g) = (d', f', g') ==> g' = int_of_num 0
  #|thm ITER_DIVSTEP_GCD = |- ∀ n : num, ∀ d : real, ∀ f g : int, ∀ d' : real, ∀ f' g' : int, rem f (int_of_num 2) = int_of_num 1 ∧ ITER n divstep (d, f, g) = (d', f', g') ==> int_gcd (f', g') = int_gcd (f, g)
  #|thm ITER_DIVSTEP_BOUND_ALT = |- ∀ t : prod(real, prod(int, int)), ∀ m : num, (∃ n : num, n <= m ∧ SND (SND (ITER n divstep t)) = int_of_num 0) <=> SND (SND (ITER m divstep t)) = int_of_num 0
  #|
  #|state pair_def divstep
  #|state pair_def divstep1
  #|state pair_def divstep2

///|
fn init {
  @theory.register_interface("Divstep/divstep", theory_interface)
}
