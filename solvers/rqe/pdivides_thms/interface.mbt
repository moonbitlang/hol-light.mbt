// Checked-in human-readable theory interface for Rqe/pdivides_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/pdivides_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/pdivides_thms"
  #|
  #|thm neg_odd_lem = [x : '?1] |- ∀ a : real, ∀ n : num, ∀ p c q d : '?1 -> real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x) ==> ODD n ==> real_mul (real_pow (real_neg a) n) (p x) = real_add (real_mul (real_neg (c x)) (q x)) (real_neg (d x))
  #|thm mul_odd_lem = [x : '?1] |- ∀ a : real, ∀ n : num, ∀ p c q d : '?1 -> real, real_mul (real_pow a n) (p x) = real_add (real_mul (c x) (q x)) (d x) ==> ODD n ==> real_mul (real_mul a (real_pow a n)) (p x) = real_add (real_mul (real_mul a (c x)) (q x)) (real_mul a (d x))

///|
fn init {
  @theory.register_interface("Rqe/pdivides_thms", theory_interface)
}
