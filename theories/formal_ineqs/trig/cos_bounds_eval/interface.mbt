// Checked-in human-readable theory interface for Formal_ineqs/trig/cos_bounds_eval.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/trig/cos_bounds_eval`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/trig/cos_bounds_eval"
  #|
  #|thm cos_high_trivial = [x : real] |- real_le (cos x) (float_num F (D1 _0) (D50 _0))
  #|thm cos_low_trivial = [x : real] |- real_le (float_num T (D1 _0) (D50 _0)) (cos x)
  #|thm bound_high_transformation = |- ∀ c x p1 p2 a b m n r : real, real_le c (real_sub p1 (real_mul x p2)) ==> interval_arith p1 (real_of_num 0, a) ∧ interval_arith b (real_of_num 0, p2) ∧ interval_arith m (real_of_num 0, x) ∧ real_le n (real_mul m b) ∧ real_le (real_sub a n) r ==> real_le c r
  #|thm bound_low_transformation = |- ∀ c x p1 p2 a b m n r : real, real_le (real_sub p1 (real_mul x p2)) c ==> interval_arith a (real_of_num 0, p1) ∧ interval_arith p2 (real_of_num 0, b) ∧ interval_arith x (real_of_num 0, m) ∧ real_le (real_mul m b) n ∧ real_le r (real_sub a n) ==> real_le r c

///|
fn init {
  @theory.register_interface("Formal_ineqs/trig/cos_bounds_eval", theory_interface)
}
