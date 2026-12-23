// Checked-in human-readable theory interface for 100/cosine.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/cosine`.

///|
pub let theory_interface : String =
  #|theory "100/cosine"
  #|
  #|const vangle : cart(real, '?1) -> cart(real, '?1) -> real
  #|const angle : prod(cart(real, '?1), prod(cart(real, '?1), cart(real, '?1))) -> real
  #|
  #|def vangle['?1] = (λ _v1 _v2 : cart(real, '?1), COND (_v1 = vec['?1] 0 ∨ _v2 = vec['?1] 0) (real_div pi (real_of_num 2)) (acs (real_div (dot _v1 _v2) (real_mul (vector_norm _v1) (vector_norm _v2)))))
  #|def angle['?1] = (λ _v1 : prod(cart(real, '?1), prod(cart(real, '?1), cart(real, '?1))), vangle (vector_sub (FST _v1) (FST (SND _v1))) (vector_sub (SND (SND _v1)) (FST (SND _v1))))
  #|
  #|thm vangle = |- ∀ x y : cart(real, '?1), vangle x y = COND (x = vec['?1] 0 ∨ y = vec['?1] 0) (real_div pi (real_of_num 2)) (acs (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y))))
  #|thm angle = |- ∀ a c b : cart(real, '?1), angle (a, b, c) = vangle (vector_sub a b) (vector_sub c b)
  #|thm VANGLE = |- ∀ x y : cart(real, 'N), dot x y = real_mul (vector_norm x) (real_mul (vector_norm y) (cos (vangle x y)))
  #|thm VANGLE_RANGE = |- ∀ x y : cart(real, 'N), real_le (real_of_num 0) (vangle x y) ∧ real_le (vangle x y) pi
  #|thm ORTHOGONAL_VANGLE = |- ∀ x y : cart(real, 'N), orthogonal x y <=> vangle x y = real_div pi (real_of_num 2)
  #|thm VANGLE_EQ_PI = |- ∀ x y : cart(real, 'N), vangle x y = pi ==> vector_add (`%` (vector_norm x) y) (`%` (vector_norm y) x) = vec['N] 0
  #|thm ANGLE_EQ_PI = |- ∀ A B C : cart(real, 'N), angle (A, B, C) = pi ==> distance (A, C) = real_add (distance (A, B)) (distance (B, C))
  #|thm SIN_ANGLE_POS = |- ∀ A B C : cart(real, '?1), real_le (real_of_num 0) (sin (angle (A, B, C)))
  #|thm ANGLE = |- ∀ A B C : cart(real, '?1), dot (vector_sub A C) (vector_sub B C) = real_mul (distance (A, C)) (real_mul (distance (B, C)) (cos (angle (A, C, B))))
  #|thm ANGLE_REFL = |- ∀ A B : cart(real, '?1), angle (A, A, B) = real_div pi (real_of_num 2) ∧ angle (B, A, A) = real_div pi (real_of_num 2)
  #|thm ANGLE_REFL_MID = |- ∀ A B : cart(real, '?1), ¬(A = B) ==> angle (A, B, A) = real_of_num 0
  #|thm ANGLE_SYM = |- ∀ A B C : cart(real, '?1), angle (A, B, C) = angle (C, B, A)
  #|thm ANGLE_RANGE = |- ∀ A B C : cart(real, '?1), real_le (real_of_num 0) (angle (A, B, C)) ∧ real_le (angle (A, B, C)) pi
  #|thm LAW_OF_COSINES = |- ∀ A B C : cart(real, 'N), real_pow (distance (B, C)) 2 = real_add (real_pow (distance (A, B)) 2) (real_sub (real_pow (distance (A, C)) 2) (real_mul (real_of_num 2) (real_mul (distance (A, B)) (real_mul (distance (A, C)) (cos (angle (B, A, C)))))))
  #|thm LAW_OF_SINES = |- ∀ A B C : cart(real, 'N), real_mul (sin (angle (A, B, C))) (distance (B, C)) = real_mul (sin (angle (B, A, C))) (distance (A, C))
  #|thm TRIANGLE_ANGLE_SUM_LEMMA = |- ∀ A B C : cart(real, 'N), ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ==> cos (real_add (angle (B, A, C)) (real_add (angle (A, B, C)) (angle (B, C, A)))) = real_neg (real_of_num 1)
  #|thm COS_MINUS1_LEMMA = |- ∀ x : real, cos x = real_neg (real_of_num 1) ∧ real_le (real_of_num 0) x ∧ real_lt x (real_mul (real_of_num 3) pi) ==> x = pi
  #|thm TRIANGLE_ANGLE_SUM = |- ∀ A B C : cart(real, 'N), ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ==> real_add (angle (B, A, C)) (real_add (angle (A, B, C)) (angle (B, C, A))) = pi
  #|
  #|state pair_def vangle
  #|state pair_def angle

///|
fn init {
  @theory.register_interface("100/cosine", theory_interface)
}
