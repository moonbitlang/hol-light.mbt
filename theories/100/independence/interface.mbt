// Checked-in human-readable theory interface for 100/independence.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/independence`.

///|
pub let theory_interface : String =
  #|theory "100/independence"
  #|
  #|type plane/0
  #|
  #|const ddist : prod(cart(real, 'N), cart(real, 'N)) -> real
  #|const kleinify : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const poincarify : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))
  #|const hyperbolic_isometry : (cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`))) -> bool
  #|const mk_plane : cart(real, tybit0(`1`)) -> plane
  #|const dest_plane : plane -> cart(real, tybit0(`1`))
  #|const pbetween : plane -> prod(plane, plane) -> bool
  #|const pdist : prod(plane, plane) -> real
  #|
  #|def ddist['N] = (λ _v1 : prod(cart(real, 'N), cart(real, 'N)), COND (real_lt (vector_norm (FST _v1)) (real_of_num 1) ∧ real_lt (vector_norm (SND _v1)) (real_of_num 1)) (real_sub (real_div (real_pow (real_sub (real_of_num 1) (dot (FST _v1) (SND _v1))) 2) (real_mul (real_sub (real_of_num 1) (real_pow (vector_norm (FST _v1)) 2)) (real_sub (real_of_num 1) (real_pow (vector_norm (SND _v1)) 2)))) (real_of_num 1)) (distance (FST _v1, SND _v1)))
  #|def kleinify = (λ _v1 : cart(real, tybit0(`1`)), complex_mul (Cx (real_div (real_of_num 2) (real_add (real_of_num 1) (real_pow (vector_norm _v1) 2)))) _v1)
  #|def poincarify = (λ _v1 : cart(real, tybit0(`1`)), complex_mul (Cx (real_div (real_sub (real_of_num 1) (sqrt (real_sub (real_of_num 1) (real_pow (vector_norm _v1) 2)))) (real_pow (vector_norm _v1) 2))) _v1)
  #|def hyperbolic_isometry = (λ _v1 : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), (∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> real_lt (vector_norm (_v1 x)) (real_of_num 1)) ∧ (∀ x y : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ==> ddist (_v1 x, _v1 y) = ddist (x, y)) ∧ (∀ x y z : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ∧ real_lt (vector_norm z) (real_of_num 1) ==> (between (_v1 x) (_v1 y, _v1 z) <=> between x (y, z))))
  #|def pbetween = (λ _v1 : plane, λ _v2 : prod(plane, plane), between (dest_plane _v1) (dest_plane (FST _v2), dest_plane (SND _v2)))
  #|def pdist = (λ _v1 : prod(plane, plane), ddist (dest_plane (FST _v1), dest_plane (SND _v1)))
  #|
  #|thm ddist = |- ∀ x y : cart(real, 'N), ddist (x, y) = COND (real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1)) (real_sub (real_div (real_pow (real_sub (real_of_num 1) (dot x y)) 2) (real_mul (real_sub (real_of_num 1) (real_pow (vector_norm x) 2)) (real_sub (real_of_num 1) (real_pow (vector_norm y) 2)))) (real_of_num 1)) (distance (x, y))
  #|thm DDIST_INCREASES_ONLINE = |- ∀ a b x : cart(real, 'N), real_lt (vector_norm a) (real_of_num 1) ∧ real_lt (vector_norm b) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ∧ between x (a, b) ∧ ¬(x = b) ==> real_lt (ddist (a, x)) (ddist (a, b))
  #|thm DDIST_REFL = |- ∀ x : cart(real, 'N), ddist (x, x) = real_of_num 0
  #|thm DDIST_SYM = |- ∀ x y : cart(real, 'N), ddist (x, y) = ddist (y, x)
  #|thm DDIST_POS_LT = |- ∀ x y : cart(real, 'N), ¬(x = y) ==> real_lt (real_of_num 0) (ddist (x, y))
  #|thm DDIST_POS_LE = |- ∀ x y : cart(real, 'N), real_le (real_of_num 0) (ddist (x, y))
  #|thm DDIST_EQ_0 = |- ∀ x y : cart(real, 'N), ddist (x, y) = real_of_num 0 <=> x = y
  #|thm BETWEEN_COLLINEAR_DDIST_EQ = |- ∀ a b x : cart(real, 'N), real_lt (vector_norm a) (real_of_num 1) ∧ real_lt (vector_norm b) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ==> (between x (a, b) <=> collinear (INSERT a (INSERT x (INSERT b EMPTY[cart(real, 'N)]))) ∧ real_le (ddist (x, a)) (ddist (a, b)) ∧ real_le (ddist (x, b)) (ddist (a, b)))
  #|thm CONTINUOUS_AT_LIFT_DDIST = |- ∀ a x : cart(real, 'N), real_lt (vector_norm a) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ==> continuous (λ x : cart(real, 'N), lift (ddist (a, x))) (at x)
  #|thm HYPERBOLIC_MIDPOINT = |- ∀ a b : cart(real, 'N), real_lt (vector_norm a) (real_of_num 1) ∧ real_lt (vector_norm b) (real_of_num 1) ==> (∃ x : cart(real, 'N), between x (a, b) ∧ ddist (x, a) = ddist (x, b))
  #|thm DDIST_EQ_ORIGIN = |- ∀ x y : cart(real, 'N), real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ==> (ddist (vec['N] 0, x) = ddist (vec['N] 0, y) <=> vector_norm x = vector_norm y)
  #|thm DDIST_CONGRUENT_TRIPLES_0 = |- ∀ a b a' b' : cart(real, 'N), real_lt (vector_norm a) (real_of_num 1) ∧ real_lt (vector_norm b) (real_of_num 1) ∧ real_lt (vector_norm a') (real_of_num 1) ∧ real_lt (vector_norm b') (real_of_num 1) ==> (ddist (vec['N] 0, a) = ddist (vec['N] 0, a') ∧ ddist (a, b) = ddist (a', b') ∧ ddist (b, vec['N] 0) = ddist (b', vec['N] 0) <=> distance (vec['N] 0, a) = distance (vec['N] 0, a') ∧ distance (a, b) = distance (a', b') ∧ distance (b, vec['N] 0) = distance (b', vec['N] 0))
  #|thm kleinify = |- ∀ z : cart(real, tybit0(`1`)), kleinify z = complex_mul (Cx (real_div (real_of_num 2) (real_add (real_of_num 1) (real_pow (vector_norm z) 2)))) z
  #|thm poincarify = |- ∀ x : cart(real, tybit0(`1`)), poincarify x = complex_mul (Cx (real_div (real_sub (real_of_num 1) (sqrt (real_sub (real_of_num 1) (real_pow (vector_norm x) 2)))) (real_pow (vector_norm x) 2))) x
  #|thm KLEINIFY_0 = |- kleinify (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm POINCARIFY_0 = |- poincarify (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm NORM_KLEINIFY = |- ∀ z : cart(real, tybit0(`1`)), vector_norm (kleinify z) = real_div (real_mul (real_of_num 2) (vector_norm z)) (real_add (real_of_num 1) (real_pow (vector_norm z) 2))
  #|thm NORM_KLEINIFY_LT = |- ∀ z : cart(real, tybit0(`1`)), real_lt (vector_norm (kleinify z)) (real_of_num 1) <=> ¬(vector_norm z = real_of_num 1)
  #|thm NORM_POINCARIFY_LT = |- ∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> real_lt (vector_norm (poincarify x)) (real_of_num 1)
  #|thm KLEINIFY_POINCARIFY = |- ∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> kleinify (poincarify x) = x
  #|thm POINCARIFY_KLEINIFY = |- ∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> poincarify (kleinify x) = x
  #|thm DDIST_KLEINIFY = |- ∀ w z : cart(real, tybit0(`1`)), ¬(vector_norm w = real_of_num 1) ∧ ¬(vector_norm z = real_of_num 1) ==> ddist (kleinify w, kleinify z) = real_sub (real_mul (real_of_num 4) (real_pow (real_add (real_div (real_of_num 1) (real_of_num 2)) (real_div (real_pow (vector_norm (vector_sub w z)) 2) (real_mul (real_sub (real_of_num 1) (real_pow (vector_norm w) 2)) (real_sub (real_of_num 1) (real_pow (vector_norm z) 2))))) 2)) (real_of_num 1)
  #|thm DDIST_KLEINIFY_EQ = |- ∀ w z w' z' : cart(real, tybit0(`1`)), ¬(vector_norm w = real_of_num 1) ∧ ¬(vector_norm z = real_of_num 1) ∧ ¬(vector_norm w' = real_of_num 1) ∧ ¬(vector_norm z' = real_of_num 1) ∧ real_mul (real_pow (vector_norm (vector_sub w z)) 2) (real_mul (real_sub (real_of_num 1) (real_pow (vector_norm w') 2)) (real_sub (real_of_num 1) (real_pow (vector_norm z') 2))) = real_mul (real_pow (vector_norm (vector_sub w' z')) 2) (real_mul (real_sub (real_of_num 1) (real_pow (vector_norm w) 2)) (real_sub (real_of_num 1) (real_pow (vector_norm z) 2))) ==> ddist (kleinify w, kleinify z) = ddist (kleinify w', kleinify z')
  #|thm NORM_KLEINIFY_MOEBIUS_LT = |- ∀ w x : cart(real, tybit0(`1`)), real_lt (vector_norm w) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ==> real_lt (vector_norm (kleinify (moebius_function (real_of_num 0) w x))) (real_of_num 1)
  #|thm DDIST_KLEINIFY_MOEBIUS = |- ∀ w x y : cart(real, tybit0(`1`)), real_lt (vector_norm w) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ==> ddist (kleinify (moebius_function (real_of_num 0) w x), kleinify (moebius_function (real_of_num 0) w y)) = ddist (kleinify x, kleinify y)
  #|thm COLLINEAR_KLEINIFY_MOEBIUS = |- ∀ w x y z : cart(real, tybit0(`1`)), real_lt (vector_norm w) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ∧ real_lt (vector_norm z) (real_of_num 1) ==> (collinear (INSERT (kleinify (moebius_function (real_of_num 0) w x)) (INSERT (kleinify (moebius_function (real_of_num 0) w y)) (INSERT (kleinify (moebius_function (real_of_num 0) w z)) EMPTY[cart(real, tybit0(`1`))]))) <=> collinear (INSERT (kleinify x) (INSERT (kleinify y) (INSERT (kleinify z) EMPTY[cart(real, tybit0(`1`))]))))
  #|thm BETWEEN_KLEINIFY_MOEBIUS = |- ∀ w x y z : cart(real, tybit0(`1`)), real_lt (vector_norm w) (real_of_num 1) ∧ real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ∧ real_lt (vector_norm z) (real_of_num 1) ==> (between (kleinify (moebius_function (real_of_num 0) w x)) (kleinify (moebius_function (real_of_num 0) w y), kleinify (moebius_function (real_of_num 0) w z)) <=> between (kleinify x) (kleinify y, kleinify z))
  #|thm hyperbolic_isometry = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), hyperbolic_isometry f <=> (∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> real_lt (vector_norm (f x)) (real_of_num 1)) ∧ (∀ x y : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ==> ddist (f x, f y) = ddist (x, y)) ∧ (∀ x y z : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ∧ real_lt (vector_norm y) (real_of_num 1) ∧ real_lt (vector_norm z) (real_of_num 1) ==> (between (f x) (f y, f z) <=> between x (y, z)))
  #|thm HYPERBOLIC_TRANSLATION = |- ∀ w : cart(real, tybit0(`1`)), real_lt (vector_norm w) (real_of_num 1) ==> (∃ f g : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), hyperbolic_isometry f ∧ hyperbolic_isometry g ∧ f w = vec[tybit0(`1`)] 0 ∧ g (vec[tybit0(`1`)] 0) = w ∧ (∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> f (g x) = x) ∧ (∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> g (f x) = x))
  #|thm plane_tybij = |- (∀ a : plane, mk_plane (dest_plane a) = a) ∧ (∀ r : cart(real, tybit0(`1`)), real_lt (vector_norm r) (real_of_num 1) <=> dest_plane (mk_plane r) = r)
  #|thm pbetween = |- ∀ y x z : plane, pbetween y (x, z) <=> between (dest_plane y) (dest_plane x, dest_plane z)
  #|thm pdist = |- ∀ x y : plane, pdist (x, y) = ddist (dest_plane x, dest_plane y)
  #|thm DEST_PLANE_NORM_LT = |- ∀ x : plane, real_lt (vector_norm (dest_plane x)) (real_of_num 1)
  #|thm DEST_PLANE_EQ = |- ∀ x y : plane, dest_plane x = dest_plane y <=> x = y
  #|thm FORALL_DEST_PLANE = |- ∀ P : cart(real, tybit0(`1`)) -> bool, (∀ x : plane, P (dest_plane x)) <=> (∀ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ==> P x)
  #|thm EXISTS_DEST_PLANE = |- ∀ P : cart(real, tybit0(`1`)) -> bool, (∃ x : plane, P (dest_plane x)) <=> (∃ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1) ∧ P x)
  #|thm TARSKI_AXIOM_1_NONEUCLIDEAN = |- ∀ a b : plane, pdist (a, b) = pdist (b, a)
  #|thm TARSKI_AXIOM_2_NONEUCLIDEAN = |- ∀ a b p q r s : plane, pdist (a, b) = pdist (p, q) ∧ pdist (a, b) = pdist (r, s) ==> pdist (p, q) = pdist (r, s)
  #|thm TARSKI_AXIOM_3_NONEUCLIDEAN = |- ∀ a b c : plane, pdist (a, b) = pdist (c, c) ==> a = b
  #|thm TARSKI_AXIOM_4_NONEUCLIDEAN = |- ∀ a q b c : plane, ∃ x : plane, pbetween a (q, x) ∧ pdist (a, x) = pdist (b, c)
  #|thm TARSKI_AXIOM_5_NONEUCLIDEAN = |- ∀ a b c x a' b' c' x' : plane, ¬(a = b) ∧ pdist (a, b) = pdist (a', b') ∧ pdist (a, c) = pdist (a', c') ∧ pdist (b, c) = pdist (b', c') ∧ pbetween b (a, x) ∧ pbetween b' (a', x') ∧ pdist (b, x) = pdist (b', x') ==> pdist (c, x) = pdist (c', x')
  #|thm TARSKI_AXIOM_6_NONEUCLIDEAN = |- ∀ a b : plane, pbetween b (a, a) ==> a = b
  #|thm TARSKI_AXIOM_7_NONEUCLIDEAN = |- ∀ a b c p q : plane, pbetween p (a, c) ∧ pbetween q (b, c) ==> (∃ x : plane, pbetween x (p, b) ∧ pbetween x (q, a))
  #|thm TARSKI_AXIOM_8_NONEUCLIDEAN = |- ∃ a b c : plane, ¬pbetween b (a, c) ∧ ¬pbetween c (b, a) ∧ ¬pbetween a (c, b)
  #|thm TARSKI_AXIOM_9_NONEUCLIDEAN = |- ∀ p q a b c : plane, ¬(p = q) ∧ pdist (a, p) = pdist (a, q) ∧ pdist (b, p) = pdist (b, q) ∧ pdist (c, p) = pdist (c, q) ==> pbetween b (a, c) ∨ pbetween c (b, a) ∨ pbetween a (c, b)
  #|thm NOT_TARSKI_AXIOM_10_NONEUCLIDEAN = |- ¬(∀ a b c d t : plane, pbetween d (a, t) ∧ pbetween d (b, c) ∧ ¬(a = d) ==> (∃ x y : plane, pbetween b (a, x) ∧ pbetween c (a, y) ∧ pbetween t (x, y)))
  #|thm TARSKI_AXIOM_11_NONEUCLIDEAN = |- ∀ X Y : plane -> bool, (∃ a : plane, ∀ x y : plane, IN x X ∧ IN y Y ==> pbetween x (a, y)) ==> (∃ b : plane, ∀ x y : plane, IN x X ∧ IN y Y ==> pbetween b (x, y))
  #|
  #|state pair_def ddist
  #|state pair_def kleinify
  #|state pair_def poincarify
  #|state pair_def hyperbolic_isometry
  #|state pair_def pbetween
  #|state pair_def pdist
  #|state tydef ("plane", "mk_plane", "dest_plane") (|- ∃ x : cart(real, tybit0(`1`)), real_lt (vector_norm x) (real_of_num 1)) plane_tybij

///|
fn init {
  @theory.register_interface("100/independence", theory_interface)
}
