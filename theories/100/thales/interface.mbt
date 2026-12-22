// Checked-in human-readable theory interface for 100/thales.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/thales`.

///|
pub let theory_interface : String =
  #|theory "100/thales"
  #|
  #|const length : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))) -> real
  #|const is_midpoint : cart(real, tybit0(`1`)) -> prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))) -> bool
  #|
  #|def length = (λ _v1 : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))), vector_norm (vector_sub (SND _v1) (FST _v1)))
  #|def is_midpoint = (λ _v1 : cart(real, tybit0(`1`)), λ _v2 : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))), _v1 = `%` (real_div (real_of_num 1) (real_of_num 2)) (vector_add (FST _v2) (SND _v2)))
  #|
  #|thm BETWEEN_THM = [x : cart(real, '?1), a : cart(real, '?1), b : cart(real, '?1)] |- between x (a, b) <=> (∃ u : real, real_le (real_of_num 0) u ∧ real_le u (real_of_num 1) ∧ x = vector_add (`%` u a) (`%` (real_sub (real_of_num 1) u) b))
  #|thm length_def = |- ∀ B A : cart(real, tybit0(`1`)), length (A, B) = vector_norm (vector_sub B A)
  #|thm is_midpoint = |- ∀ m a b : cart(real, tybit0(`1`)), is_midpoint m (a, b) <=> m = `%` (real_div (real_of_num 1) (real_of_num 2)) (vector_add a b)
  #|thm `THALES#v1` = |- ∀ centre : cart(real, tybit0(`1`)), ∀ radius : real, ∀ a b c : cart(real, tybit0(`1`)), length (a, centre) = radius ∧ length (b, centre) = radius ∧ length (c, centre) = radius ∧ is_midpoint centre (a, b) ==> orthogonal (vector_sub c a) (vector_sub c b)
  #|thm MIDPOINT = |- ∀ m a b : cart(real, tybit0(`1`)), between m (a, b) ∧ length (a, m) = length (b, m) ==> is_midpoint m (a, b)
  #|thm THALES = |- ∀ centre : cart(real, tybit0(`1`)), ∀ radius : real, ∀ a b c : cart(real, tybit0(`1`)), length (a, centre) = radius ∧ length (b, centre) = radius ∧ length (c, centre) = radius ∧ between centre (a, b) ==> orthogonal (vector_sub c a) (vector_sub c b)
  #|
  #|state pair_def length_def
  #|state pair_def is_midpoint

///|
fn init {
  @theory.register_interface("100/thales", theory_interface)
}
