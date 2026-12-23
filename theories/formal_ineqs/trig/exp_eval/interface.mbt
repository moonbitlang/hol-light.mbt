// Checked-in human-readable theory interface for Formal_ineqs/trig/exp_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/exp_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/exp_eval"
  #|
  #|thm exp_interval = [x : real, a : real, b : real, lo : real, hi : real] interval_arith x (a, b), real_le lo (exp a), real_le (exp b) hi |- interval_arith (exp x) (lo, hi)
  #|thm bound_pos_low_trans = [a : real, r : real, e : real] |- real_le a e ==> interval_arith r (real_of_num 0, a) ==> real_le r e
  #|thm bound_neg_low_trans = [p1 : real, p2 : real, x : real, b : real, a : real, n : real, r : real, e : real] |- real_le (real_sub p1 (real_mul x p2)) e ==> interval_arith a (real_of_num 0, p1) ∧ interval_arith p2 (real_of_num 0, b) ∧ real_le (real_of_num 0) x ∧ real_le (real_mul x b) n ∧ real_le r (real_sub a n) ==> real_le r e
  #|thm bound_neg_high_trans = [p1 : real, p2 : real, x : real, b : real, a : real, n : real, e : real, r : real] |- real_le e (real_sub p1 (real_mul x p2)) ==> interval_arith p1 (real_of_num 0, a) ∧ interval_arith b (real_of_num 0, p2) ∧ real_le (real_of_num 0) x ∧ real_le n (real_mul x b) ∧ real_le (real_sub a n) r ==> real_le e r
  #|thm exp_neg_low = [r : real, n : num, e : num] real_le r (exp (real_neg (float_num F n e))) |- real_le r (exp (float_num T n e))
  #|thm exp_neg_high = [n : num, e : num, r : real] real_le (exp (real_neg (float_num F n e))) r |- real_le (exp (float_num T n e)) r
  #|thm exp_pos_high = [t : real, x : real, r : real] real_le t (exp (real_neg x)), real_le (real_inv t) r, real_lt (real_of_num 0) t |- real_le (exp x) r
  #|thm exp_reduce_low = [t : real, k : num, lo : real, y : real, low : real, x : real] t = real_of_num k, real_le lo (exp y), real_le low (real_pow lo k), real_le y (real_div x t), real_le (real_of_num 0) lo, real_lt (real_of_num 0) t |- real_le low (exp x)
  #|thm exp_reduce_high = [t : real, k : num, y : real, hi : real, x : real, high : real] t = real_of_num k, real_le (exp y) hi, real_le (real_div x t) y, real_le (real_pow hi k) high, real_lt (real_of_num 0) t |- real_le (exp x) high

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/exp_eval", theory_interface)
}
