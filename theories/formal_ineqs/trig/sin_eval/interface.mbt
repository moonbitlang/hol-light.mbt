// Checked-in human-readable theory interface for Formal_ineqs/trig/sin_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/sin_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/sin_eval"
  #|
  #|thm cos_pi2_eq_sin = [x : real] |- cos (real_sub x (real_div pi (real_of_num 2))) = sin x
  #|thm sin_reduce_th = [x : real, low : real, high : real] interval_arith (cos (real_sub x (real_div pi (real_of_num 2)))) (low, high) |- interval_arith (sin x) (low, high)
  #|thm translate_interval_const = [c : real, lo : real, hi : real, x : real, a : real, b : real, a1 : real, b1 : real] interval_arith c (lo, hi), interval_arith x (a, b), real_le a1 (real_sub a hi), real_le (real_sub b lo) b1 |- interval_arith (real_sub x c) (a1, b1)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/sin_eval", theory_interface)
}
