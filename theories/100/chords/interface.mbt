// Checked-in human-readable theory interface for 100/chords.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/chords`.

///|
pub let theory_interface : String =
  #|theory "100/chords"
  #|
  #|const length : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))) -> real
  #|
  #|def length = (λ _v1 : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))), vector_norm (vector_sub (SND _v1) (FST _v1)))
  #|
  #|thm BETWEEN_THM = [x : cart(real, '?1), a : cart(real, '?1), b : cart(real, '?1)] |- between x (a, b) <=> (∃ u : real, real_le (real_of_num 0) u ∧ real_le u (real_of_num 1) ∧ x = vector_add (`%` u a) (`%` (real_sub (real_of_num 1) u) b))
  #|thm length = |- ∀ B A : cart(real, tybit0(`1`)), length (A, B) = vector_norm (vector_sub B A)
  #|thm lemma = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> (real_pow x 2 = real_pow y 2 <=> x = y)
  #|thm NORM_CROSS = [a : cart(real, '?1), b : cart(real, '?2), c : cart(real, '?3), d : cart(real, '?4)] |- real_mul (vector_norm a) (vector_norm b) = real_mul (vector_norm c) (vector_norm d) <=> real_mul (dot a a) (dot b b) = real_mul (dot c c) (dot d d)
  #|thm SEGMENT_CHORDS = |- ∀ centre : cart(real, tybit0(`1`)), ∀ radius : real, ∀ q r s t b : cart(real, tybit0(`1`)), between b (q, r) ∧ between b (s, t) ∧ length (q, centre) = radius ∧ length (r, centre) = radius ∧ length (s, centre) = radius ∧ length (t, centre) = radius ==> real_mul (length (q, b)) (length (b, r)) = real_mul (length (s, b)) (length (b, t))
  #|
  #|state pair_def length

///|
fn init {
  @theory.register_interface("100/chords", theory_interface)
}
