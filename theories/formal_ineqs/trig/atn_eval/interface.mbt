// Checked-in human-readable theory interface for Formal_ineqs/trig/atn_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/atn_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/atn_eval"
  #|
  #|thm halfatn_pos_hi_th = [n1 : num, x : real, t : real, a : real, b : real, c : real, e1 : num, hi : real] n1 = _0 <=> F, interval_arith x (real_of_num 0, t), real_le a (real_mul t t), real_le b (real_add (float_num F (D1 _0) (D50 _0)) a), real_le c (sqrt b), real_le (real_div t (float_num F n1 e1)) hi, real_le (float_num F n1 e1) (real_add c (float_num F (D1 _0) (D50 _0))) |- interval_arith (halfatn x) (real_of_num 0, hi)
  #|thm halfatn_pos_lo_th = [t : real, x : real, b : real, c : real, r : real, a : real, n : num, e : num] interval_arith t (real_of_num 0, x), real_le (sqrt b) c, real_le (real_add c (float_num F (D1 _0) (D50 _0))) r, real_le (real_add (float_num F (D1 _0) (D50 _0)) a) b, real_le (real_mul t t) a, real_le (float_num F n e) (real_div t r) |- interval_arith (float_num F n e) (real_of_num 0, halfatn x)
  #|thm halfatn4_eq = [x : real] |- halfatn (halfatn (halfatn (halfatn x))) = halfatn4 x
  #|thm float16_eq = |- float_num F (D16 _0) (D50 _0) = real_of_num 16
  #|thm atn_high0 = [x : real] x = real_of_num 0 <=> T |- real_le (atn x) (float_num F _0 (D50 _0))
  #|thm atn_low0 = [x : real] x = real_of_num 0 <=> T |- real_le (float_num F _0 (D50 _0)) (atn x)
  #|thm atn_neg_high = [hi : real, lo : real, n : num, e : num] hi = real_neg lo, real_le lo (atn (float_num F n e)) |- real_le (atn (float_num T n e)) hi
  #|thm atn_neg_low = [lo : real, hi : real, n : num, e : num] lo = real_neg hi, real_le (atn (float_num F n e)) hi |- real_le lo (atn (float_num T n e))
  #|thm atn_interval_th = [x : real, a : real, b : real, lo : real, hi : real] interval_arith x (a, b), real_le lo (atn a), real_le (atn b) hi |- interval_arith (atn x) (lo, hi)
  #|thm bound_high_transformation = [p1 : real, p2 : real, m : real, b : real, a : real, n : real, t : real, c : real, r : real, x : real, hi : real] |- (real_le (real_of_num 0) t ∧ real_lt t (real_of_num 1) ==> real_le (atn t) (real_mul t (real_sub p1 (real_mul (real_pow t 2) p2)))) ==> interval_arith (halfatn4 x) (real_of_num 0, t) ∧ (real_lt t (float_num F (D1 _0) (D50 _0)) <=> T) ∧ interval_arith p1 (real_of_num 0, a) ∧ interval_arith b (real_of_num 0, p2) ∧ interval_arith m (real_of_num 0, real_pow t 2) ∧ real_le n (real_mul m b) ∧ real_le (real_sub a n) c ∧ real_le (real_mul t c) r ∧ real_le (real_mul (float_num F (D16 _0) (D50 _0)) r) hi ==> real_le (atn x) hi
  #|thm bound_low_transformation = [p1 : real, p2 : real, m : real, b : real, a : real, n : real, t : real, c : real, r : real, lo : real, x : real] |- (real_le (real_of_num 0) t ∧ real_lt t (real_of_num 1) ==> real_le (real_mul t (real_sub p1 (real_mul (real_pow t 2) p2))) (atn t)) ==> interval_arith t (real_of_num 0, halfatn4 x) ∧ (real_lt t (float_num F (D1 _0) (D50 _0)) <=> T) ∧ interval_arith a (real_of_num 0, p1) ∧ interval_arith p2 (real_of_num 0, b) ∧ interval_arith (real_pow t 2) (real_of_num 0, m) ∧ real_le (real_mul m b) n ∧ real_le c (real_sub a n) ∧ real_le r (real_mul t c) ∧ real_le lo (real_mul (float_num F (D16 _0) (D50 _0)) r) ==> real_le lo (atn x)
  #|thm atn_low_trivial = [t : real, x : real] interval_arith t (real_of_num 0, halfatn4 x) |- real_le (float_num F _0 (D50 _0)) (atn x)
  #|thm interval_pos_th = [n : num, e : num] |- interval_arith (float_num F n e) (real_of_num 0, float_num F n e)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/atn_eval", theory_interface)
}
