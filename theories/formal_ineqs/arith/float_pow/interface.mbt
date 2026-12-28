// Checked-in human-readable theory interface for Formal_ineqs/arith/float_pow.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/float_pow`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/float_pow"
  #|
  #|thm float_pow_pos_suc_hi_th = [j : num, i : num, n : num, e : num, t : real, hi : real] SUC j = i, real_le (real_mul (float_num F n e) t) hi, real_le (real_pow (float_num F n e) j) t |- real_le (real_pow (float_num F n e) i) hi
  #|thm float_pow_pos_double_hi_th = [j : num, i : num, t : real, hi : real, n : num, e : num] 2 * j = i, real_le (real_mul t t) hi, real_le (real_pow (float_num F n e) j) t |- real_le (real_pow (float_num F n e) i) hi
  #|thm float_pow0_hi = [x : real] |- real_le (real_pow x 0) (float_num F (D1 _0) (D50 _0))
  #|thm float_pow1_hi = [x : real] |- real_le (real_pow x 1) x
  #|thm float_pow2_hi = [x : real, hi : real] real_le (real_mul x x) hi |- real_le (real_pow x 2) hi
  #|thm float_pow_pos_suc_lo_th = [j : num, i : num, lo : real, n : num, e : num, n1 : num, e1 : num] SUC j = i, real_le lo (real_mul (float_num F n e) (float_num F n1 e1)), real_le (float_num F n1 e1) (real_pow (float_num F n e) j) |- real_le lo (real_pow (float_num F n e) i)
  #|thm float_pow_pos_double_lo_th = [j : num, i : num, lo : real, n1 : num, e1 : num, x : real] 2 * j = i, real_le lo (real_mul (float_num F n1 e1) (float_num F n1 e1)), real_le (float_num F n1 e1) (real_pow x j) |- real_le lo (real_pow x i)
  #|thm float_pow0_lo = [x : real] |- real_le (float_num F (D1 _0) (D50 _0)) (real_pow x 0)
  #|thm float_pow1_lo = [x : real] |- real_le x (real_pow x 1)
  #|thm float_pow2_lo = [lo : real, x : real] real_le lo (real_mul x x) |- real_le lo (real_pow x 2)
  #|thm float_pow_neg_even_hi_th = [i : num, n : num, e : num, hi : real] EVEN i <=> T, real_le (real_pow (float_num F n e) i) hi |- real_le (real_pow (float_num T n e) i) hi
  #|thm float_pow_neg_even_lo_th = [i : num, lo : real, n : num, e : num] EVEN i <=> T, real_le lo (real_pow (float_num F n e) i) |- real_le lo (real_pow (float_num T n e) i)
  #|thm float_pow_neg_odd_hi_th = [i : num, n1 : num, e1 : num, n : num, e : num] EVEN i <=> F, real_le (float_num F n1 e1) (real_pow (float_num F n e) i) |- real_le (real_pow (float_num T n e) i) (float_num T n1 e1)
  #|thm float_pow_neg_odd_lo_th = [i : num, n : num, e : num, n1 : num, e1 : num] EVEN i <=> F, real_le (real_pow (float_num F n e) i) (float_num F n1 e1) |- real_le (float_num T n1 e1) (real_pow (float_num T n e) i)
  #|thm float_interval_pow0 = [x : real] |- interval_arith (real_pow x 0) (float_num F (D1 _0) (D50 _0), float_num F (D1 _0) (D50 _0))
  #|thm float_interval_pow1 = [x : real, lo : real, hi : real] interval_arith x (lo, hi) |- interval_arith (real_pow x 1) (lo, hi)
  #|thm float_interval_pow_ft = [n : num, x : real, n1 : num, e1 : num, n2 : num, e2 : num] n = 0 <=> F, interval_arith x (float_num F n1 e1, float_num T n2 e2) |- interval_arith (real_pow x n) (float_num F _0 (D50 _0), float_num F _0 (D50 _0))
  #|thm float_interval_pow_odd = [n : num, x : real, low : real, high : real, lo : real, hi : real] EVEN n <=> F, interval_arith x (low, high), real_le lo (real_pow low n), real_le (real_pow high n) hi |- interval_arith (real_pow x n) (lo, hi)
  #|thm float_interval_pow_ff = [x : real, n1 : num, e1 : num, n2 : num, e2 : num, lo : real, n : num, hi : real] interval_arith x (float_num F n1 e1, float_num F n2 e2), real_le lo (real_pow (float_num F n1 e1) n), real_le (real_pow (float_num F n2 e2) n) hi |- interval_arith (real_pow x n) (lo, hi)
  #|thm float_interval_pow_even_tt = [n : num, x : real, n1 : num, e1 : num, n2 : num, e2 : num, lo : real, hi : real] EVEN n <=> T, interval_arith x (float_num T n1 e1, float_num T n2 e2), real_le lo (real_pow (float_num F n2 e2) n), real_le (real_pow (float_num F n1 e1) n) hi |- interval_arith (real_pow x n) (lo, hi)
  #|thm float_interval_pow_even_tf = [n : num, n1 : num, e1 : num, n2 : num, e2 : num, t : real, x : real, hi : real] EVEN n <=> T, real_max (float_num F n1 e1) (float_num F n2 e2) = t, interval_arith x (float_num T n1 e1, float_num F n2 e2), real_le (real_pow t n) hi |- interval_arith (real_pow x n) (float_num F _0 (D50 _0), hi)

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/float_pow", theory_interface)
}
