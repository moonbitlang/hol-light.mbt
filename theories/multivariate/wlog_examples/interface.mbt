// Checked-in human-readable theory interface for Multivariate/wlog_examples.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/wlog_examples`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/wlog_examples"
  #|
  #|const opposite : cart(real, 'N) -> cart(real, 'N) -> (cart(real, 'N) -> bool) -> bool
  #|const lin_combo : (cart(real, 'N) -> bool) -> (cart(real, 'N) -> real) -> cart(real, 'N)
  #|const affsign : (real -> bool) -> (cart(real, 'A) -> bool) -> (cart(real, 'A) -> bool) -> cart(real, 'A) -> bool
  #|const sgn_gt : real -> bool
  #|const sgn_ge : real -> bool
  #|const sgn_lt : real -> bool
  #|const sgn_le : real -> bool
  #|const aff_gt : (cart(real, '?1) -> bool) -> (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const aff_ge : (cart(real, '?1) -> bool) -> (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const aff_lt : (cart(real, '?1) -> bool) -> (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const aff_le : (cart(real, '?1) -> bool) -> (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|
  #|def opposite['N] = (λ _v1 _v2 : cart(real, 'N), λ _v3 : cart(real, 'N) -> bool, IN (`%` (real_div (real_of_num 1) (real_of_num 2)) (vector_add _v1 _v2)) _v3 ∧ (∀ x y : cart(real, 'N), SUBSET (INSERT x (INSERT y EMPTY[cart(real, 'N)])) _v3 ==> dot (vector_sub x y) (vector_sub _v1 _v2) = real_of_num 0))
  #|def lin_combo['N] = (λ _v1 : cart(real, 'N) -> bool, λ _v2 : cart(real, 'N) -> real, vsum _v1 (λ v : cart(real, 'N), `%` (_v2 v) v))
  #|def affsign['A] = (λ _v1 : real -> bool, λ _v2 _v3 : cart(real, 'A) -> bool, λ _v4 : cart(real, 'A), ∃ f : cart(real, 'A) -> real, _v4 = lin_combo (UNION _v2 _v3) f ∧ (∀ w : cart(real, 'A), _v3 w ==> _v1 (f w)) ∧ sum (UNION _v2 _v3) f = real_of_num 1)
  #|def sgn_gt = (λ t : real, real_lt (real_of_num 0) t)
  #|def sgn_ge = (λ t : real, real_le (real_of_num 0) t)
  #|def sgn_lt = (λ t : real, real_lt t (real_of_num 0))
  #|def sgn_le = (λ t : real, real_le t (real_of_num 0))
  #|def aff_gt['?1] = affsign['?1] sgn_gt
  #|def aff_ge['?1] = affsign['?1] sgn_ge
  #|def aff_lt['?1] = affsign['?1] sgn_lt
  #|def aff_le['?1] = affsign['?1] sgn_le
  #|
  #|thm `lemma#v1` = [a : real] |- (∃ y : real, real_pow y 2 = a) <=> real_le (real_of_num 0) a
  #|thm TRUONG_1 = |- ∀ u1 u2 : cart(real, tybit1(`1`)), ∀ p : cart(real, tybit1(`1`)) -> bool, ∀ a b : real, ¬(u1 = u2) ∧ plane p ∧ SUBSET (INSERT u1 (INSERT u2 EMPTY[cart(real, tybit1(`1`))])) p ∧ real_le (distance (u1, u2)) (real_add a b) ∧ real_lt (real_abs (real_sub a b)) (distance (u1, u2)) ∧ real_le (real_of_num 0) a ∧ real_le (real_of_num 0) b ==> (∃ d1 d2 : cart(real, tybit1(`1`)), SUBSET (INSERT d1 (INSERT d2 EMPTY[cart(real, tybit1(`1`))])) p ∧ IN (`%` (real_div (real_of_num 1) (real_of_num 2)) (vector_add d1 d2)) (hull affine[tybit1(`1`)] (INSERT u1 (INSERT u2 EMPTY[cart(real, tybit1(`1`))]))) ∧ distance (d1, u1) = a ∧ distance (d1, u2) = b ∧ distance (d2, u1) = a ∧ distance (d2, u2) = b)
  #|thm opposite = |- ∀ p : cart(real, 'N) -> bool, ∀ a b : cart(real, 'N), opposite a b p <=> IN (`%` (real_div (real_of_num 1) (real_of_num 2)) (vector_add a b)) p ∧ (∀ x y : cart(real, 'N), SUBSET (INSERT x (INSERT y EMPTY[cart(real, 'N)])) p ==> dot (vector_sub x y) (vector_sub a b) = real_of_num 0)
  #|thm OPPOSITE_TRANSLATION_EQ = |- ∀ c a b : cart(real, '?1), ∀ p : cart(real, '?1) -> bool, opposite (vector_add c a) (vector_add c b) (IMAGE (λ x : cart(real, '?1), vector_add c x) p) <=> opposite a b p
  #|thm OPPOSITE_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ a b : cart(real, '?1), ∀ p : cart(real, '?1) -> bool, linear f ∧ (∀ x : cart(real, '?1), vector_norm (f x) = vector_norm x) ==> (opposite (f a) (f b) (IMAGE f p) <=> opposite a b p)
  #|thm AFFINE_PLANE = |- ∀ p : cart(real, '?1) -> bool, plane p ==> affine p
  #|thm lemma = |- ∀ a b : cart(real, tybit0(`1`)), real_le (`$` a 2) (real_of_num 0) ∧ real_le (real_of_num 0) (`$` b 2) ==> (∃ x : cart(real, tybit0(`1`)), IN x (hull convex[tybit0(`1`)] (INSERT a (INSERT b EMPTY[cart(real, tybit0(`1`))]))) ∧ `$` x 2 = real_of_num 0)
  #|thm TRUONG_OPPOSITE_LEMMA = |- ∀ p : cart(real, tybit1(`1`)) -> bool, ∀ a b bb m x y : cart(real, tybit1(`1`)), plane p ∧ SUBSET (INSERT a (INSERT b (INSERT bb (INSERT m (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))])))))) p ∧ ¬(x = y) ∧ IN m (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) ∧ midpoint (b, bb) = m ==> ¬(INTER (hull convex[tybit1(`1`)] (INSERT a (INSERT b EMPTY[cart(real, tybit1(`1`))]))) (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) = EMPTY[cart(real, tybit1(`1`))]) ∨ ¬(INTER (hull convex[tybit1(`1`)] (INSERT a (INSERT bb EMPTY[cart(real, tybit1(`1`))]))) (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) = EMPTY[cart(real, tybit1(`1`))])
  #|thm TRUONG_OPPOSITE_THM = |- ∀ a b bb x y : cart(real, tybit1(`1`)), ∀ p : cart(real, tybit1(`1`)) -> bool, ¬(x = y) ∧ plane p ∧ SUBSET (INSERT a (INSERT b (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))])))) p ∧ opposite b bb (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) ==> ¬(INTER (hull convex[tybit1(`1`)] (INSERT a (INSERT b EMPTY[cart(real, tybit1(`1`))]))) (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) = EMPTY[cart(real, tybit1(`1`))]) ∨ ¬(INTER (hull convex[tybit1(`1`)] (INSERT a (INSERT bb EMPTY[cart(real, tybit1(`1`))]))) (hull affine[tybit1(`1`)] (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))]))) = EMPTY[cart(real, tybit1(`1`))])
  #|thm lin_combo = |- ∀ V : cart(real, 'N) -> bool, ∀ f : cart(real, 'N) -> real, lin_combo V f = vsum V (λ v : cart(real, 'N), `%` (f v) v)
  #|thm affsign = |- ∀ v : cart(real, 'A), ∀ sgn : real -> bool, ∀ s t : cart(real, 'A) -> bool, affsign sgn s t v <=> (∃ f : cart(real, 'A) -> real, v = lin_combo (UNION s t) f ∧ (∀ w : cart(real, 'A), t w ==> sgn (f w)) ∧ sum (UNION s t) f = real_of_num 1)
  #|thm sgn_gt = |- sgn_gt = (λ t : real, real_lt (real_of_num 0) t)
  #|thm sgn_ge = |- sgn_ge = (λ t : real, real_le (real_of_num 0) t)
  #|thm sgn_lt = |- sgn_lt = (λ t : real, real_lt t (real_of_num 0))
  #|thm sgn_le = |- sgn_le = (λ t : real, real_le t (real_of_num 0))
  #|thm aff_gt_def = |- aff_gt['?1] = affsign['?1] sgn_gt
  #|thm aff_ge_def = |- aff_ge['?1] = affsign['?1] sgn_ge
  #|thm aff_lt_def = |- aff_lt['?1] = affsign['?1] sgn_lt
  #|thm aff_le_def = |- aff_le['?1] = affsign['?1] sgn_le
  #|thm `AFFSIGN#v1` = [sgn : real -> bool, s : cart(real, '?1) -> bool, t : cart(real, '?1) -> bool] |- affsign sgn s t = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (∃ f : cart(real, '?1) -> real, y = vsum (UNION s t) (λ v : cart(real, '?1), `%` (f v) v) ∧ (∀ w : cart(real, '?1), IN w t ==> sgn (f w)) ∧ sum (UNION s t) f = real_of_num 1) y)
  #|thm AFFSIGN_ALT = [sgn : real -> bool, s : cart(real, '?1) -> bool, t : cart(real, '?1) -> bool] |- affsign sgn s t = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (∃ f : cart(real, '?1) -> real, (∀ w : cart(real, '?1), IN w (UNION s t) ==> IN w t ==> sgn (f w)) ∧ sum (UNION s t) f = real_of_num 1 ∧ vsum (UNION s t) (λ v : cart(real, '?1), `%` (f v) v) = y) y)
  #|thm `IN_AFFSIGN#v1` = [sgn : real -> bool, s : cart(real, '?1) -> bool, t : cart(real, '?1) -> bool, y : cart(real, '?1)] |- IN y (affsign sgn s t) <=> (∃ u : cart(real, '?1) -> real, (∀ x : cart(real, '?1), IN x t ==> sgn (u x)) ∧ sum (UNION s t) u = real_of_num 1 ∧ vsum (UNION s t) (λ x : cart(real, '?1), `%` (u x) x) = y)
  #|thm AFFSIGN_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ sgn : real -> bool, ∀ s t : cart(real, 'M) -> bool, ∀ v : '?1, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> affsign sgn (IMAGE f s) (IMAGE f t) = IMAGE f (affsign sgn s t)
  #|thm AFF_GE_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s t : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> aff_ge (IMAGE f s) (IMAGE f t) = IMAGE f (aff_ge s t)
  #|thm AFF_GT_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s t : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> aff_gt (IMAGE f s) (IMAGE f t) = IMAGE f (aff_gt s t)
  #|thm AFF_LE_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s t : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> aff_le (IMAGE f s) (IMAGE f t) = IMAGE f (aff_le s t)
  #|thm AFF_LT_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s t : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> aff_lt (IMAGE f s) (IMAGE f t) = IMAGE f (aff_lt s t)
  #|thm IN_AFFSIGN_TRANSLATION = |- ∀ sgn : real -> bool, ∀ s t : cart(real, 'N) -> bool, ∀ a v : cart(real, 'N), affsign sgn s t v ==> affsign sgn (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) (vector_add a v)
  #|thm AFFSIGN_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ sgn : real -> bool, ∀ s t : cart(real, 'N) -> bool, affsign sgn (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) = IMAGE (λ x : cart(real, 'N), vector_add a x) (affsign sgn s t)
  #|thm AFF_GE_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ s t : cart(real, 'N) -> bool, aff_ge (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) = IMAGE (λ x : cart(real, 'N), vector_add a x) (aff_ge s t)
  #|thm AFF_GT_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ s t : cart(real, 'N) -> bool, aff_gt (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) = IMAGE (λ x : cart(real, 'N), vector_add a x) (aff_gt s t)
  #|thm AFF_LE_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ s t : cart(real, 'N) -> bool, aff_le (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) = IMAGE (λ x : cart(real, 'N), vector_add a x) (aff_le s t)
  #|thm AFF_LT_TRANSLATION = |- ∀ a : cart(real, 'N), ∀ s t : cart(real, 'N) -> bool, aff_lt (IMAGE (λ x : cart(real, 'N), vector_add a x) s) (IMAGE (λ x : cart(real, 'N), vector_add a x) t) = IMAGE (λ x : cart(real, 'N), vector_add a x) (aff_lt s t)
  #|thm NOT_COPLANAR_NOT_COLLINEAR = |- ∀ v1 v2 v3 w : cart(real, 'N), ¬coplanar (INSERT v1 (INSERT v2 (INSERT v3 (INSERT w EMPTY[cart(real, 'N)])))) ==> ¬collinear (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, 'N)])))
  #|thm `AFFSIGN#v2` = [sgn : real -> bool, s : cart(real, '?1) -> bool, t : cart(real, '?1) -> bool] |- affsign sgn s t = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (∃ f : cart(real, '?1) -> real, y = vsum (UNION s t) (λ v : cart(real, '?1), `%` (f v) v) ∧ (∀ w : cart(real, '?1), IN w t ==> sgn (f w)) ∧ sum (UNION s t) f = real_of_num 1) y)
  #|thm IN_AFFSIGN = [sgn : real -> bool, s : cart(real, '?1) -> bool, t : cart(real, '?1) -> bool, y : cart(real, '?1)] |- IN y (affsign sgn s t) <=> (∃ u : cart(real, '?1) -> real, (∀ x : cart(real, '?1), IN x (UNION s t) ==> IN x t ==> sgn (u x)) ∧ sum (UNION s t) u = real_of_num 1 ∧ vsum (UNION s t) (λ x : cart(real, '?1), `%` (u x) x) = y)
  #|thm LEMMA = |- ∀ v1 v2 v3 w : cart(real, tybit1(`1`)), ∀ p : cart(real, tybit1(`1`)) -> bool, plane p ∧ SUBSET (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))]))) p ∧ ¬coplanar (INSERT v1 (INSERT v2 (INSERT v3 (INSERT w EMPTY[cart(real, tybit1(`1`))])))) ==> (∃ n n' : cart(real, tybit1(`1`)), vector_norm (vector_sub n n') = real_of_num 1 ∧ (∀ x : cart(real, tybit1(`1`)), IN x (aff_ge (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))]))) (INSERT w EMPTY[cart(real, tybit1(`1`))])) <=> (∃ xx : cart(real, tybit1(`1`)), ∃ h : real, IN xx (hull affine[tybit1(`1`)] (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))])))) ∧ real_le (real_of_num 0) h ∧ vector_sub x xx = `%` h (vector_sub n n'))) ∧ (∀ x y : cart(real, tybit1(`1`)), SUBSET (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))])) (hull affine[tybit1(`1`)] (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))])))) ==> dot (vector_sub n n') (vector_sub x y) = real_of_num 0))
  #|thm THEOREM = |- ∀ v1 v2 v3 w : cart(real, tybit1(`1`)), ¬coplanar (INSERT v1 (INSERT v2 (INSERT v3 (INSERT w EMPTY[cart(real, tybit1(`1`))])))) ==> (∃ nor : cart(real, tybit1(`1`)), vector_norm nor = real_of_num 1 ∧ (∀ x : cart(real, tybit1(`1`)), IN x (aff_ge (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))]))) (INSERT w EMPTY[cart(real, tybit1(`1`))])) <=> (∃ xx : cart(real, tybit1(`1`)), ∃ h : real, IN xx (hull affine[tybit1(`1`)] (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))])))) ∧ real_le (real_of_num 0) h ∧ x = vector_add xx (`%` h nor))) ∧ (∀ x y : cart(real, tybit1(`1`)), SUBSET (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))])) (hull affine[tybit1(`1`)] (INSERT v1 (INSERT v2 (INSERT v3 EMPTY[cart(real, tybit1(`1`))])))) ==> dot nor (vector_sub x y) = real_of_num 0))
  #|
  #|state pair_def opposite
  #|state pair_def lin_combo
  #|state pair_def affsign
  #|state pair_def sgn_gt
  #|state pair_def sgn_ge
  #|state pair_def sgn_lt
  #|state pair_def sgn_le
  #|state pair_def aff_gt_def
  #|state pair_def aff_ge_def
  #|state pair_def aff_lt_def
  #|state pair_def aff_le_def

///|
fn init {
  @theory.register_interface("Multivariate/wlog_examples", theory_interface)
}
