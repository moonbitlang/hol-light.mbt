// Checked-in human-readable theory interface for 100/ceva.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/ceva`.

///|
pub let theory_interface : String =
  #|theory "100/ceva"
  #|
  #|thm BETWEEN_THM = [x : cart(real, '?1), a : cart(real, '?1), b : cart(real, '?1)] |- between x (a, b) <=> (∃ u : real, real_le (real_of_num 0) u ∧ real_le u (real_of_num 1) ∧ x = vector_add (`%` u a) (`%` (real_sub (real_of_num 1) u) b))
  #|thm NORM_CROSS = [a : cart(real, '?1), b : cart(real, '?2), c : cart(real, '?3), d : cart(real, '?4), e : cart(real, '?5), f : cart(real, '?6)] |- real_mul (vector_norm a) (real_mul (vector_norm b) (vector_norm c)) = real_mul (vector_norm d) (real_mul (vector_norm e) (vector_norm f)) <=> real_mul (dot a a) (real_mul (dot b b) (dot c c)) = real_mul (dot d d) (real_mul (dot e e) (dot f f))
  #|thm COLLINEAR = |- ∀ a b c : cart(real, tybit0(`1`)), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, tybit0(`1`))]))) <=> real_mul (real_sub (`$` a 1) (`$` b 1)) (real_sub (`$` b 2) (`$` c 2)) = real_mul (real_sub (`$` a 2) (`$` b 2)) (real_sub (`$` b 1) (`$` c 1))
  #|thm CEVA_WEAK = |- ∀ A B C X Y Z P : cart(real, tybit0(`1`)), ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, tybit0(`1`))]))) ∧ between X (B, C) ∧ between Y (A, C) ∧ between Z (A, B) ∧ between P (A, X) ∧ between P (B, Y) ∧ between P (C, Z) ==> real_mul (distance (B, X)) (real_mul (distance (C, Y)) (distance (A, Z))) = real_mul (distance (X, C)) (real_mul (distance (Y, A)) (distance (Z, B)))
  #|thm CEVA = |- ∀ A B C X Y Z : cart(real, tybit0(`1`)), ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, tybit0(`1`))]))) ∧ between X (B, C) ∧ between Y (C, A) ∧ between Z (A, B) ==> (real_mul (distance (B, X)) (real_mul (distance (C, Y)) (distance (A, Z))) = real_mul (distance (X, C)) (real_mul (distance (Y, A)) (distance (Z, B))) <=> (∃ P : cart(real, tybit0(`1`)), between P (A, X) ∧ between P (B, Y) ∧ between P (C, Z)))
  #|thm BETWEEN_SYM = |- ∀ u v w : cart(real, '?1), between v (u, w) <=> between v (w, u)
  #|thm BETWEEN_METRICAL = |- ∀ u v w : cart(real, 'N), between v (u, w) <=> real_add (distance (u, v)) (distance (v, w)) = distance (u, w)

///|
fn init {
  @theory.register_interface("100/ceva", theory_interface)
}
