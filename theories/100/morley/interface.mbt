// Checked-in human-readable theory interface for 100/morley.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/morley`.

///|
pub let theory_interface : String =
  #|theory "100/morley"
  #|
  #|const reflect2d : real -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const rotate_about : cart(real, tybit0(`1`)) -> real -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const reflect_across : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|
  #|def reflect2d = (λ _v1 : real, o (rotate2d _v1) (o cnj (rotate2d (real_neg _v1))))
  #|def rotate_about = (λ _v1 : cart(real, tybit0(`1`)), λ _v2 : real, λ _v3 : cart(real, tybit0(`1`)), vector_add _v1 (rotate2d _v2 (vector_sub _v3 _v1)))
  #|def reflect_across = (λ _v1 : prod(cart(real, tybit0(`1`)), cart(real, tybit0(`1`))), λ _v2 : cart(real, tybit0(`1`)), vector_add (FST _v1) (reflect2d (Arg (vector_sub (SND _v1) (FST _v1))) (vector_sub _v2 (FST _v1))))
  #|
  #|thm reflect2d = |- ∀ t : real, reflect2d t = o (rotate2d t) (o cnj (rotate2d (real_neg t)))
  #|thm REFLECT2D_COMPOSE = |- ∀ s t : real, o (reflect2d s) (reflect2d t) = rotate2d (real_mul (real_of_num 2) (real_sub s t))
  #|thm rotate_about = |- ∀ t : real, ∀ x a : cart(real, tybit0(`1`)), rotate_about a t x = vector_add a (rotate2d t (vector_sub x a))
  #|thm reflect_across = |- ∀ b x a : cart(real, tybit0(`1`)), reflect_across (a, b) x = vector_add a (reflect2d (Arg (vector_sub b a)) (vector_sub x a))
  #|thm REFLECT_ACROSS_COMPOSE = |- ∀ a b c : cart(real, tybit0(`1`)), ¬(b = a) ∧ ¬(c = a) ==> o (reflect_across (a, b)) (reflect_across (a, c)) = rotate_about a (real_mul (real_of_num 2) (Arg (complex_div (vector_sub b a) (vector_sub c a))))
  #|thm REFLECT_ACROSS_COMPOSE_ANGLE = |- ∀ a b c : cart(real, tybit0(`1`)), ¬(b = a) ∧ ¬(c = a) ∧ real_le (real_of_num 0) (Im (complex_div (vector_sub c a) (vector_sub b a))) ==> o (reflect_across (a, c)) (reflect_across (a, b)) = rotate_about a (real_mul (real_of_num 2) (angle (c, a, b)))
  #|thm REFLECT_ACROSS_COMPOSE_INVOLUTION = |- ∀ a b : cart(real, tybit0(`1`)), ¬(a = b) ==> o (reflect_across (a, b)) (reflect_across (a, b)) = I[cart(real, tybit0(`1`))]
  #|thm REFLECT_ACROSS_SYM = |- ∀ a b : cart(real, tybit0(`1`)), reflect_across (a, b) = reflect_across (b, a)
  #|thm ITER_ROTATE_ABOUT = |- ∀ n : num, ∀ a : cart(real, tybit0(`1`)), ∀ t : real, ITER n (rotate_about a t) = rotate_about a (real_mul (real_of_num n) t)
  #|thm REAL_LE_IM_DIV_CYCLIC = |- ∀ a b c : cart(real, tybit0(`1`)), real_le (real_of_num 0) (Im (complex_div (vector_sub c a) (vector_sub b a))) <=> real_le (real_of_num 0) (Im (complex_div (vector_sub a b) (vector_sub c b)))
  #|thm ROTATE_ABOUT_INVERT = [w : cart(real, tybit0(`1`)), a : cart(real, tybit0(`1`)), t : real, z : cart(real, tybit0(`1`))] |- rotate_about a t w = z <=> w = rotate_about a (real_neg t) z
  #|thm ROTATE_EQ_REFLECT_LEMMA = |- ∀ a b z : cart(real, tybit0(`1`)), ∀ t : real, ¬(b = a) ∧ real_mul (real_of_num 2) (Arg (complex_div (vector_sub b a) (vector_sub z a))) = t ==> rotate_about a t z = reflect_across (a, b) z
  #|thm ROTATE_EQ_REFLECT_PI_LEMMA = |- ∀ a b z : cart(real, tybit0(`1`)), ∀ t : real, ¬(b = a) ∧ real_mul (real_of_num 2) (Arg (complex_div (vector_sub b a) (vector_sub z a))) = real_add (real_mul (real_of_num 4) pi) t ==> rotate_about a t z = reflect_across (a, b) z
  #|thm EQUILATERAL_TRIANGLE_ALGEBRAIC = |- ∀ A B C j : cart(real, tybit0(`1`)), complex_pow j 3 = Cx (real_of_num 1) ∧ ¬(j = Cx (real_of_num 1)) ∧ vector_add A (vector_add (complex_mul j B) (complex_mul (complex_pow j 2) C)) = Cx (real_of_num 0) ==> distance (A, B) = distance (B, C) ∧ distance (C, A) = distance (B, C)
  #|thm AFFINE_GROUP_ITER_3 = [b : cart(real, tybit0(`1`)), a : cart(real, tybit0(`1`))] |- ITER 3 (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a z) b) = (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul (complex_pow a 3) z) (complex_mul b (vector_add (Cx (real_of_num 1)) (vector_add a (complex_pow a 2)))))
  #|thm AFFINE_GROUP_COMPOSE = [a2 : cart(real, tybit0(`1`)), b1 : cart(real, tybit0(`1`)), a1 : cart(real, tybit0(`1`)), b2 : cart(real, tybit0(`1`))] |- o (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a1 z) b1) (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a2 z) b2) = (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul (complex_mul a1 a2) z) (vector_add b1 (complex_mul a1 b2)))
  #|thm AFFINE_GROUP_I = |- I[cart(real, tybit0(`1`))] = (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul (Cx (real_of_num 1)) z) (Cx (real_of_num 0)))
  #|thm AFFINE_GROUP_EQ = [b' : cart(real, tybit0(`1`))] |- ∀ a : cart(real, tybit0(`1`)), ∀ b : '?1, ∀ a' b : cart(real, tybit0(`1`)), (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a z) b) = (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a' z) b') <=> a = a' ∧ b = b'
  #|thm AFFINE_GROUP_ROTATE_ABOUT = |- ∀ a : cart(real, tybit0(`1`)), ∀ t : real, rotate_about a t = (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul (cexp (complex_mul ii (Cx t))) z) (complex_mul (vector_sub (Cx (real_of_num 1)) (cexp (complex_mul ii (Cx t)))) a))
  #|thm ALGEBRAIC_LEMMA = |- ∀ a1 a2 a3 b1 b2 b3 A B C : cart(real, tybit0(`1`)), (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a3 z) b3) ((λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a1 z) b1) B) = B ∧ (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a1 z) b1) ((λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a2 z) b2) C) = C ∧ (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a2 z) b2) ((λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a3 z) b3) A) = A ∧ o (ITER 3 (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a1 z) b1)) (o (ITER 3 (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a2 z) b2)) (ITER 3 (λ z : cart(real, tybit0(`1`)), vector_add (complex_mul a3 z) b3))) = I[cart(real, tybit0(`1`))] ∧ ¬(complex_mul a1 (complex_mul a2 a3) = Cx (real_of_num 1)) ∧ ¬(complex_mul a1 a2 = Cx (real_of_num 1)) ∧ ¬(complex_mul a2 a3 = Cx (real_of_num 1)) ∧ ¬(complex_mul a3 a1 = Cx (real_of_num 1)) ==> complex_pow (complex_mul a1 (complex_mul a2 a3)) 3 = Cx (real_of_num 1) ∧ ¬(complex_mul a1 (complex_mul a2 a3) = Cx (real_of_num 1)) ∧ vector_add C (vector_add (complex_mul (complex_mul a1 (complex_mul a2 a3)) A) (complex_mul (complex_pow (complex_mul a1 (complex_mul a2 a3)) 2) B)) = Cx (real_of_num 0)
  #|thm MORLEY = |- ∀ A B C P Q R : cart(real, tybit0(`1`)), ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, tybit0(`1`))]))) ∧ SUBSET (INSERT P (INSERT Q (INSERT R EMPTY[cart(real, tybit0(`1`))]))) (hull convex[tybit0(`1`)] (INSERT A (INSERT B (INSERT C EMPTY[cart(real, tybit0(`1`))])))) ∧ angle (A, B, R) = real_div (angle (A, B, C)) (real_of_num 3) ∧ angle (B, A, R) = real_div (angle (B, A, C)) (real_of_num 3) ∧ angle (B, C, P) = real_div (angle (B, C, A)) (real_of_num 3) ∧ angle (C, B, P) = real_div (angle (C, B, A)) (real_of_num 3) ∧ angle (C, A, Q) = real_div (angle (C, A, B)) (real_of_num 3) ∧ angle (A, C, Q) = real_div (angle (A, C, B)) (real_of_num 3) ==> distance (R, P) = distance (P, Q) ∧ distance (Q, R) = distance (P, Q)
  #|
  #|state pair_def reflect2d
  #|state pair_def rotate_about
  #|state pair_def reflect_across

///|
fn init {
  @theory.register_interface("100/morley", theory_interface)
}
