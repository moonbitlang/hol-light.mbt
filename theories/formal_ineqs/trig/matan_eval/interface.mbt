// Checked-in human-readable theory interface for Formal_ineqs/trig/matan_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/matan_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/matan_eval"
  #|
  #|thm one_interval = |- interval_arith (real_of_num 1) (float_num F (D1 _0) (D50 _0), float_num F (D1 _0) (D50 _0))
  #|thm three_interval = |- interval_arith (real_of_num 3) (float_num F (D3 _0) (D50 _0), float_num F (D3 _0) (D50 _0))
  #|thm five_interval = |- interval_arith (real_of_num 5) (float_num F (D5 _0) (D50 _0), float_num F (D5 _0) (D50 _0))
  #|thm interval_neg_02 = |- interval_arith (real_neg (DECIMAL 2 10)) (float_num T (D1 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D40 _0)))))))))) (D40 _0), float_num T (D40 _0) (D49 _0))
  #|thm interval_09 = |- interval_arith (DECIMAL 9 10) (float_num F (D180 _0) (D49 _0), float_num F (D1 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D180 _0)))))))))) (D40 _0))
  #|thm interval_1e8 = |- interval_arith (DECIMAL 1 100000000) (float_num F (D16 _0) (D46 _0), float_num F (D1 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D0 (D16 _0)))))))))) (D37 _0))
  #|thm matan_gt0 = [lo : real, x : real, hi : real, bounds : prod(real, real)] real_lt (real_of_num 0) lo <=> T, interval_arith x (lo, hi), interval_arith (real_div (atn (sqrt x)) (sqrt x)) bounds |- interval_arith (matan x) bounds
  #|thm matan_abs1 = [r2 : real, lo : real, hi : real, u : real, x : real, a : real, b : real, low : real, e : real, r1 : real, high : real, u3 : real, u2 : real] real_lt (real_of_num 0) r2 <=> T, iabs (lo, hi) = u, interval_arith x (lo, hi), interval_arith (real_add (real_sub (real_of_num 1) (real_div x (real_of_num 3))) (real_div (real_mul x x) (real_of_num 5))) (a, b), real_le low (real_sub a e), real_le r1 (real_sub (float_num F (D1 _0) (D50 _0)) u), real_le r2 (real_mul (float_num F (D7 _0) (D50 _0)) r1), real_le u (DECIMAL 9 10), real_le (real_add b e) high, real_le (real_div u3 r2) e, real_le (real_mul u u) u2, real_le (real_mul u2 u) u3 |- interval_arith (matan x) (low, high)
  #|thm dmatan_gt0 = [lo : real, x : real, hi : real, bounds : prod(real, real)] real_lt (real_of_num 0) lo <=> T, interval_arith x (lo, hi), interval_arith (real_sub (real_inv (real_mul (real_mul (real_of_num 2) x) (real_add x (real_of_num 1)))) (real_div (atn (sqrt x)) (real_mul (real_mul (real_of_num 2) x) (sqrt x)))) bounds |- interval_arith (dmatan x) bounds
  #|thm dmatan_abs1 = [r2 : real, lo : real, hi : real, u : real, x : real, a : real, b : real, low : real, e : real, r1 : real, high : real, u2 : real] real_lt (real_of_num 0) r2 <=> T, iabs (lo, hi) = u, interval_arith x (lo, hi), interval_arith (real_sub (real_mul (real_of_num 2) (real_div x (real_of_num 5))) (real_div (real_of_num 1) (real_of_num 3))) (a, b), real_le low (real_sub a e), real_le r1 (real_sub (float_num F (D1 _0) (D50 _0)) u), real_le r2 (real_mul (float_num F (D2 _0) (D50 _0)) r1), real_le u (DECIMAL 9 10), real_le (real_add b e) high, real_le (real_div u2 r2) e, real_le (real_mul u u) u2 |- interval_arith (dmatan x) (low, high)
  #|thm ddmatan_ge_neg02 = [b2 : real, b : real, x : real, lo : real, hi : real, a : real] b2 = real_neg b, interval_arith x (lo, hi), interval_arith (DECIMAL 65 100) (a, b), real_le (real_neg (DECIMAL 2 10)) lo |- interval_arith (ddmatan x) (b2, b)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/matan_eval", theory_interface)
}
