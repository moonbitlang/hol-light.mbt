// Checked-in human-readable theory interface for Formal_ineqs/trig/log_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/log_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/log_eval"
  #|
  #|thm log_interval = [x : real, a : real, b : real, lo : real, hi : real] interval_arith x (a, b), real_le lo (log a), real_le (log b) hi, real_lt (real_of_num 0) a |- interval_arith (log x) (lo, hi)
  #|thm log_reduce = |- ∀ x k : real, real_lt (real_of_num 0) x ==> log x = real_add (log (real_add (real_of_num 1) (real_sub (real_div x (exp k)) (real_of_num 1)))) k
  #|thm log_reduce_exp_high = [r : real, t : real, a : real, hi : real, k : real, x : real, high : real] |- real_le t (exp k) ∧ real_le (real_div x t) r ∧ real_le (real_sub r (real_of_num 1)) a ∧ real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) t ∧ real_le (log (real_add (real_of_num 1) a)) hi ∧ real_le (real_add hi k) high ==> real_le (log x) high
  #|thm log_reduce_exp_low = [t : real, r : real, a : real, lo : real, k : real, low : real, x : real] |- real_le (exp k) t ∧ real_le r (real_div x t) ∧ real_le a (real_sub r (real_of_num 1)) ∧ real_lt (real_of_num 0) x ∧ real_lt (real_neg (real_of_num 1)) a ∧ real_le lo (log (real_add (real_of_num 1) a)) ∧ real_le low (real_add lo k) ==> real_le low (log x)
  #|thm log_reduce_simple_high = [t : real, b : real, a : real, high : real, x : real, r : real] real_le t (exp b), real_le (real_add a b) high, real_le (real_div x t) r, real_le (real_sub r (float_num F (D1 _0) (D50 _0))) a, real_lt (real_of_num 0) t, real_lt (real_of_num 0) x |- real_le (log x) high
  #|thm log_reduce_simple_low = [low : real, r : real, t : real, x : real] low = real_neg r, real_le (log t) r, real_le (real_inv x) t, real_lt (real_of_num 0) x |- real_le low (log x)

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/log_eval", theory_interface)
}
