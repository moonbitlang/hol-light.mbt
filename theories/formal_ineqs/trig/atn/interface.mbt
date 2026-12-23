// Checked-in human-readable theory interface for Formal_ineqs/trig/atn.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/atn`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/atn"
  #|
  #|const halfatn : real -> real
  #|const halfatn4 : real -> real
  #|
  #|def halfatn = (λ _v1 : real, real_div _v1 (real_add (sqrt (real_add (real_of_num 1) (real_pow _v1 2))) (real_of_num 1)))
  #|def halfatn4 = o halfatn (o halfatn (o halfatn halfatn))
  #|
  #|thm halfatn = |- ∀ x : real, halfatn x = real_div x (real_add (sqrt (real_add (real_of_num 1) (real_pow x 2))) (real_of_num 1))
  #|thm halfatn4 = |- halfatn4 = o halfatn (o halfatn (o halfatn halfatn))
  #|thm abs_lemma = [a : real] |- real_lt (real_of_num 0) a ==> real_abs a = a
  #|thm pos_lemma = |- ∀ x : real, real_lt (real_of_num 0) (real_add (real_of_num 1) (real_pow x 2))
  #|thm pos_lemma2 = |- ∀ x : real, real_lt (real_of_num 0) (real_add (sqrt (real_add (real_of_num 1) (real_pow x 2))) (real_of_num 1))
  #|thm eq_lemma = |- ∀ x : real, real_sub (real_of_num 1) (real_pow (halfatn x) 2) = real_div (real_of_num 2) (real_add (sqrt (real_add (real_of_num 1) (real_pow x 2))) (real_of_num 1))
  #|thm halfatn_bounds_abs = |- ∀ x : real, real_lt (real_abs (halfatn x)) (real_of_num 1)
  #|thm halfatn_half = |- ∀ x t : real, real_lt (real_abs x) t ==> real_lt (real_abs (halfatn x)) (real_div t (real_of_num 2))
  #|thm atn_half = |- ∀ x : real, atn x = real_mul (real_of_num 2) (atn (halfatn x))
  #|thm rat_lemma4_lt = |- ∀ x1 y1 x2 y2 : real, real_lt (real_of_num 0) y1 ∧ real_lt (real_of_num 0) y2 ==> (real_lt (real_div x1 y1) (real_div x2 y2) <=> real_lt (real_mul x1 y2) (real_mul x2 y1))
  #|thm halfatn_odd = |- ∀ x : real, halfatn (real_neg x) = real_neg (halfatn x)
  #|thm real_sgn_imp = |- (∀ x : real, real_lt (real_of_num 0) x ==> real_sgn x = real_of_num 1) ∧ (∀ x : real, real_lt x (real_of_num 0) ==> real_sgn x = real_neg (real_of_num 1)) ∧ (∀ x : real, x = real_of_num 0 ==> real_sgn x = real_of_num 0)
  #|thm real_sgn_eq_pos = |- ∀ a b : real, real_sgn a = real_sgn b ==> (real_le (real_of_num 0) a <=> real_le (real_of_num 0) b)
  #|thm real_sgn_eq_pos_lt = |- ∀ a b : real, real_sgn a = real_sgn b ==> (real_lt (real_of_num 0) a <=> real_lt (real_of_num 0) b)
  #|thm halfatn_sgn = |- ∀ x : real, real_sgn (halfatn x) = real_sgn x
  #|thm halfatn_pos_eq = |- ∀ x : real, real_le (real_of_num 0) (halfatn x) <=> real_le (real_of_num 0) x
  #|thm halfatn_pos_lt_eq = |- ∀ x : real, real_lt (real_of_num 0) (halfatn x) <=> real_lt (real_of_num 0) x
  #|thm halfatn_pos = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (halfatn x)
  #|thm halfatn_neg = |- ∀ x : real, real_lt x (real_of_num 0) ==> real_lt (halfatn x) (real_of_num 0)
  #|thm halfatn4_pos = |- ∀ x : real, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (halfatn4 x)
  #|thm halfatn4_pos_eq = |- ∀ x : real, real_le (real_of_num 0) (halfatn4 x) <=> real_le (real_of_num 0) x
  #|thm halfatn4_pos_lt_eq = |- ∀ x : real, real_lt (real_of_num 0) (halfatn4 x) <=> real_lt (real_of_num 0) x
  #|thm halfatn_mono_lt = |- ∀ x y : real, real_lt x y ==> real_lt (halfatn x) (halfatn y)
  #|thm halfatn_mono = |- ∀ x y : real, real_le x y ==> real_le (halfatn x) (halfatn y)
  #|thm atn_halfatn4 = |- ∀ x : real, atn x = real_mul (real_of_num 16) (atn (halfatn4 x))
  #|thm halfatn4_bound = |- ∀ x : real, real_lt (real_abs (halfatn4 x)) (real_inv (real_of_num 8))
  #|thm atn_series_alt_sign = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> LET (λ f : num -> real, LET_END ((∀ n : num, real_le (real_abs (f (n + 1))) (real_abs (f n)) ∧ real_le (real_mul (f (n + 1)) (f n)) (real_of_num 0)) ∧ `--->` f (real_of_num 0) sequentially)) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow x (2 * i + 1)))
  #|thm atn_poly_bound = |- ∀ n : num, ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> real_le (real_abs (real_sub (atn x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow x (2 * i + 1)))))) (real_div (real_pow (real_abs x) (2 * n + 3)) (real_of_num (2 * n + 3)))
  #|thm atn_poly_pos_upper_bound = |- ∀ x : real, ∀ n : num, EVEN n ∧ real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1) ==> real_le (atn x) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow x (2 * i + 1))))
  #|thm atn_poly_pos_lower_bound = |- ∀ x : real, ∀ n : num, ODD n ∧ real_le (real_of_num 0) x ∧ real_lt x (real_of_num 1) ==> real_le (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow x (2 * i + 1)))) (atn x)
  #|thm atn_halfatn4_pos_upper_bound = |- ∀ x : real, ∀ n : num, EVEN n ∧ real_le (real_of_num 0) x ==> real_le (atn (halfatn4 x)) (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow (halfatn4 x) (2 * i + 1))))
  #|thm atn_halfatn4_pos_lower_bound = |- ∀ x : real, ∀ n : num, ODD n ∧ real_le (real_of_num 0) x ==> real_le (sum (`..` 0 n) (λ i : num, real_mul (real_div (real_pow (real_neg (real_of_num 1)) i) (real_of_num (2 * i + 1))) (real_pow (halfatn4 x) (2 * i + 1)))) (atn (halfatn4 x))
  #|thm real_taylor_atn_halfatn4 = |- ∀ n : num, ∀ x : real, real_le (real_abs (real_sub (atn (halfatn4 x)) (sum (`..` 0 n) (λ j : num, real_mul (real_pow (real_neg (real_of_num 1)) j) (real_div (real_pow (halfatn4 x) (2 * j + 1)) (real_of_num (2 * j + 1))))))) (real_inv (real_mul (real_pow (real_of_num 8) (2 * n + 3)) (real_of_num (2 * n + 3))))
  #|
  #|state pair_def halfatn
  #|state pair_def halfatn4

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/atn", theory_interface)
}
