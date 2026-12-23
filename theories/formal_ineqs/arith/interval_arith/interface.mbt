// Checked-in human-readable theory interface for Formal_ineqs/arith/interval_arith.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/interval_arith`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/interval_arith"
  #|
  #|const interval_arith : real -> prod(real, real) -> bool
  #|const bounded_on : ('?1 -> real) -> ('?1 -> bool) -> prod(real, real) -> bool
  #|const bounded_on_int : (real -> real) -> prod(real, real) -> prod(real, real) -> bool
  #|const iabs : prod(real, real) -> real
  #|const interval_not_zero : prod(real, real) -> bool
  #|const interval_pos : prod(real, '?1) -> bool
  #|const interval_neg : prod('?1, real) -> bool
  #|const interval_gt : real -> prod(real, '?1) -> bool
  #|
  #|def interval_arith = (λ _v1 : real, λ _v2 : prod(real, real), real_le (FST _v2) _v1 ∧ real_le _v1 (SND _v2))
  #|def bounded_on['?1] = (λ _v1 : '?1 -> real, λ _v2 : '?1 -> bool, λ _v3 : prod(real, real), ∀ x : '?1, IN x _v2 ==> interval_arith (_v1 x) _v3)
  #|def bounded_on_int = (λ _v1 : real -> real, λ _v2 _v3 : prod(real, real), ∀ x : real, interval_arith x _v2 ==> interval_arith (_v1 x) _v3)
  #|def iabs = (λ _v1 : prod(real, real), real_max (SND _v1) (real_neg (FST _v1)))
  #|def interval_not_zero = (λ _v1 : prod(real, real), real_lt (real_of_num 0) (FST _v1) ∨ real_lt (SND _v1) (real_of_num 0))
  #|def interval_pos['?1] = (λ _v1 : prod(real, '?1), real_lt (real_of_num 0) (FST _v1))
  #|def interval_neg['?1] = (λ _v1 : prod('?1, real), real_lt (SND _v1) (real_of_num 0))
  #|def interval_gt['?1] = (λ _v1 : real, λ _v2 : prod(real, '?1), real_lt _v1 (FST _v2))
  #|
  #|thm interval_arith = |- ∀ lo x hi : real, interval_arith x (lo, hi) <=> real_le lo x ∧ real_le x hi
  #|thm bounded_on = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> real, ∀ f_bounds : prod(real, real), bounded_on f s f_bounds <=> (∀ x : '?1, IN x s ==> interval_arith (f x) f_bounds)
  #|thm bounded_on_int = |- ∀ int : prod(real, real), ∀ f : real -> real, ∀ f_bounds : prod(real, real), bounded_on_int f int f_bounds <=> (∀ x : real, interval_arith x int ==> interval_arith (f x) f_bounds)
  #|thm iabs = |- ∀ x_hi x_lo : real, iabs (x_lo, x_hi) = real_max x_hi (real_neg x_lo)
  #|thm interval_not_zero = |- ∀ lo hi : real, interval_not_zero (lo, hi) <=> real_lt (real_of_num 0) lo ∨ real_lt hi (real_of_num 0)
  #|thm interval_pos = |- ∀ hi : '?1, ∀ lo : real, interval_pos (lo, hi) <=> real_lt (real_of_num 0) lo
  #|thm interval_neg = |- ∀ lo : '?1, ∀ hi : real, interval_neg (lo, hi) <=> real_lt hi (real_of_num 0)
  #|thm interval_gt = |- ∀ hi : '?1, ∀ f lo : real, interval_gt f (lo, hi) <=> real_lt f lo
  #|thm CONST_INTERVAL = |- ∀ x : real, interval_arith x (x, x)
  #|thm APPROX_INTERVAL = |- ∀ lo hi x a b : real, (real_le a lo ∧ real_le hi b) ∧ interval_arith x (lo, hi) ==> interval_arith x (a, b)
  #|thm INTERVAL_NEG = |- ∀ x b a : real, interval_arith x (a, b) ==> interval_arith (real_neg x) (real_neg b, real_neg a)
  #|thm INTERVAL_NEG_EQ = |- ∀ x a b : real, interval_arith (real_neg x) (real_neg b, real_neg a) <=> interval_arith x (a, b)
  #|
  #|state pair_def interval_arith
  #|state pair_def bounded_on
  #|state pair_def bounded_on_int
  #|state pair_def iabs
  #|state pair_def interval_not_zero
  #|state pair_def interval_pos
  #|state pair_def interval_neg
  #|state pair_def interval_gt

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/interval_arith", theory_interface)
}
