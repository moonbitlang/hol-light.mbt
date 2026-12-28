// Checked-in human-readable theory interface for Formal_ineqs/trig/asn_acs_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/asn_acs_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/asn_acs_eval"
  #|
  #|thm float_neg1_eq = |- float_num T (D1 _0) (D50 _0) = real_neg (real_of_num 1)
  #|thm asn_pos_hi_th = [r : real, c : real, b : real, t : real, hi : real, n : num, e : num] real_lt (real_of_num 0) r <=> T, real_le c (real_sub (float_num F (D1 _0) (D50 _0)) b), real_le r (sqrt c), real_le (atn t) hi, real_le (real_div (float_num F n e) r) t, real_le (real_pow (float_num F n e) 2) b |- real_le (asn (float_num F n e)) hi
  #|thm asn_pos_lo_th = [n : num, e : num, b : real, lo : real, t : real, r : real, c : real] real_lt (float_num F n e) (float_num F (D1 _0) (D50 _0)) <=> T, real_le b (real_pow (float_num F n e) 2), real_le lo (atn t), real_le t (real_div (float_num F n e) r), real_le (sqrt c) r, real_le (real_sub (float_num F (D1 _0) (D50 _0)) b) c |- real_le lo (asn (float_num F n e))
  #|thm asn_neg_hi_th = [n : num, e : num, b : real, t : real, hi : real, c : real, r : real] real_lt (float_num T (D1 _0) (D50 _0)) (float_num T n e) <=> T, real_le b (real_pow (float_num T n e) 2), real_le (atn t) hi, real_le (sqrt c) r, real_le (real_div (float_num T n e) r) t, real_le (real_sub (float_num F (D1 _0) (D50 _0)) b) c |- real_le (asn (float_num T n e)) hi
  #|thm asn_neg_lo_th = [r : real, c : real, b : real, lo : real, t : real, n : num, e : num] real_lt (real_of_num 0) r <=> T, real_le c (real_sub (float_num F (D1 _0) (D50 _0)) b), real_le lo (atn t), real_le r (sqrt c), real_le t (real_div (float_num T n e) r), real_le (real_pow (float_num T n e) 2) b |- real_le lo (asn (float_num T n e))
  #|thm acs_hi_th = [x : real, a : real, b : real, c : real, hi : real] real_le x (float_num F (D1 _0) (D50 _0)) <=> T, real_le (float_num T (D1 _0) (D50 _0)) x <=> T, interval_arith (real_div pi (real_of_num 2)) (a, b), real_le c (asn x), real_le (real_sub b c) hi |- real_le (acs x) hi
  #|thm acs_lo_th = [x : real, a : real, b : real, lo : real, c : real] real_le x (float_num F (D1 _0) (D50 _0)) <=> T, real_le (float_num T (D1 _0) (D50 _0)) x <=> T, interval_arith (real_div pi (real_of_num 2)) (a, b), real_le lo (real_sub a c), real_le (asn x) c |- real_le lo (acs x)
  #|thm asn_interval = [b : real, a : real, x : real, lo : real, hi : real] real_le b (float_num F (D1 _0) (D50 _0)) <=> T, real_le (float_num T (D1 _0) (D50 _0)) a <=> T, interval_arith x (a, b), real_le lo (asn a), real_le (asn b) hi |- interval_arith (asn x) (lo, hi)
  #|thm acs_interval = [b : real, a : real, x : real, lo : real, hi : real] real_le b (float_num F (D1 _0) (D50 _0)) <=> T, real_le (float_num T (D1 _0) (D50 _0)) a <=> T, interval_arith x (a, b), real_le lo (acs b), real_le (acs a) hi |- interval_arith (acs x) (lo, hi)
  #|thm acs_interval2 = [b : real, a : real, x : real, low : real, high : real, lo : real, t : real, r : real, hi : real] real_le b (float_num F (D1 _0) (D50 _0)) <=> T, real_le (float_num T (D1 _0) (D50 _0)) a <=> T, interval_arith x (a, b), interval_arith (real_div pi (real_of_num 2)) (low, high), real_le lo (real_sub low t), real_le r (asn a), real_le (asn b) t, real_le (real_sub high r) hi |- interval_arith (acs x) (lo, hi)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/asn_acs_eval", theory_interface)
}
