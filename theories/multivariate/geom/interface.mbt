// Checked-in human-readable theory interface for Multivariate/geom.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/geom`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/geom"
  #|
  #|const vector_angle : cart(real, '?1) -> cart(real, '?1) -> real
  #|const angle : prod(cart(real, '?1), prod(cart(real, '?1), cart(real, '?1))) -> real
  #|
  #|def vector_angle['?1] = (λ _v1 _v2 : cart(real, '?1), COND (_v1 = vec['?1] 0 ∨ _v2 = vec['?1] 0) (real_div pi (real_of_num 2)) (acs (real_div (dot _v1 _v2) (real_mul (vector_norm _v1) (vector_norm _v2)))))
  #|def angle['?1] = (λ _v1 : prod(cart(real, '?1), prod(cart(real, '?1), cart(real, '?1))), vector_angle (vector_sub (FST _v1) (FST (SND _v1))) (vector_sub (SND (SND _v1)) (FST (SND _v1))))
  #|
  #|thm PYTHAGORAS = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> real_pow (vector_norm (vector_sub C A)) 2 = real_add (real_pow (vector_norm (vector_sub B A)) 2) (real_pow (vector_norm (vector_sub C B)) 2)
  #|thm vector_angle = |- ∀ x y : cart(real, '?1), vector_angle x y = COND (x = vec['?1] 0 ∨ y = vec['?1] 0) (real_div pi (real_of_num 2)) (acs (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y))))
  #|thm VECTOR_ANGLE_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ x y : cart(real, '?1), linear f ∧ (∀ x : cart(real, '?1), vector_norm (f x) = vector_norm x) ==> vector_angle (f x) (f y) = vector_angle x y
  #|thm VECTOR_ANGLE_ORTHOGONAL_TRANSFORMATION = |- ∀ f : cart(real, 'N) -> cart(real, 'N), ∀ x y : cart(real, 'N), orthogonal_transformation f ==> vector_angle (f x) (f y) = vector_angle x y
  #|thm VECTOR_ANGLE_REFL = |- ∀ x : cart(real, '?1), vector_angle x x = COND (x = vec['?1] 0) (real_div pi (real_of_num 2)) (real_of_num 0)
  #|thm VECTOR_ANGLE_SYM = |- ∀ x y : cart(real, '?1), vector_angle x y = vector_angle y x
  #|thm VECTOR_ANGLE_LMUL = |- ∀ a : real, ∀ x y : cart(real, 'N), vector_angle (`%` a x) y = COND (a = real_of_num 0) (real_div pi (real_of_num 2)) (COND (real_le (real_of_num 0) a) (vector_angle x y) (real_sub pi (vector_angle x y)))
  #|thm VECTOR_ANGLE_RMUL = |- ∀ a : real, ∀ x y : cart(real, 'N), vector_angle x (`%` a y) = COND (a = real_of_num 0) (real_div pi (real_of_num 2)) (COND (real_le (real_of_num 0) a) (vector_angle x y) (real_sub pi (vector_angle x y)))
  #|thm VECTOR_ANGLE_LNEG = |- ∀ x y : cart(real, '?1), vector_angle (vector_neg x) y = real_sub pi (vector_angle x y)
  #|thm VECTOR_ANGLE_RNEG = |- ∀ x y : cart(real, '?1), vector_angle x (vector_neg y) = real_sub pi (vector_angle x y)
  #|thm VECTOR_ANGLE_NEG2 = |- ∀ x y : cart(real, '?1), vector_angle (vector_neg x) (vector_neg y) = vector_angle x y
  #|thm SIN_VECTOR_ANGLE_LMUL = |- ∀ a : real, ∀ x y : cart(real, 'N), sin (vector_angle (`%` a x) y) = COND (a = real_of_num 0) (real_of_num 1) (sin (vector_angle x y))
  #|thm SIN_VECTOR_ANGLE_RMUL = |- ∀ a : real, ∀ x y : cart(real, 'N), sin (vector_angle x (`%` a y)) = COND (a = real_of_num 0) (real_of_num 1) (sin (vector_angle x y))
  #|thm VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), dot x y = real_mul (vector_norm x) (real_mul (vector_norm y) (cos (vector_angle x y)))
  #|thm VECTOR_ANGLE_RANGE = |- ∀ x y : cart(real, 'N), real_le (real_of_num 0) (vector_angle x y) ∧ real_le (vector_angle x y) pi
  #|thm ORTHOGONAL_VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), orthogonal x y <=> vector_angle x y = real_div pi (real_of_num 2)
  #|thm VECTOR_ANGLE_EQ_0 = |- ∀ x y : cart(real, 'N), vector_angle x y = real_of_num 0 <=> ¬(x = vec['N] 0) ∧ ¬(y = vec['N] 0) ∧ `%` (vector_norm x) y = `%` (vector_norm y) x
  #|thm VECTOR_ANGLE_EQ_PI = |- ∀ x y : cart(real, 'N), vector_angle x y = pi <=> ¬(x = vec['N] 0) ∧ ¬(y = vec['N] 0) ∧ vector_add (`%` (vector_norm x) y) (`%` (vector_norm y) x) = vec['N] 0
  #|thm VECTOR_ANGLE_EQ_0_DIST = |- ∀ x y : cart(real, 'N), vector_angle x y = real_of_num 0 <=> ¬(x = vec['N] 0) ∧ ¬(y = vec['N] 0) ∧ vector_norm (vector_add x y) = real_add (vector_norm x) (vector_norm y)
  #|thm VECTOR_ANGLE_EQ_PI_DIST = |- ∀ x y : cart(real, 'N), vector_angle x y = pi <=> ¬(x = vec['N] 0) ∧ ¬(y = vec['N] 0) ∧ vector_norm (vector_sub x y) = real_add (vector_norm x) (vector_norm y)
  #|thm SIN_VECTOR_ANGLE_POS = |- ∀ v w : cart(real, '?1), real_le (real_of_num 0) (sin (vector_angle v w))
  #|thm SIN_VECTOR_ANGLE_EQ_0 = |- ∀ x y : cart(real, '?1), sin (vector_angle x y) = real_of_num 0 <=> vector_angle x y = real_of_num 0 ∨ vector_angle x y = pi
  #|thm ASN_SIN_VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), asn (sin (vector_angle x y)) = COND (real_le (vector_angle x y) (real_div pi (real_of_num 2))) (vector_angle x y) (real_sub pi (vector_angle x y))
  #|thm SIN_VECTOR_ANGLE_EQ = |- ∀ x y : cart(real, '?1), ∀ w z : cart(real, '?2), sin (vector_angle x y) = sin (vector_angle w z) <=> vector_angle x y = vector_angle w z ∨ vector_angle x y = real_sub pi (vector_angle w z)
  #|thm CONTINUOUS_WITHIN_CX_VECTOR_ANGLE_COMPOSE = |- ∀ f g : cart(real, 'M) -> cart(real, 'N), ∀ x : cart(real, 'M), ∀ s : cart(real, 'M) -> bool, ¬(f x = vec['N] 0) ∧ ¬(g x = vec['N] 0) ∧ continuous f (within (at x) s) ∧ continuous g (within (at x) s) ==> continuous (λ x : cart(real, 'M), Cx (vector_angle (f x) (g x))) (within (at x) s)
  #|thm CONTINUOUS_AT_CX_VECTOR_ANGLE = |- ∀ c x : cart(real, 'N), ¬(x = vec['N] 0) ==> continuous (o Cx (vector_angle c)) (at x)
  #|thm CONTINUOUS_WITHIN_CX_VECTOR_ANGLE = |- ∀ c x : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, ¬(x = vec['N] 0) ==> continuous (o Cx (vector_angle c)) (within (at x) s)
  #|thm REAL_CONTINUOUS_AT_VECTOR_ANGLE = |- ∀ c x : cart(real, 'N), ¬(x = vec['N] 0) ==> real_continuous (vector_angle c) (at x)
  #|thm REAL_CONTINUOUS_WITHIN_VECTOR_ANGLE = |- ∀ c : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), ¬(x = vec['N] 0) ==> real_continuous (vector_angle c) (within (at x) s)
  #|thm CONTINUOUS_ON_CX_VECTOR_ANGLE = [c : cart(real, '?1)] |- ∀ s : cart(real, '?1) -> bool, ¬IN (vec['?1] 0) s ==> continuous_on (o Cx (vector_angle c)) s
  #|thm VECTOR_ANGLE_EQ = |- ∀ u v : cart(real, '?1), ∀ x y : cart(real, '?2), ¬(u = vec['?1] 0) ∧ ¬(v = vec['?1] 0) ∧ ¬(x = vec['?2] 0) ∧ ¬(y = vec['?2] 0) ==> (vector_angle u v = vector_angle x y <=> real_mul (dot x y) (real_mul (vector_norm u) (vector_norm v)) = real_mul (dot u v) (real_mul (vector_norm x) (vector_norm y)))
  #|thm COS_VECTOR_ANGLE_EQ = |- ∀ u v : cart(real, '?1), ∀ x y : cart(real, '?2), cos (vector_angle u v) = cos (vector_angle x y) <=> vector_angle u v = vector_angle x y
  #|thm COLLINEAR_VECTOR_ANGLE = |- ∀ x y : cart(real, '?1), ¬(x = vec['?1] 0) ∧ ¬(y = vec['?1] 0) ==> (collinear (INSERT (vec['?1] 0) (INSERT x (INSERT y EMPTY[cart(real, '?1)]))) <=> vector_angle x y = real_of_num 0 ∨ vector_angle x y = pi)
  #|thm COLLINEAR_SIN_VECTOR_ANGLE = |- ∀ x y : cart(real, '?1), ¬(x = vec['?1] 0) ∧ ¬(y = vec['?1] 0) ==> (collinear (INSERT (vec['?1] 0) (INSERT x (INSERT y EMPTY[cart(real, '?1)]))) <=> sin (vector_angle x y) = real_of_num 0)
  #|thm COLLINEAR_SIN_VECTOR_ANGLE_IMP = |- ∀ x y : cart(real, '?1), sin (vector_angle x y) = real_of_num 0 ==> ¬(x = vec['?1] 0) ∧ ¬(y = vec['?1] 0) ∧ collinear (INSERT (vec['?1] 0) (INSERT x (INSERT y EMPTY[cart(real, '?1)])))
  #|thm VECTOR_ANGLE_EQ_0_RIGHT = |- ∀ x y z : cart(real, 'N), vector_angle x y = real_of_num 0 ==> vector_angle x z = vector_angle y z
  #|thm VECTOR_ANGLE_EQ_0_LEFT = |- ∀ x y z : cart(real, 'N), vector_angle x y = real_of_num 0 ==> vector_angle z x = vector_angle z y
  #|thm VECTOR_ANGLE_EQ_PI_RIGHT = |- ∀ x y z : cart(real, 'N), vector_angle x y = pi ==> vector_angle x z = real_sub pi (vector_angle y z)
  #|thm VECTOR_ANGLE_EQ_PI_LEFT = |- ∀ x y z : cart(real, 'N), vector_angle x y = pi ==> vector_angle z x = real_sub pi (vector_angle z y)
  #|thm COS_VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), cos (vector_angle x y) = COND (x = vec['N] 0 ∨ y = vec['N] 0) (real_of_num 0) (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y)))
  #|thm SIN_VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), sin (vector_angle x y) = COND (x = vec['N] 0 ∨ y = vec['N] 0) (real_of_num 1) (sqrt (real_sub (real_of_num 1) (real_pow (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y))) 2)))
  #|thm SIN_SQUARED_VECTOR_ANGLE = |- ∀ x y : cart(real, 'N), real_pow (sin (vector_angle x y)) 2 = COND (x = vec['N] 0 ∨ y = vec['N] 0) (real_of_num 1) (real_sub (real_of_num 1) (real_pow (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y))) 2))
  #|thm VECTOR_ANGLE_COMPLEX_LMUL = [x : cart(real, tybit0(`1`)), y : cart(real, tybit0(`1`))] |- ∀ a : cart(real, tybit0(`1`)), ¬(a = Cx (real_of_num 0)) ==> vector_angle (complex_mul a x) (complex_mul a y) = vector_angle x y
  #|thm VECTOR_ANGLE_1 = |- ∀ x : cart(real, tybit0(`1`)), vector_angle x (Cx (real_of_num 1)) = acs (real_div (Re x) (vector_norm x))
  #|thm ARG_EQ_VECTOR_ANGLE_1 = |- ∀ z : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ∧ real_le (real_of_num 0) (Im z) ==> Arg z = vector_angle z (Cx (real_of_num 1))
  #|thm VECTOR_ANGLE_ARG = |- ∀ w z : cart(real, tybit0(`1`)), ¬(w = Cx (real_of_num 0)) ∧ ¬(z = Cx (real_of_num 0)) ==> vector_angle w z = COND (real_le (real_of_num 0) (Im (complex_div z w))) (Arg (complex_div z w)) (real_sub (real_mul (real_of_num 2) pi) (Arg (complex_div z w)))
  #|thm VECTOR_ANGLE_PRESERVING_EQ_SIMILARITY = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'N), vector_angle (f x) (f y) = vector_angle x y) <=> (∃ c : real, ∃ g : cart(real, 'N) -> cart(real, 'N), ¬(c = real_of_num 0) ∧ orthogonal_transformation g ∧ f = (λ z : cart(real, 'N), `%` c (g z)))
  #|thm VECTOR_ANGLE_PRESERVING_EQ_SIMILARITY_ALT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'N), vector_angle (f x) (f y) = vector_angle x y) <=> (∃ c : real, ∃ g : cart(real, 'N) -> cart(real, 'N), real_lt (real_of_num 0) c ∧ orthogonal_transformation g ∧ f = (λ z : cart(real, 'N), `%` c (g z)))
  #|thm angle = |- ∀ a c b : cart(real, '?1), angle (a, b, c) = vector_angle (vector_sub a b) (vector_sub c b)
  #|thm ANGLE_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ a b c : cart(real, '?1), linear f ∧ (∀ x : cart(real, '?1), vector_norm (f x) = vector_norm x) ==> angle (f a, f b, f c) = angle (a, b, c)
  #|thm ANGLE_TRANSLATION_EQ = |- ∀ a b c d : cart(real, '?1), angle (vector_add a b, vector_add a c, vector_add a d) = angle (b, c, d)
  #|thm VECTOR_ANGLE_ANGLE = [x : cart(real, '?1), y : cart(real, '?1)] |- vector_angle x y = angle (x, vec['?1] 0, y)
  #|thm ANGLE_EQ_PI_DIST = |- ∀ A B C : cart(real, 'N), angle (A, B, C) = pi <=> ¬(A = B) ∧ ¬(C = B) ∧ distance (A, C) = real_add (distance (A, B)) (distance (B, C))
  #|thm SIN_ANGLE_POS = |- ∀ A B C : cart(real, '?1), real_le (real_of_num 0) (sin (angle (A, B, C)))
  #|thm ANGLE = |- ∀ A B C : cart(real, '?1), dot (vector_sub A C) (vector_sub B C) = real_mul (distance (A, C)) (real_mul (distance (B, C)) (cos (angle (A, C, B))))
  #|thm ANGLE_REFL = |- ∀ A B : cart(real, '?1), angle (A, A, B) = real_div pi (real_of_num 2) ∧ angle (B, A, A) = real_div pi (real_of_num 2)
  #|thm ANGLE_REFL_MID = |- ∀ A B : cart(real, '?1), ¬(A = B) ==> angle (A, B, A) = real_of_num 0
  #|thm ANGLE_SYM = |- ∀ A B C : cart(real, '?1), angle (A, B, C) = angle (C, B, A)
  #|thm ANGLE_RANGE = |- ∀ A B C : cart(real, '?1), real_le (real_of_num 0) (angle (A, B, C)) ∧ real_le (angle (A, B, C)) pi
  #|thm COS_ANGLE_EQ = |- ∀ a b c : cart(real, '?1), ∀ a' b' c' : cart(real, '?2), cos (angle (a, b, c)) = cos (angle (a', b', c')) <=> angle (a, b, c) = angle (a', b', c')
  #|thm ANGLE_EQ = |- ∀ a b c : cart(real, '?1), ∀ a' b' c' : cart(real, '?2), ¬(a = b) ∧ ¬(c = b) ∧ ¬(a' = b') ∧ ¬(c' = b') ==> (angle (a, b, c) = angle (a', b', c') <=> real_mul (dot (vector_sub a' b') (vector_sub c' b')) (real_mul (vector_norm (vector_sub a b)) (vector_norm (vector_sub c b))) = real_mul (dot (vector_sub a b) (vector_sub c b)) (real_mul (vector_norm (vector_sub a' b')) (vector_norm (vector_sub c' b'))))
  #|thm SIN_ANGLE_EQ_0 = |- ∀ A B C : cart(real, '?1), sin (angle (A, B, C)) = real_of_num 0 <=> angle (A, B, C) = real_of_num 0 ∨ angle (A, B, C) = pi
  #|thm SIN_ANGLE_EQ = |- ∀ A B C : cart(real, '?1), ∀ A' B' C' : cart(real, '?2), sin (angle (A, B, C)) = sin (angle (A', B', C')) <=> angle (A, B, C) = angle (A', B', C') ∨ angle (A, B, C) = real_sub pi (angle (A', B', C'))
  #|thm COLLINEAR_ANGLE = |- ∀ A B C : cart(real, '?1), ¬(A = B) ∧ ¬(B = C) ==> (collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, '?1)]))) <=> angle (A, B, C) = real_of_num 0 ∨ angle (A, B, C) = pi)
  #|thm COLLINEAR_SIN_ANGLE = |- ∀ A B C : cart(real, '?1), ¬(A = B) ∧ ¬(B = C) ==> (collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, '?1)]))) <=> sin (angle (A, B, C)) = real_of_num 0)
  #|thm COLLINEAR_SIN_ANGLE_IMP = |- ∀ A B C : cart(real, '?1), sin (angle (A, B, C)) = real_of_num 0 ==> ¬(A = B) ∧ ¬(B = C) ∧ collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, '?1)])))
  #|thm ANGLE_EQ_0_RIGHT = [D : cart(real, '?1)] |- ∀ A B C : cart(real, '?1), angle (A, B, C) = real_of_num 0 ==> angle (A, B, D) = angle (C, B, D)
  #|thm ANGLE_EQ_0_LEFT = [D : cart(real, '?1)] |- ∀ A B C : cart(real, '?1), angle (A, B, C) = real_of_num 0 ==> angle (D, B, A) = angle (D, B, C)
  #|thm ANGLE_EQ_PI_RIGHT = [D : cart(real, '?1)] |- ∀ A B C : cart(real, '?1), angle (A, B, C) = pi ==> angle (D, B, A) = real_sub pi (angle (D, B, C))
  #|thm ANGLE_EQ_PI_LEFT = [D : cart(real, '?1)] |- ∀ A B C : cart(real, '?1), angle (A, B, C) = pi ==> angle (A, B, D) = real_sub pi (angle (C, B, D))
  #|thm COS_ANGLE = |- ∀ a b c : cart(real, '?1), cos (angle (a, b, c)) = COND (a = b ∨ c = b) (real_of_num 0) (real_div (dot (vector_sub a b) (vector_sub c b)) (real_mul (vector_norm (vector_sub a b)) (vector_norm (vector_sub c b))))
  #|thm SIN_ANGLE = |- ∀ a b c : cart(real, '?1), sin (angle (a, b, c)) = COND (a = b ∨ c = b) (real_of_num 1) (sqrt (real_sub (real_of_num 1) (real_pow (real_div (dot (vector_sub a b) (vector_sub c b)) (real_mul (vector_norm (vector_sub a b)) (vector_norm (vector_sub c b)))) 2)))
  #|thm SIN_SQUARED_ANGLE = |- ∀ a b c : cart(real, '?1), real_pow (sin (angle (a, b, c))) 2 = COND (a = b ∨ c = b) (real_of_num 1) (real_sub (real_of_num 1) (real_pow (real_div (dot (vector_sub a b) (vector_sub c b)) (real_mul (vector_norm (vector_sub a b)) (vector_norm (vector_sub c b)))) 2))
  #|thm COS_ADJACENT_HYPOTENUSE = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> real_mul (distance (A, C)) (cos (angle (B, A, C))) = distance (A, B)
  #|thm COS_ADJACENT_OVER_HYPOTENUSE = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> cos (angle (B, A, C)) = real_div (distance (A, B)) (distance (A, C))
  #|thm SIN_OPPOSITE_HYPOTENUSE = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> real_mul (distance (A, C)) (sin (angle (B, A, C))) = distance (C, B)
  #|thm SIN_OPPOSITE_OVER_HYPOTENUSE = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ∧ ¬(A = C) ==> sin (angle (B, A, C)) = real_div (distance (C, B)) (distance (A, C))
  #|thm TAN_OPPOSITE_ADJACENT = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ∧ ¬(A = B) ==> real_mul (distance (A, B)) (tan (angle (B, A, C))) = distance (C, B)
  #|thm TAN_OPPOSITE_OVER_ADJACENT = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> tan (angle (B, A, C)) = real_div (distance (C, B)) (distance (A, B))
  #|thm LAW_OF_COSINES = |- ∀ A B C : cart(real, 'N), real_pow (distance (B, C)) 2 = real_sub (real_add (real_pow (distance (A, B)) 2) (real_pow (distance (A, C)) 2)) (real_mul (real_of_num 2) (real_mul (distance (A, B)) (real_mul (distance (A, C)) (cos (angle (B, A, C))))))
  #|thm LAW_OF_SINES = |- ∀ A B C : cart(real, 'N), real_mul (sin (angle (A, B, C))) (distance (B, C)) = real_mul (sin (angle (B, A, C))) (distance (A, C))
  #|thm TRIANGLE_ANGLE_SUM_LEMMA = |- ∀ A B C : cart(real, 'N), ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ==> cos (real_add (angle (B, A, C)) (real_add (angle (A, B, C)) (angle (B, C, A)))) = real_neg (real_of_num 1)
  #|thm COS_MINUS1_LEMMA = |- ∀ x : real, cos x = real_neg (real_of_num 1) ∧ real_le (real_of_num 0) x ∧ real_lt x (real_mul (real_of_num 3) pi) ==> x = pi
  #|thm TRIANGLE_ANGLE_SUM = |- ∀ A B C : cart(real, 'N), ¬(A = B ∧ B = C ∧ A = C) ==> real_add (angle (B, A, C)) (real_add (angle (A, B, C)) (angle (B, C, A))) = pi
  #|thm ANGLE_EQ_PI_OTHERS = |- ∀ A B C : cart(real, 'N), angle (A, B, C) = pi ==> angle (B, C, A) = real_of_num 0 ∧ angle (A, C, B) = real_of_num 0 ∧ angle (B, A, C) = real_of_num 0 ∧ angle (C, A, B) = real_of_num 0
  #|thm ANGLE_EQ_0_DIST = |- ∀ A B C : cart(real, 'N), angle (A, B, C) = real_of_num 0 <=> ¬(A = B) ∧ ¬(C = B) ∧ (distance (A, B) = real_add (distance (A, C)) (distance (C, B)) ∨ distance (B, C) = real_add (distance (A, C)) (distance (A, B)))
  #|thm ANGLE_EQ_0_DIST_ABS = |- ∀ A B C : cart(real, 'N), angle (A, B, C) = real_of_num 0 <=> ¬(A = B) ∧ ¬(C = B) ∧ distance (A, C) = real_abs (real_sub (distance (A, B)) (distance (C, B)))
  #|thm CONGRUENT_TRIANGLES_SSS = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ==> angle (A, B, C) = angle (A', B', C')
  #|thm CONGRUENT_TRIANGLES_SAS = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), distance (A, B) = distance (A', B') ∧ angle (A, B, C) = angle (A', B', C') ∧ distance (B, C) = distance (B', C') ==> distance (A, C) = distance (A', C')
  #|thm CONGRUENT_TRIANGLES_AAS = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ distance (A, B) = distance (A', B') ∧ ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, 'M)]))) ==> distance (A, C) = distance (A', C') ∧ distance (B, C) = distance (B', C')
  #|thm CONGRUENT_TRIANGLES_ASA = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), angle (A, B, C) = angle (A', B', C') ∧ distance (A, B) = distance (A', B') ∧ angle (B, A, C) = angle (B', A', C') ∧ ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, 'M)]))) ==> distance (A, C) = distance (A', C')
  #|thm CONGRUENT_TRIANGLES_SSS_FULL = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ==> distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ∧ angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ angle (C, A, B) = angle (C', A', B')
  #|thm CONGRUENT_TRIANGLES_SAS_FULL = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), distance (A, B) = distance (A', B') ∧ angle (A, B, C) = angle (A', B', C') ∧ distance (B, C) = distance (B', C') ==> distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ∧ angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ angle (C, A, B) = angle (C', A', B')
  #|thm CONGRUENT_TRIANGLES_AAS_FULL = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ distance (A, B) = distance (A', B') ∧ ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, 'M)]))) ==> distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ∧ angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ angle (C, A, B) = angle (C', A', B')
  #|thm CONGRUENT_TRIANGLES_ASA_FULL = |- ∀ A B C : cart(real, 'M), ∀ A' B' C' : cart(real, 'N), angle (A, B, C) = angle (A', B', C') ∧ distance (A, B) = distance (A', B') ∧ angle (B, A, C) = angle (B', A', C') ∧ ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, 'M)]))) ==> distance (A, B) = distance (A', B') ∧ distance (B, C) = distance (B', C') ∧ distance (C, A) = distance (C', A') ∧ angle (A, B, C) = angle (A', B', C') ∧ angle (B, C, A) = angle (B', C', A') ∧ angle (C, A, B) = angle (C', A', B')
  #|thm ANGLE_BETWEEN = |- ∀ a b x : cart(real, '?1), angle (a, x, b) = pi <=> ¬(x = a) ∧ ¬(x = b) ∧ between x (a, b)
  #|thm BETWEEN_ANGLE = |- ∀ a b x : cart(real, '?1), between x (a, b) <=> x = a ∨ x = b ∨ angle (a, x, b) = pi
  #|thm ANGLES_ALONG_LINE = |- ∀ A B C D : cart(real, 'N), ¬(C = A) ∧ ¬(C = B) ∧ between C (A, B) ==> real_add (angle (A, C, D)) (angle (B, C, D)) = pi
  #|thm ANGLES_ADD_BETWEEN = |- ∀ A B C D : cart(real, 'N), between C (A, B) ∧ ¬(D = A) ∧ ¬(D = B) ==> real_add (angle (A, D, C)) (angle (C, D, B)) = angle (A, D, B)
  #|thm SETDIST_POINT_LINE = |- ∀ x y z : cart(real, 'N), setdist (INSERT x EMPTY[cart(real, 'N)], hull affine['N] (INSERT y (INSERT z EMPTY[cart(real, 'N)]))) = real_mul (distance (x, y)) (sin (angle (x, y, z)))
  #|thm AREA_TRIANGLE_SIN = |- ∀ a b c : cart(real, tybit0(`1`)), measure (hull convex[tybit0(`1`)] (INSERT a (INSERT b (INSERT c EMPTY[cart(real, tybit0(`1`))])))) = real_div (real_mul (distance (a, b)) (real_mul (distance (a, c)) (sin (angle (b, a, c))))) (real_of_num 2)
  #|thm ANGLE_TRIANGLE_LAW = |- ∀ p u v w : cart(real, 'N), real_le (angle (u, p, w)) (real_add (angle (u, p, v)) (angle (v, p, w)))
  #|thm VECTOR_ANGLE_TRIANGLE_LAW = |- ∀ u v w : cart(real, 'N), real_le (vector_angle u w) (real_add (vector_angle u v) (vector_angle v w))
  #|
  #|state pair_def vector_angle
  #|state pair_def angle

///|
fn init {
  @theory.register_interface("Multivariate/geom", theory_interface)
}
