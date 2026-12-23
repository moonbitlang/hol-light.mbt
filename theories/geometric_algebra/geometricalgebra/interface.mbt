// Checked-in human-readable theory interface for Geometric_Algebra/geometricalgebra.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/geometric_algebra/geometricalgebra`.

///|
pub let theory_interface : String =
  #|theory "Geometric_Algebra/geometricalgebra"
  #|
  #|type Zero/0
  #|type One/0
  #|type Two/0
  #|type Three/0
  #|type Four/0
  #|type trip_fin_sum/3
  #|type geomalg/3
  #|
  #|const pdimindex : ('A -> bool) -> num
  #|const mk_auto_define_finite_type_Zero : num -> Zero
  #|const dest_auto_define_finite_type_Zero : Zero -> num
  #|const mk_auto_define_finite_type_One : num -> One
  #|const dest_auto_define_finite_type_One : One -> num
  #|const mk_auto_define_finite_type_Two : num -> Two
  #|const dest_auto_define_finite_type_Two : Two -> num
  #|const mk_auto_define_finite_type_Three : num -> Three
  #|const dest_auto_define_finite_type_Three : Three -> num
  #|const mk_auto_define_finite_type_Four : num -> Four
  #|const dest_auto_define_finite_type_Four : Four -> num
  #|const mk_trip_fin_sum : num -> trip_fin_sum('P, 'Q, 'R)
  #|const dest_trip_fin_sum : trip_fin_sum('P, 'Q, 'R) -> num
  #|const mk_geomalg : (num -> bool) -> geomalg('P, 'Q, 'R)
  #|const dest_geomalg : geomalg('P, 'Q, 'R) -> num -> bool
  #|const setindex : cart(real, geomalg('P, 'Q, 'R)) -> (num -> bool) -> real
  #|const lambdaset : ((num -> bool) -> real) -> cart(real, geomalg('P, 'Q, 'R))
  #|const mvbasis : (num -> bool) -> cart(real, geomalg('?1, '?2, '?3))
  #|const multivect : cart(real, trip_fin_sum('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const multivectorga : num -> cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const grade_geomalg : num -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const SYMDIFF : ('?1 -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const Productga : ((num -> bool) -> (num -> bool) -> real) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const geomga_mul : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const outerga : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const innerga : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const lcinner : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const rcinner : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const scalarinner : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const swappair : prod('?1, '?2) -> prod('?2, '?1)
  #|const mvinvertible : cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const mvinverse : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const is_null : cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const outergamorphism : (cart(real, trip_fin_sum('P, 'Q, 'R)) -> cart(real, trip_fin_sum('S, 'T, 'U))) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('S, 'T, 'U))
  #|const reversionga : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const conjugation : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R))
  #|const blade : num -> cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const is_blade : cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const pseudoscalar : cart(real, geomalg('P, 'Q, 'R))
  #|const is_versor : cart(real, geomalg('P, 'Q, 'R)) -> bool
  #|const dual : cart(real, geomalg('P, 'Q, Zero)) -> cart(real, geomalg('P, 'Q, Zero))
  #|const meet : cart(real, geomalg('?1, '?2, Zero)) -> cart(real, geomalg('?1, '?2, Zero)) -> cart(real, geomalg('?1, '?2, Zero))
  #|const project : cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3))
  #|const reject : cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3))
  #|const transform : cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3)) -> cart(real, geomalg('?1, '?2, '?3))
  #|const cross_product : cart(real, trip_fin_sum(Three, Zero, Zero)) -> cart(real, trip_fin_sum(Three, Zero, Zero)) -> cart(real, geomalg(Three, Zero, Zero))
  #|
  #|def pdimindex['A] = (λ _v1 : 'A -> bool, dimindex _v1 - 1)
  #|def setindex['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), λ _v2 : num -> bool, `$` _v1 (setcode _v2))
  #|def lambdaset['P, 'Q, 'R] = (λ _v1 : (num -> bool) -> real, lambda[real, geomalg('P, 'Q, 'R)] (λ i : num, _v1 (codeset i)))
  #|def mvbasis['?1, '?2, '?3] = (λ _v1 : num -> bool, lambdaset['?1, '?2, '?3] (λ s : num -> bool, COND (_v1 = s) (real_of_num 1) (real_of_num 0)))
  #|def multivect['P, 'Q, 'R] = (λ _v1 : cart(real, trip_fin_sum('P, 'Q, 'R)), vsum (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (λ i : num, `%` (`$` _v1 i) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num]))))
  #|def multivectorga['P, 'Q, 'R] = (λ _v1 : num, λ _v2 : cart(real, geomalg('P, 'Q, 'R)), ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬(setindex _v2 s = real_of_num 0) ==> HAS_SIZE s _v1)
  #|def grade_geomalg['P, 'Q, 'R] = (λ _v1 : num, λ _v2 : cart(real, geomalg('P, 'Q, 'R)), lambdaset['P, 'Q, 'R] (λ s : num -> bool, COND (HAS_SIZE s _v1) (setindex _v2 s) (real_of_num 0)))
  #|def SYMDIFF['?1] = (λ _v1 _v2 : '?1 -> bool, UNION (DIFF _v1 _v2) (DIFF _v2 _v1))
  #|def Productga['P, 'Q, 'R] = (λ _v1 : (num -> bool) -> (num -> bool) -> real, λ _v2 _v3 : cart(real, geomalg('P, 'Q, 'R)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, vsum (GSPEC (λ `GEN%PVAR%2` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ t : num -> bool, `%` (real_mul (_v1 s t) (real_mul (setindex _v2 s) (setindex _v3 t))) (mvbasis['P, 'Q, 'R] (SYMDIFF s t)))))
  #|def geomga_mul['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) _v1 _v2)
  #|def outerga['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, COND (¬(INTER s t = EMPTY[num])) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) _v1 _v2)
  #|def innerga['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET s t ∧ ¬SUBSET t s) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) _v1 _v2)
  #|def lcinner['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET s t) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) _v1 _v2)
  #|def rcinner['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET t s) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) _v1 _v2)
  #|def scalarinner['P, 'Q, 'R] = (λ _v1 _v2 : cart(real, geomalg('P, 'Q, 'R)), Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬(s = t)) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) _v1 _v2)
  #|def swappair['?1, '?2] = (λ _v1 : prod('?1, '?2), (SND _v1, FST _v1))
  #|def mvinvertible['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), ∃ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x' _v1 = mvbasis['P, 'Q, 'R] EMPTY[num] ∧ geomga_mul _v1 x' = mvbasis['P, 'Q, 'R] EMPTY[num])
  #|def mvinverse['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), `@` (λ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x' _v1 = mvbasis['P, 'Q, 'R] EMPTY[num] ∧ geomga_mul _v1 x' = mvbasis['P, 'Q, 'R] EMPTY[num]))
  #|def is_null['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), innerga _v1 _v1 = vec[geomalg('P, 'Q, 'R)] 0)
  #|def outergamorphism['P, 'Q, 'R, 'S, 'T, 'U] = (λ _v1 : cart(real, trip_fin_sum('P, 'Q, 'R)) -> cart(real, trip_fin_sum('S, 'T, 'U)), λ _v2 : cart(real, geomalg('P, 'Q, 'R)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, `%` (setindex _v2 s) (seqiterate outerga['S, 'T, 'U] s (o multivect['S, 'T, 'U] (o _v1 basis[trip_fin_sum('P, 'Q, 'R)])))))
  #|def reversionga['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), lambdaset['P, 'Q, 'R] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (setindex _v1 s)))
  #|def conjugation['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), lambdaset['P, 'Q, 'R] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2 + CARD (INTER s (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))))) (setindex _v1 s)))
  #|def blade['P, 'Q, 'R] = (λ _v1 : num, λ _v2 : cart(real, geomalg('P, 'Q, 'R)), ∃ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), independent (GSPEC (λ `GEN%PVAR%1` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 _v1)) (a i))) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 _v1)) (a i))) _v1 ∧ _v2 = seqiterate outerga['P, 'Q, 'R] (`..` 1 _v1) (o multivect['P, 'Q, 'R] a))
  #|def is_blade['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), ∃ k : num, blade k _v1)
  #|def pseudoscalar['P, 'Q, 'R] = mvbasis['P, 'Q, 'R] (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))
  #|def is_versor['P, 'Q, 'R] = (λ _v1 : cart(real, geomalg('P, 'Q, 'R)), ∃ k : num, ∃ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), (∀ i : num, IN i (`..` 1 k) ==> ¬is_null (multivect (a i))) ∧ _v1 = seqiterate geomga_mul['P, 'Q, 'R] (`..` 1 k) (o multivect['P, 'Q, 'R] a))
  #|def dual['P, 'Q] = (λ _v1 : cart(real, geomalg('P, 'Q, Zero)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + pdimindex UNIV['Q]))) s)) (λ s : num -> bool, innerga (`%` (setindex _v1 s) (mvbasis['P, 'Q, Zero] s)) (mvinverse pseudoscalar['P, 'Q, Zero])))
  #|def meet['?1, '?2] = (λ _v1 _v2 : cart(real, geomalg('?1, '?2, Zero)), innerga (dual _v1) _v2)
  #|def project['?1, '?2, '?3] = (λ _v1 _v2 : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (innerga _v2 _v1) (mvinverse _v1))
  #|def reject['?1, '?2, '?3] = (λ _v1 _v2 : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (outerga _v2 _v1) (mvinverse _v1))
  #|def transform['?1, '?2, '?3] = (λ _v1 _v2 : cart(real, geomalg('?1, '?2, '?3)), geomga_mul _v1 (geomga_mul _v2 (mvinverse _v1)))
  #|def cross_product = (λ _v1 _v2 : cart(real, trip_fin_sum(Three, Zero, Zero)), dual (outerga (multivect _v1) (multivect _v2)))
  #|
  #|thm GEOM_MBASIS_LID = |- ∀ x : cart(real, multivector('?1)), geom_mul (mbasis['?1] EMPTY[num]) x = x
  #|thm GEOM_MBASIS_RID = |- ∀ x : cart(real, multivector('?1)), geom_mul x (mbasis['?1] EMPTY[num]) = x
  #|thm GEOM_MBASIS_SKEWSYM = |- ∀ i j : num, geom_mul (mbasis['?1] (INSERT i EMPTY[num])) (mbasis['?1] (INSERT j EMPTY[num])) = COND (i = j) (geom_mul (mbasis['?1] (INSERT j EMPTY[num])) (mbasis['?1] (INSERT i EMPTY[num]))) (vector_neg (geom_mul (mbasis['?1] (INSERT j EMPTY[num])) (mbasis['?1] (INSERT i EMPTY[num]))))
  #|thm GEOM_MBASIS_REFL = |- ∀ i : num, geom_mul (mbasis['N] (INSERT i EMPTY[num])) (mbasis['N] (INSERT i EMPTY[num])) = COND (IN i (`..` 1 (dimindex UNIV['N]))) (mbasis['N] EMPTY[num]) (vec[multivector('N)] 0)
  #|thm G_P_Q_R_WITH_G_N = |- ∀ p q r i : num, ∀ e : num -> cart(real, multivector('N)), 1 <= p + (q + r) ∧ p + (3 * q + 4 * r) <= dimindex UNIV['N] ∧ e i = COND (1 <= i ∧ i <= p) (mbasis['N] (INSERT i EMPTY[num])) (COND (p + 1 <= i ∧ i <= p + q) (geom_mul (mbasis['N] (INSERT (3 * i - 2 * p + r - 2) EMPTY[num])) (geom_mul (mbasis['N] (INSERT (3 * i - 2 * p + r - 1) EMPTY[num])) (mbasis['N] (INSERT (3 * i - 2 * p + r) EMPTY[num])))) (COND (p + (q + 1) <= i ∧ i <= p + (q + r)) (vector_add (mbasis['N] (INSERT (i - q) EMPTY[num])) (geom_mul (mbasis['N] (INSERT (4 * i - 3 * p - q - 2) EMPTY[num])) (geom_mul (mbasis['N] (INSERT (4 * i - 3 * p - q - 1) EMPTY[num])) (mbasis['N] (INSERT (4 * i - 3 * p - q) EMPTY[num]))))) (vec[multivector('N)] 0))) ==> geom_mul (e i) (e i) = COND (1 <= i ∧ i <= p) (mbasis['N] EMPTY[num]) (COND (p + 1 <= i ∧ i <= p + q) (vector_neg (mbasis['N] EMPTY[num])) (vec[multivector('N)] 0))
  #|thm FINITE_POWERSET_CART_SUBSET_LEMMA = |- ∀ P : (num -> bool) -> (num -> bool) -> bool, ∀ m n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : prod(num -> bool, num -> bool), ∃ i j : num -> bool, SETSPEC `GEN%PVAR%1` (IN i (GSPEC (λ `GEN%PVAR%2` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (`..` 1 m)) s)) ∧ IN j (GSPEC (λ `GEN%PVAR%3` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%3` (SUBSET s (`..` 1 n)) s)) ∧ P i j) (i, j)))
  #|thm FINITE_CART_SUBSET_LEMMA1 = |- ∀ P : num -> num -> bool, ∀ m n m' n' : num, FINITE (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` m n) ∧ IN j (`..` m' n') ∧ P i j) (i, j)))
  #|thm pdimindex = |- ∀ s : 'A -> bool, pdimindex s = dimindex s - 1
  #|thm PDIMINDEX_SUC_DIMINDEX = [s : 'A -> bool] |- dimindex s = pdimindex s + 1
  #|thm PDIMINDEX_LT_DIMINDEX = [s : 'A -> bool] |- pdimindex s < dimindex s
  #|thm PDIMINDEX_LE_IMP_DIMINDEX_LE = [s : '?1 -> bool] |- ∀ x : num, x <= pdimindex s ==> x <= dimindex s
  #|thm PDIMINDEX_UNIQUE = [n : num] |- HAS_SIZE UNIV['A] (n + 1) ==> pdimindex UNIV['A] = n
  #|thm HAS_PSEUDO_SIZE_0 = |- HAS_SIZE UNIV[Zero] (0 + 1)
  #|thm HAS_PSEUDO_SIZE_1 = |- HAS_SIZE UNIV[One] (1 + 1)
  #|thm HAS_PSEUDO_SIZE_2 = |- HAS_SIZE UNIV[Two] (2 + 1)
  #|thm HAS_PSEUDO_SIZE_3 = |- HAS_SIZE UNIV[Three] (3 + 1)
  #|thm HAS_PSEUDO_SIZE_4 = |- HAS_SIZE UNIV[Four] (4 + 1)
  #|thm PDIMINDEX_0 = |- pdimindex UNIV[Zero] = 0
  #|thm PDIMINDEX_1 = |- pdimindex UNIV[One] = 1
  #|thm PDIMINDEX_2 = |- pdimindex UNIV[Two] = 2
  #|thm PDIMINDEX_3 = |- pdimindex UNIV[Three] = 3
  #|thm PDIMINDEX_4 = |- pdimindex UNIV[Four] = 4
  #|thm trip_fin_sum_tybij = |- (∀ a : trip_fin_sum('P, 'Q, 'R), mk_trip_fin_sum['P, 'Q, 'R] (dest_trip_fin_sum a) = a) ∧ (∀ r : num, IN r (`..` 1 (COND (1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) 1)) <=> dest_trip_fin_sum (mk_trip_fin_sum['P, 'Q, 'R] r) = r)
  #|thm TRIPLE_FINITE_SUM_IMAGE = |- UNIV[trip_fin_sum('P, 'Q, 'R)] = IMAGE mk_trip_fin_sum['P, 'Q, 'R] (`..` 1 (COND (1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) 1))
  #|thm DIMINDEX_HAS_SIZE_TRIPLE_FINITE_SUM = |- HAS_SIZE UNIV[trip_fin_sum('P, 'Q, 'R)] (COND (1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) 1)
  #|thm DIMINDEX_TRIPLE_FINITE_SUM = |- dimindex UNIV[trip_fin_sum('P, 'Q, 'R)] = COND (1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) 1
  #|thm geomalg_tybij_th = |- ∃ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))
  #|thm geomalg_tybij = |- (∀ a : geomalg('P, 'Q, 'R), mk_geomalg['P, 'Q, 'R] (dest_geomalg a) = a) ∧ (∀ r : num -> bool, SUBSET r (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) <=> dest_geomalg (mk_geomalg['P, 'Q, 'R] r) = r)
  #|thm GEOMALG_IMAGE = |- UNIV[geomalg('P, 'Q, 'R)] = IMAGE mk_geomalg['P, 'Q, 'R] (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s))
  #|thm HAS_SIZE_GEOMALG = |- HAS_SIZE UNIV[geomalg('P, 'Q, 'R)] (EXP 2 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))
  #|thm FINITE_GEOMALG = |- FINITE UNIV[geomalg('P, 'Q, 'R)]
  #|thm DIMINDEX_GEOMALG = |- dimindex UNIV[geomalg('P, 'Q, 'R)] = EXP 2 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))
  #|thm DEST_MK_GEOMALG = |- ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> dest_geomalg (mk_geomalg['P, 'Q, 'R] s) = s
  #|thm FORALL_GEOMALG = [P : geomalg('P, 'Q, 'R) -> bool] |- (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> P (mk_geomalg['P, 'Q, 'R] s)) <=> (∀ m : geomalg('P, 'Q, 'R), P m)
  #|thm setindex = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), ∀ s : num -> bool, setindex x s = `$` x (setcode s)
  #|thm lambdaset = |- ∀ g : (num -> bool) -> real, lambdaset['P, 'Q, 'R] g = lambda[real, geomalg('P, 'Q, 'R)] (λ i : num, g (codeset i))
  #|thm GEOMALG_EQ = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), x = y <=> (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex x s = setindex y s)
  #|thm GEOMALG_BETA = [g : (num -> bool) -> real] |- ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (lambdaset['P, 'Q, 'R] g) s = g s
  #|thm GEOMALG_UNIQUE = |- ∀ m : cart(real, geomalg('P, 'Q, 'R)), ∀ g : (num -> bool) -> real, (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex m s = g s) ==> lambdaset['P, 'Q, 'R] g = m
  #|thm GEOMALG_ETA = [m : cart(real, geomalg('?1, '?2, '?3))] |- lambdaset['?1, '?2, '?3] (λ s : num -> bool, setindex m s) = m
  #|thm GEOMALG_ADD_COMPONENT = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (vector_add x y) s = real_add (setindex x s) (setindex y s)
  #|thm GEOMALG_MUL_COMPONENT = |- ∀ c : real, ∀ x : cart(real, geomalg('P, 'Q, 'R)), ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (`%` c x) s = real_mul c (setindex x s)
  #|thm GEOMALG_VEC_COMPONENT = |- ∀ k : num, ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (vec[geomalg('P, 'Q, 'R)] k) s = real_of_num k
  #|thm GEOMALG_VSUM_COMPONENT = |- ∀ f : 'A -> cart(real, geomalg('P, 'Q, 'R)), ∀ t : 'A -> bool, ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (vsum t f) s = sum t (λ x : 'A, setindex (f x) s)
  #|thm GEOMALG_VSUM = |- ∀ t : '?1 -> bool, ∀ f : '?1 -> cart(real, geomalg('?2, '?3, '?4)), vsum t f = lambdaset['?2, '?3, '?4] (λ s : num -> bool, sum t (λ x : '?1, setindex (f x) s))
  #|thm mvbasis = |- ∀ i : num -> bool, mvbasis['?1, '?2, '?3] i = lambdaset['?1, '?2, '?3] (λ s : num -> bool, COND (i = s) (real_of_num 1) (real_of_num 0))
  #|thm MVBASIS_COMPONENT = |- ∀ s t : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> setindex (mvbasis['P, 'Q, 'R] t) s = COND (s = t) (real_of_num 1) (real_of_num 0)
  #|thm MVBASIS_EQ_0 = |- ∀ s : num -> bool, mvbasis['P, 'Q, 'R] s = vec[geomalg('P, 'Q, 'R)] 0 <=> ¬SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))
  #|thm MVBASIS_NONZERO = |- ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> ¬(mvbasis['P, 'Q, 'R] s = vec[geomalg('P, 'Q, 'R)] 0)
  #|thm MVBASIS_EXPANSION = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, `%` (setindex x s) (mvbasis['P, 'Q, 'R] s)) = x
  #|thm SPAN_MVBASIS = |- span (GSPEC (λ `GEN%PVAR%1` : cart(real, geomalg('P, 'Q, 'R)), ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (mvbasis['P, 'Q, 'R] s))) = UNIV[cart(real, geomalg('P, 'Q, 'R))]
  #|thm MVBASIS_BASIS = [s : num -> bool] |- SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> mvbasis['P, 'Q, 'R] s = basis[geomalg('P, 'Q, 'R)] (setcode s)
  #|thm MVBASIS_INJ = |- ∀ s t : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ mvbasis['P, 'Q, 'R] s = mvbasis['P, 'Q, 'R] t ==> s = t
  #|thm MVBASIS_INJ_SING = |- ∀ i j : num, IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num]) = mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num]) ==> i = j
  #|thm DOT_MVBASIS = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> dot (mvbasis['P, 'Q, 'R] s) x = setindex x s ∧ dot x (mvbasis['P, 'Q, 'R] s) = setindex x s
  #|thm DOT_MVBASIS_MVBASIS = |- ∀ s t : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> dot (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (s = t) (real_of_num 1) (real_of_num 0)
  #|thm DOT_MVBASIS_MVBASIS_UNEQUAL = |- ∀ s t : num -> bool, ¬(s = t) ==> dot (mvbasis['?1, '?2, '?3] s) (mvbasis['?1, '?2, '?3] t) = real_of_num 0
  #|thm IN_SPAN_IMAGE_MVBASIS = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), ∀ s : (num -> bool) -> bool, IN x (span (IMAGE mvbasis['P, 'Q, 'R] s)) <=> (∀ t : num -> bool, SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬IN t s ==> setindex x t = real_of_num 0)
  #|thm INDEPENDENT_STDMVBASIS = |- independent (GSPEC (λ `GEN%PVAR%1` : cart(real, geomalg('P, 'Q, 'R)), ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (mvbasis['P, 'Q, 'R] s)))
  #|thm INDEPENDENT_STDMVBASIS_SING = |- independent (GSPEC (λ `GEN%PVAR%1` : cart(real, geomalg('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num]))))
  #|thm NORM_MVBASIS = |- ∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> vector_norm (mvbasis['P, 'Q, 'R] s) = real_of_num 1
  #|thm LINEAR_EQ_MVBASIS = |- ∀ f g : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, 'N), ∀ b : '?1, ∀ s : '?2, linear f ∧ linear g ∧ (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> f (mvbasis['P, 'Q, 'R] s) = g (mvbasis['P, 'Q, 'R] s)) ==> f = g
  #|thm BILINEAR_EQ_MVBASIS = |- ∀ f g : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('`P'`, '`Q'`, '`R'`)) -> cart(real, 'N), ∀ b : '?1, ∀ s : '?2, bilinear f ∧ bilinear g ∧ (∀ s t : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['`P'`] + (pdimindex UNIV['`Q'`] + pdimindex UNIV['`R'`]))) ==> f (mvbasis['P, 'Q, 'R] s) (mvbasis['`P'`, '`Q'`, '`R'`] t) = g (mvbasis['P, 'Q, 'R] s) (mvbasis['`P'`, '`Q'`, '`R'`] t)) ==> f = g
  #|thm MVBASIS_EXTENSION = |- ∀ P : cart(real, geomalg('P, 'Q, 'R)) -> bool, (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> P (mvbasis['P, 'Q, 'R] s)) ∧ (∀ c : real, ∀ x : cart(real, geomalg('P, 'Q, 'R)), P x ==> P (`%` c x)) ∧ (∀ x y : cart(real, geomalg('P, 'Q, 'R)), P x ∧ P y ==> P (vector_add x y)) ==> (∀ x : cart(real, geomalg('P, 'Q, 'R)), P x)
  #|thm multivect = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), multivect x = vsum (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (λ i : num, `%` (`$` x i) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])))
  #|thm LINEAR_MULTIVECT = |- linear multivect['P, 'Q, 'R]
  #|thm MULTIVECT_ADD = |- ∀ x y : cart(real, trip_fin_sum('P, 'Q, 'R)), multivect (vector_add x y) = vector_add (multivect x) (multivect y)
  #|thm MULTIVECT_MUL = |- ∀ c : real, ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), multivect (`%` c x) = `%` c (multivect x)
  #|thm MULTIVECT_0 = |- multivect (vec[trip_fin_sum('P, 'Q, 'R)] 0) = vec[geomalg('P, 'Q, 'R)] 0
  #|thm MULTIVECT_BASIS = |- ∀ i : num, multivect (basis[trip_fin_sum('P, 'Q, 'R)] i) = mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])
  #|thm MULTIVECT_EQ_0 = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), 1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]) ==> (x = vec[trip_fin_sum('P, 'Q, 'R)] 0 <=> multivect x = vec[geomalg('P, 'Q, 'R)] 0)
  #|thm MULTIVECT_EQ = |- ∀ x y : cart(real, trip_fin_sum('P, 'Q, 'R)), 1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]) ==> (x = y <=> multivect x = multivect y)
  #|thm multivectorga = |- ∀ p : cart(real, geomalg('P, 'Q, 'R)), ∀ k : num, multivectorga k p <=> (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬(setindex p s = real_of_num 0) ==> HAS_SIZE s k)
  #|thm FORALL_MULTIVECTORGA_VEC0 = |- ∀ k : num, multivectorga k (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm grade_geomalg = |- ∀ k : num, ∀ p : cart(real, geomalg('P, 'Q, 'R)), grade_geomalg k p = lambdaset['P, 'Q, 'R] (λ s : num -> bool, COND (HAS_SIZE s k) (setindex p s) (real_of_num 0))
  #|thm GEOMALG_GRADE = |- ∀ k : num, ∀ x : cart(real, geomalg('?1, '?2, '?3)), multivectorga k (grade_geomalg k x)
  #|thm GRADE_ADD_GEOMALG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), ∀ k : num, grade_geomalg k (vector_add x y) = vector_add (grade_geomalg k x) (grade_geomalg k y)
  #|thm GRADE_CMUL_GEOMALG = |- ∀ c : real, ∀ x : cart(real, geomalg('?1, '?2, '?3)), ∀ k : num, grade_geomalg k (`%` c x) = `%` c (grade_geomalg k x)
  #|thm SYMDIFF = |- ∀ t s : '?1 -> bool, SYMDIFF s t = UNION (DIFF s t) (DIFF t s)
  #|thm SYMDIFF_EMPTY = |- (∀ s : '?1 -> bool, SYMDIFF s EMPTY['?1] = s) ∧ (∀ s : '?2 -> bool, SYMDIFF EMPTY['?2] s = s)
  #|thm SYMDIFF_COMM = |- ∀ s t : '?1 -> bool, SYMDIFF s t = SYMDIFF t s
  #|thm SYMDIFF_SUBSET = |- ∀ s t u : '?1 -> bool, SUBSET s u ∧ SUBSET t u ==> SUBSET (SYMDIFF s t) u
  #|thm SYMDIFF_ASSOC = |- ∀ s t u : '?1 -> bool, SYMDIFF s (SYMDIFF t u) = SYMDIFF (SYMDIFF s t) u
  #|thm Productga_DEF = |- ∀ sgn : (num -> bool) -> (num -> bool) -> real, ∀ x y : cart(real, geomalg('P, 'Q, 'R)), Productga sgn x y = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, vsum (GSPEC (λ `GEN%PVAR%2` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ t : num -> bool, `%` (real_mul (sgn s t) (real_mul (setindex x s) (setindex y t))) (mvbasis['P, 'Q, 'R] (SYMDIFF s t))))
  #|thm BILINEAR_PRODUCTGA = |- ∀ sgn : (num -> bool) -> (num -> bool) -> real, bilinear (Productga['?1, '?2, '?3] sgn)
  #|thm PRODUCTGA_LADD = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), Productga sgn (vector_add x y) z = vector_add (Productga sgn x z) (Productga sgn y z)
  #|thm PRODUCTGA_RADD = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), Productga sgn x (vector_add y z) = vector_add (Productga sgn x y) (Productga sgn x z)
  #|thm PRODUCTGA_LMUL = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), Productga sgn (`%` c x) y = `%` c (Productga sgn x y)
  #|thm PRODUCTGA_RMUL = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), Productga sgn x (`%` c y) = `%` c (Productga sgn x y)
  #|thm PRODUCTGA_LNEG = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), Productga sgn (vector_neg x) y = vector_neg (Productga sgn x y)
  #|thm PRODUCTGA_RNEG = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), Productga sgn x (vector_neg y) = vector_neg (Productga sgn x y)
  #|thm PRODUCTGA_LZERO = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), Productga sgn (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm PRODUCTGA_RZERO = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), Productga sgn x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm PRODUCTGA_ASSOCIATIVE = |- ∀ sgn1 sgn2 : (num -> bool) -> (num -> bool) -> real, (∀ s t u : num -> bool, real_mul (sgn1 t u) (sgn2 s (SYMDIFF t u)) = real_mul (sgn2 s t) (sgn1 (SYMDIFF s t) u)) ==> (∀ x y z : cart(real, geomalg('P, 'Q, 'R)), Productga sgn2 x (Productga sgn1 y z) = Productga sgn1 (Productga sgn2 x y) z)
  #|thm geomga_mul = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x y = Productga (λ s t : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) x y
  #|thm BILINEAR_GEOMGA = |- bilinear geomga_mul['?1, '?2, '?3]
  #|thm GEOMGA_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (vector_add x y) z = vector_add (geomga_mul x z) (geomga_mul y z)
  #|thm GEOMGA_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), geomga_mul x (vector_add y z) = vector_add (geomga_mul x y) (geomga_mul x z)
  #|thm GEOMGA_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (`%` c x) y = `%` c (geomga_mul x y)
  #|thm GEOMGA_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), geomga_mul x (`%` c y) = `%` c (geomga_mul x y)
  #|thm GEOMGA_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (vector_neg x) y = vector_neg (geomga_mul x y)
  #|thm GEOMGA_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), geomga_mul x (vector_neg y) = vector_neg (geomga_mul x y)
  #|thm GEOMGA_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm GEOMGA_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), geomga_mul x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm GEOMGA_ASSOC = |- ∀ x y z : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x (geomga_mul y z) = geomga_mul (geomga_mul x y) z
  #|thm outerga = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), outerga x y = Productga (λ s t : num -> bool, COND (¬(INTER s t = EMPTY[num])) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) x y
  #|thm BILINEAR_OUTERGA = |- bilinear outerga['?1, '?2, '?3]
  #|thm OUTERGA_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), outerga (vector_add x y) z = vector_add (outerga x z) (outerga y z)
  #|thm OUTERGA_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), outerga x (vector_add y z) = vector_add (outerga x y) (outerga x z)
  #|thm OUTERGA_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), outerga (`%` c x) y = `%` c (outerga x y)
  #|thm OUTERGA_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), outerga x (`%` c y) = `%` c (outerga x y)
  #|thm OUTERGA_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), outerga (vector_neg x) y = vector_neg (outerga x y)
  #|thm OUTERGA_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), outerga x (vector_neg y) = vector_neg (outerga x y)
  #|thm OUTERGA_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), outerga (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm OUTERGA_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), outerga x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm OUTERGA_ASSOC = |- ∀ x y z : cart(real, geomalg('P, 'Q, 'R)), outerga x (outerga y z) = outerga (outerga x y) z
  #|thm innerga = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), innerga x y = Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET s t ∧ ¬SUBSET t s) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) x y
  #|thm lcinner = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), lcinner x y = Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET s t) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) x y
  #|thm rcinner = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), rcinner x y = Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬SUBSET t s) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t))))))) x y
  #|thm scalarinner = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), scalarinner x y = Productga (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬(s = t)) (real_of_num 0) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) x y
  #|thm BILINEAR_INNERGA = |- bilinear innerga['?1, '?2, '?3]
  #|thm INNERGA_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), innerga (vector_add x y) z = vector_add (innerga x z) (innerga y z)
  #|thm INNERGA_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), innerga x (vector_add y z) = vector_add (innerga x y) (innerga x z)
  #|thm INNERGA_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), innerga (`%` c x) y = `%` c (innerga x y)
  #|thm INNERGA_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), innerga x (`%` c y) = `%` c (innerga x y)
  #|thm INNERGA_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), innerga (vector_neg x) y = vector_neg (innerga x y)
  #|thm INNERGA_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), innerga x (vector_neg y) = vector_neg (innerga x y)
  #|thm INNERGA_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), innerga (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm INNERGA_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), innerga x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm BILINEAR_LCINNER = |- bilinear lcinner['?1, '?2, '?3]
  #|thm LCINNER_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), lcinner (vector_add x y) z = vector_add (lcinner x z) (lcinner y z)
  #|thm LCINNER_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), lcinner x (vector_add y z) = vector_add (lcinner x y) (lcinner x z)
  #|thm LCINNER_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), lcinner (`%` c x) y = `%` c (lcinner x y)
  #|thm LCINNER_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), lcinner x (`%` c y) = `%` c (lcinner x y)
  #|thm LCINNER_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), lcinner (vector_neg x) y = vector_neg (lcinner x y)
  #|thm LCINNER_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), lcinner x (vector_neg y) = vector_neg (lcinner x y)
  #|thm LCINNER_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), lcinner (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm LCINNER_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), lcinner x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm BILINEAR_RCINNER = |- bilinear rcinner['?1, '?2, '?3]
  #|thm RCINNER_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), rcinner (vector_add x y) z = vector_add (rcinner x z) (rcinner y z)
  #|thm RCINNER_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), rcinner x (vector_add y z) = vector_add (rcinner x y) (rcinner x z)
  #|thm RCINNER_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), rcinner (`%` c x) y = `%` c (rcinner x y)
  #|thm RCINNER_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), rcinner x (`%` c y) = `%` c (rcinner x y)
  #|thm RCINNER_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), rcinner (vector_neg x) y = vector_neg (rcinner x y)
  #|thm RCINNER_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), rcinner x (vector_neg y) = vector_neg (rcinner x y)
  #|thm RCINNER_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), rcinner (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm RCINNER_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), rcinner x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm BILINEAR_SCALARINNER = |- bilinear scalarinner['?1, '?2, '?3]
  #|thm SCALARINNER_LADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), scalarinner (vector_add x y) z = vector_add (scalarinner x z) (scalarinner y z)
  #|thm SCALARINNER_RADD = |- ∀ x y z : cart(real, geomalg('?1, '?2, '?3)), scalarinner x (vector_add y z) = vector_add (scalarinner x y) (scalarinner x z)
  #|thm SCALARINNER_LMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), scalarinner (`%` c x) y = `%` c (scalarinner x y)
  #|thm SCALARINNER_RMUL = |- ∀ c : real, ∀ x y : cart(real, geomalg('?1, '?2, '?3)), scalarinner x (`%` c y) = `%` c (scalarinner x y)
  #|thm SCALARINNER_LNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), scalarinner (vector_neg x) y = vector_neg (scalarinner x y)
  #|thm SCALARINNER_RNEG = |- ∀ x y : cart(real, geomalg('?1, '?2, '?3)), scalarinner x (vector_neg y) = vector_neg (scalarinner x y)
  #|thm SCALARINNER_LZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), scalarinner (vec[geomalg('?1, '?2, '?3)] 0) x = vec[geomalg('?1, '?2, '?3)] 0
  #|thm SCALARINNER_RZERO = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), scalarinner x (vec[geomalg('?1, '?2, '?3)] 0) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm PRODUCTGA_MVBASIS = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ s t : num -> bool, Productga sgn (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (`%` (sgn s t) (mvbasis['P, 'Q, 'R] (SYMDIFF s t))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm PRODUCTGA_MVBASIS_SING = [sgn : (num -> bool) -> (num -> bool) -> real] |- ∀ i j : num, Productga sgn (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (`%` (sgn (INSERT i EMPTY[num]) (INSERT j EMPTY[num])) (mvbasis['P, 'Q, 'R] (SYMDIFF (INSERT i EMPTY[num]) (INSERT j EMPTY[num])))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm GEOM_MVBASIS = |- ∀ s t : num -> bool, geomga_mul (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (`%` (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) (mvbasis['P, 'Q, 'R] (SYMDIFF s t))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm INNER_MVBASIS = |- ∀ s t : num -> bool, innerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬(s = EMPTY[num]) ∧ ¬(t = EMPTY[num]) ∧ (SUBSET s t ∨ SUBSET t s)) (`%` (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j t ∧ i > j) (i, j))))) (real_mul (real_pow (real_neg (real_of_num 1)) (CARD (INTER (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q])) (INTER s t)))) (real_pow (real_of_num 0) (CARD (INTER (`..` (pdimindex UNIV['P] + (pdimindex UNIV['Q] + 1)) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) (INTER s t)))))) (mvbasis['P, 'Q, 'R] (SYMDIFF s t))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm GEOM_MVBASIS_SING = |- ∀ i j : num, geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) (COND (i = j) (COND (IN i (`..` 1 (pdimindex UNIV['P]))) (mvbasis['P, 'Q, 'R] EMPTY[num]) (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (vector_neg (mvbasis['P, 'Q, 'R] EMPTY[num])) (vec[geomalg('P, 'Q, 'R)] 0))) (COND (i < j) (mvbasis['P, 'Q, 'R] (INSERT i (INSERT j EMPTY[num]))) (vector_neg (mvbasis['P, 'Q, 'R] (INSERT i (INSERT j EMPTY[num])))))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm INNER_MVBASIS_SING = |- ∀ i j : num, innerga (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ i = j) (COND (IN i (`..` 1 (pdimindex UNIV['P]))) (mvbasis['P, 'Q, 'R] EMPTY[num]) (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (vector_neg (mvbasis['P, 'Q, 'R] EMPTY[num])) (vec[geomalg('P, 'Q, 'R)] 0))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm OUTER_MVBASIS = |- ∀ s t : num -> bool, outerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ SUBSET t (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ INTER s t = EMPTY[num]) (`%` (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j t ∧ i > j) (i, j))))) (mvbasis['P, 'Q, 'R] (UNION s t))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm OUTER_MVBASIS_SING = |- ∀ i j : num, outerga (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬(i = j)) (COND (i < j) (mvbasis['P, 'Q, 'R] (INSERT i (INSERT j EMPTY[num]))) (vector_neg (mvbasis['P, 'Q, 'R] (INSERT i (INSERT j EMPTY[num]))))) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm GEOM_OUTER_MVBASIS_EQ = |- ∀ s t : num -> bool, INTER s t = EMPTY[num] ==> geomga_mul (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = outerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t)
  #|thm MVBASIS_OUTER_GEOM = |- ∀ s t : num -> bool, outerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (INTER s t = EMPTY[num]) (geomga_mul (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t)) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm MVBASIS_INNER_GEOM = |- ∀ s t : num -> bool, innerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t) = COND (¬(s = EMPTY[num]) ∧ ¬(t = EMPTY[num]) ∧ (SUBSET s t ∨ SUBSET t s)) (geomga_mul (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t)) (vec[geomalg('P, 'Q, 'R)] 0)
  #|thm OUTER_GEOM_MVBASIS_LASSOC = |- ∀ s t u : num -> bool, INTER s u = EMPTY[num] ==> geomga_mul (mvbasis['P, 'Q, 'R] s) (outerga (mvbasis['P, 'Q, 'R] t) (mvbasis['P, 'Q, 'R] u)) = outerga (geomga_mul (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t)) (mvbasis['P, 'Q, 'R] u)
  #|thm OUTER_GEOM_MVBASIS_RASSOC = |- ∀ s t u : num -> bool, INTER s u = EMPTY[num] ==> geomga_mul (outerga (mvbasis['P, 'Q, 'R] s) (mvbasis['P, 'Q, 'R] t)) (mvbasis['P, 'Q, 'R] u) = outerga (mvbasis['P, 'Q, 'R] s) (geomga_mul (mvbasis['P, 'Q, 'R] t) (mvbasis['P, 'Q, 'R] u))
  #|thm OUTER_MVBASIS_SKEWSYM = |- ∀ i j : num, outerga (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) = vector_neg (outerga (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])))
  #|thm OUTER_MVBASIS_REFL = |- ∀ i : num, outerga (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])) = vec[geomalg('?1, '?2, '?3)] 0
  #|thm OUTER_MVBASIS_LSCALAR = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), outerga (mvbasis['?1, '?2, '?3] EMPTY[num]) x = x
  #|thm OUTER_MVBASIS_RSCALAR = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), outerga x (mvbasis['?1, '?2, '?3] EMPTY[num]) = x
  #|thm OUTER_MVBASIS_SING_EQ_0 = |- ∀ i j : num, outerga (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = vec[geomalg('P, 'Q, 'R)] 0 <=> ¬(IN i (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ IN j (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ ¬(i = j))
  #|thm MVBASIS_SPLIT = |- ∀ a : num, ∀ s : num -> bool, (∀ x : num, IN x s ==> a < x) ==> mvbasis['?1, '?2, '?3] (INSERT a s) = outerga (mvbasis['?1, '?2, '?3] (INSERT a EMPTY[num])) (mvbasis['?1, '?2, '?3] s)
  #|thm GEOM_MVBASIS_SKEWSYM = |- ∀ i j : num, geomga_mul (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) = COND (i = j) (geomga_mul (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num]))) (vector_neg (geomga_mul (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num]))))
  #|thm GEOM_MVBASIS_REFL = |- ∀ i : num, geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P]))) (mvbasis['P, 'Q, 'R] EMPTY[num]) (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (vector_neg (mvbasis['P, 'Q, 'R] EMPTY[num])) (vec[geomalg('P, 'Q, 'R)] 0))
  #|thm GEOM_MVBASIS_LID = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), geomga_mul (mvbasis['?1, '?2, '?3] EMPTY[num]) x = x
  #|thm GEOM_MVBASIS_RID = |- ∀ x : cart(real, geomalg('?1, '?2, '?3)), geomga_mul x (mvbasis['?1, '?2, '?3] EMPTY[num]) = x
  #|thm MVBASIS_SPLIT_GEOM = |- ∀ a : num, ∀ s : num -> bool, (∀ x : num, IN x s ==> a < x) ==> mvbasis['?1, '?2, '?3] (INSERT a s) = geomga_mul (mvbasis['?1, '?2, '?3] (INSERT a EMPTY[num])) (mvbasis['?1, '?2, '?3] s)
  #|thm INNER_MVBASIS_SKEWSYM = |- ∀ i j : num, innerga (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) = innerga (mvbasis['?1, '?2, '?3] (INSERT j EMPTY[num])) (mvbasis['?1, '?2, '?3] (INSERT i EMPTY[num]))
  #|thm INNER_MVBASIS_REFL = |- ∀ i : num, innerga (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P]))) (mvbasis['P, 'Q, 'R] EMPTY[num]) (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (vector_neg (mvbasis['P, 'Q, 'R] EMPTY[num])) (vec[geomalg('P, 'Q, 'R)] 0))
  #|thm swappair = |- ∀ p : prod('?1, '?2), swappair p = (SND p, FST p)
  #|thm VECTOR_GEOM_EQ_OUTER_ADD_INNER = |- ∀ x y : cart(real, trip_fin_sum('P, 'Q, 'R)), geomga_mul (multivect x) (multivect y) = vector_add (outerga (multivect x) (multivect y)) (innerga (multivect x) (multivect y))
  #|thm VECTOR_OUTERGA_SKEWSYM = |- ∀ x y : cart(real, trip_fin_sum('P, 'Q, 'R)), outerga (multivect x) (multivect y) = vector_neg (outerga (multivect y) (multivect x))
  #|thm VECTOR_OUTERGA_REFL = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), outerga (multivect x) (multivect x) = vec[geomalg('P, 'Q, 'R)] 0
  #|thm VECTOR_INNERGA_REFL = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), innerga (multivect x) (multivect x) = `%` (real_sub (sum (`..` 1 (pdimindex UNIV['P])) (λ i : num, real_mul (`$` x i) (`$` x i))) (sum (`..` 1 (pdimindex UNIV['Q])) (λ i : num, real_mul (`$` x (i + pdimindex UNIV['P])) (`$` x (i + pdimindex UNIV['P]))))) (mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm VECTOR_GEOMGA_INNER_REFL_EQ = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), geomga_mul (multivect x) (multivect x) = innerga (multivect x) (multivect x)
  #|thm VECTOR_GEOMGA_REFL = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), geomga_mul (multivect x) (multivect x) = `%` (real_sub (sum (`..` 1 (pdimindex UNIV['P])) (λ i : num, real_mul (`$` x i) (`$` x i))) (sum (`..` 1 (pdimindex UNIV['Q])) (λ i : num, real_mul (`$` x (i + pdimindex UNIV['P])) (`$` x (i + pdimindex UNIV['P]))))) (mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm OUTERGA_ACI = |- (∀ x y z : cart(real, geomalg('?1, '?2, '?3)), outerga (outerga x y) z = outerga x (outerga y z)) ∧ (∀ i j : num, i > j ==> outerga (mvbasis['?4, '?5, '?6] (INSERT i EMPTY[num])) (mvbasis['?4, '?5, '?6] (INSERT j EMPTY[num])) = `%` (real_neg (real_of_num 1)) (outerga (mvbasis['?4, '?5, '?6] (INSERT j EMPTY[num])) (mvbasis['?4, '?5, '?6] (INSERT i EMPTY[num])))) ∧ (∀ i j : num, ∀ x : cart(real, geomalg('?7, '?8, '?9)), i > j ==> outerga (mvbasis['?7, '?8, '?9] (INSERT i EMPTY[num])) (outerga (mvbasis['?7, '?8, '?9] (INSERT j EMPTY[num])) x) = `%` (real_neg (real_of_num 1)) (outerga (mvbasis['?7, '?8, '?9] (INSERT j EMPTY[num])) (outerga (mvbasis['?7, '?8, '?9] (INSERT i EMPTY[num])) x))) ∧ (∀ i : num, outerga (mvbasis['?10, '?11, '?12] (INSERT i EMPTY[num])) (mvbasis['?10, '?11, '?12] (INSERT i EMPTY[num])) = vec[geomalg('?10, '?11, '?12)] 0) ∧ (∀ i : num, ∀ x : cart(real, geomalg('?13, '?14, '?15)), outerga (mvbasis['?13, '?14, '?15] (INSERT i EMPTY[num])) (outerga (mvbasis['?13, '?14, '?15] (INSERT i EMPTY[num])) x) = vec[geomalg('?13, '?14, '?15)] 0) ∧ (∀ x : cart(real, geomalg('?16, '?17, '?18)), outerga (mvbasis['?16, '?17, '?18] EMPTY[num]) x = x) ∧ (∀ x : cart(real, geomalg('?19, '?20, '?21)), outerga x (mvbasis['?19, '?20, '?21] EMPTY[num]) = x)
  #|thm GEOM_ACI = |- (∀ x y z : cart(real, geomalg('P, 'Q, 'R)), geomga_mul (geomga_mul x y) z = geomga_mul x (geomga_mul y z)) ∧ (∀ i j : num, i > j ==> geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) = `%` (real_neg (real_of_num 1)) (geomga_mul (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])))) ∧ (∀ i j : num, ∀ x : cart(real, geomalg('P, 'Q, 'R)), i > j ==> geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (geomga_mul (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) x) = `%` (real_neg (real_of_num 1)) (geomga_mul (mvbasis['P, 'Q, 'R] (INSERT j EMPTY[num])) (geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) x))) ∧ (∀ i : num, geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) = COND (IN i (`..` 1 (pdimindex UNIV['P]))) (mvbasis['P, 'Q, 'R] EMPTY[num]) (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (`%` (real_neg (real_of_num 1)) (mvbasis['P, 'Q, 'R] EMPTY[num])) (vec[geomalg('P, 'Q, 'R)] 0))) ∧ (∀ i : num, ∀ x : cart(real, geomalg('P, 'Q, 'R)), geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) (geomga_mul (mvbasis['P, 'Q, 'R] (INSERT i EMPTY[num])) x) = COND (IN i (`..` 1 (pdimindex UNIV['P]))) x (COND (IN i (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))) (`%` (real_neg (real_of_num 1)) x) (vec[geomalg('P, 'Q, 'R)] 0))) ∧ (∀ x : cart(real, geomalg('P, 'Q, 'R)), geomga_mul (mvbasis['P, 'Q, 'R] EMPTY[num]) x = x) ∧ (∀ x : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x (mvbasis['P, 'Q, 'R] EMPTY[num]) = x) ∧ (∀ p : bool, ∀ x y z : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x (COND p y z) = COND p (geomga_mul x y) (geomga_mul x z))
  #|thm mvinvertible = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), mvinvertible x <=> (∃ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x' x = mvbasis['P, 'Q, 'R] EMPTY[num] ∧ geomga_mul x x' = mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm mvinverse = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), mvinverse x = `@` (λ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x' x = mvbasis['P, 'Q, 'R] EMPTY[num] ∧ geomga_mul x x' = mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm MVINVERTIBLE_MVINVERSE = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), mvinvertible x <=> geomga_mul (mvinverse x) x = mvbasis['P, 'Q, 'R] EMPTY[num] ∧ geomga_mul x (mvinverse x) = mvbasis['P, 'Q, 'R] EMPTY[num]
  #|thm MV_LEFT_RIGHT_INVERSE = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x y = mvbasis['P, 'Q, 'R] EMPTY[num] <=> geomga_mul y x = mvbasis['P, 'Q, 'R] EMPTY[num]
  #|thm MVINVERTIBLE_LEFT_INVERSE = [x : cart(real, geomalg('P, 'Q, 'R))] |- mvinvertible x <=> (∃ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x' x = mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm MVINVERTIBLE_RIGHT_INVERSE = [x : cart(real, geomalg('P, 'Q, 'R))] |- mvinvertible x <=> (∃ x' : cart(real, geomalg('P, 'Q, 'R)), geomga_mul x x' = mvbasis['P, 'Q, 'R] EMPTY[num])
  #|thm is_null = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), is_null x <=> innerga x x = vec[geomalg('P, 'Q, 'R)] 0
  #|thm MVINVERTIBLE_VECTOR_EQ = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), ¬is_null (multivect x) <=> mvinvertible (multivect x)
  #|thm MVINVERTIBLE_GEOM = |- ∀ a b : cart(real, geomalg('P, 'Q, 'R)), mvinvertible a ∧ mvinvertible b ==> mvinvertible (geomga_mul a b)
  #|thm MVINVERTIBLE_LMUL_EQ = |- ∀ a b x : cart(real, geomalg('P, 'Q, 'R)), mvinvertible x ==> (a = b <=> geomga_mul x a = geomga_mul x b)
  #|thm MVINVERTIBLE_EQ_LMUL = |- ∀ a b x : cart(real, geomalg('P, 'Q, 'R)), mvinvertible x ∧ geomga_mul x a = geomga_mul x b ==> a = b
  #|thm MVINVERSE_GEOM = |- ∀ a b : cart(real, geomalg('P, 'Q, 'R)), mvinvertible a ∧ mvinvertible b ==> geomga_mul (mvinverse b) (mvinverse a) = mvinverse (geomga_mul a b)
  #|thm outergamorphism = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), ∀ f : cart(real, trip_fin_sum('P, 'Q, 'R)) -> cart(real, trip_fin_sum('S, 'T, 'U)), outergamorphism f x = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, `%` (setindex x s) (seqiterate outerga['S, 'T, 'U] s (o multivect['S, 'T, 'U] (o f basis[trip_fin_sum('P, 'Q, 'R)]))))
  #|thm NEUTRAL_OUTERGA = |- neutral outerga['?1, '?2, '?3] = mvbasis['?1, '?2, '?3] EMPTY[num]
  #|thm NEUTRAL_GEOMGA = |- neutral geomga_mul['?1, '?2, '?3] = mvbasis['?1, '?2, '?3] EMPTY[num]
  #|thm OUTERMORPHISM_MVBASIS = |- ∀ f : cart(real, trip_fin_sum('P, 'Q, 'R)) -> cart(real, trip_fin_sum('S, 'T, 'U)), ∀ s : num -> bool, ∀ t : '?1, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ==> outergamorphism f (mvbasis['P, 'Q, 'R] s) = seqiterate outerga['S, 'T, 'U] s (o multivect['S, 'T, 'U] (o f basis[trip_fin_sum('P, 'Q, 'R)]))
  #|thm OUTERMORPHISM_MVBASIS_EMPTY = |- ∀ f : cart(real, trip_fin_sum('?1, '?2, '?3)) -> cart(real, trip_fin_sum('?4, '?5, '?6)), outergamorphism f (mvbasis['?1, '?2, '?3] EMPTY[num]) = mvbasis['?4, '?5, '?6] EMPTY[num]
  #|thm SEQITERATE_NUMSEG_IMAGE = |- ∀ n : num, ∀ op : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)), ∀ m p : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), seqiterate op (IMAGE (λ i : num, i + p) (`..` m n)) f = seqiterate op (`..` m n) (o f (λ i : num, i + p))
  #|thm SEQITERATE_NUMSEG_SUC = |- ∀ n m : num, ∀ op : cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)) -> cart(real, geomalg('P, 'Q, 'R)), ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), (∀ x y z : cart(real, geomalg('P, 'Q, 'R)), op (op x y) z = op x (op y z) ∧ op (neutral op) x = x) ==> m <= SUC n ==> seqiterate op (`..` m (SUC n)) f = op (seqiterate op (`..` m n) f) (f (SUC n))
  #|thm SEQITERATE_OUTERGA_LREC = |- ∀ n m : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= n ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) f = outerga (f m) (seqiterate outerga['P, 'Q, 'R] (`..` (m + 1) n) f)
  #|thm SEQITERATE_OUTERGA_RREC = |- ∀ n m : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= SUC n ==> seqiterate outerga['P, 'Q, 'R] (`..` m (SUC n)) f = outerga (seqiterate outerga['P, 'Q, 'R] (`..` m n) f) (f (SUC n))
  #|thm SEQITERATE_GEOMGA_LREC = |- ∀ n m : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= n ==> seqiterate geomga_mul['P, 'Q, 'R] (`..` m n) f = geomga_mul (f m) (seqiterate geomga_mul['P, 'Q, 'R] (`..` (m + 1) n) f)
  #|thm SEQITERATE_GEOMGA_RREC = |- ∀ n m : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= SUC n ==> seqiterate geomga_mul['P, 'Q, 'R] (`..` m (SUC n)) f = geomga_mul (seqiterate geomga_mul['P, 'Q, 'R] (`..` m n) f) (f (SUC n))
  #|thm OUTER_SEQITERATE_SYM = |- ∀ n m : num, ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ f : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), m <= n ==> outerga (multivect x) (seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] f)) = `%` (real_pow (real_neg (real_of_num 1)) (n - m + 1)) (outerga (seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] f)) (multivect x))
  #|thm SEQITERATE_SPLIT_NUMSEG_OUTERGA = |- ∀ i m n : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= i ∧ i <= n ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) f = outerga (seqiterate outerga['P, 'Q, 'R] (`..` m i) f) (seqiterate outerga['P, 'Q, 'R] (`..` (i + 1) n) f)
  #|thm SEQITERATE_SPLIT_NUMSEG_GEOMGA = |- ∀ i m n : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), m <= i ∧ i <= n ==> seqiterate geomga_mul['P, 'Q, 'R] (`..` m n) f = geomga_mul (seqiterate geomga_mul['P, 'Q, 'R] (`..` m i) f) (seqiterate geomga_mul['P, 'Q, 'R] (`..` (i + 1) n) f)
  #|thm SEQITERATE_OUTERGA_SPLIT3 = |- ∀ i j m n : num, ∀ f : num -> cart(real, geomalg('P, 'Q, 'R)), 0 < i ∧ m <= i ∧ i <= n ∧ m <= j ∧ j <= n ∧ i < j ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) f = outerga (seqiterate outerga['P, 'Q, 'R] (`..` m (i - 1)) f) (outerga (f i) (outerga (seqiterate outerga['P, 'Q, 'R] (`..` (i + 1) (j - 1)) f) (outerga (f j) (seqiterate outerga['P, 'Q, 'R] (`..` (j + 1) n) f))))
  #|thm SEQITERATE_ZERO_OUTERGA = |- ∀ a : num -> cart(real, geomalg('P, 'Q, 'R)), ∀ i m n : num, m <= i ∧ i <= n ∧ a i = vec[geomalg('P, 'Q, 'R)] 0 ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) a = vec[geomalg('P, 'Q, 'R)] 0
  #|thm SEQITERATE_OUTERGA_NUMSEG_EQ = |- ∀ n m : num, ∀ f g : num -> cart(real, geomalg('P, 'Q, 'R)), (∀ x : num, m <= x ∧ x <= n ==> f x = g x) ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) f = seqiterate outerga['P, 'Q, 'R] (`..` m n) g
  #|thm SEQITERATE_IDENTICAL_OUTERGA = |- ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ i j m n : num, m <= i ∧ i <= n ∧ m <= j ∧ j <= n ∧ ¬(i = j) ∧ a i = a j ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a) = vec[geomalg('P, 'Q, 'R)] 0
  #|thm SEQITERATE_ADD_OUTERGA = |- ∀ a b : cart(real, geomalg('P, 'Q, 'R)), ∀ c : num -> cart(real, geomalg('P, 'Q, 'R)), ∀ k m n : num, m <= k ∧ k <= n ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ i : num, COND (i = k) (vector_add a b) (c i)) = vector_add (seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ i : num, COND (i = k) a (c i))) (seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ i : num, COND (i = k) b (c i)))
  #|thm SEQITERATE_MUL_OUTERGA = |- ∀ a : cart(real, geomalg('P, 'Q, 'R)), ∀ b : num -> cart(real, geomalg('P, 'Q, 'R)), ∀ c : real, ∀ k m n : num, m <= k ∧ k <= n ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ i : num, COND (i = k) (`%` c a) (b i)) = `%` c (seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ i : num, COND (i = k) a (b i)))
  #|thm SEQITERATE_OPERATION_OUTERGA = |- ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ c : real, ∀ i j m n : num, m <= i ∧ i <= n ∧ m <= j ∧ j <= n ∧ ¬(i = j) ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ k : num, COND (k = i) (vector_add (o multivect['P, 'Q, 'R] a i) (`%` c (o multivect['P, 'Q, 'R] a j))) (o multivect['P, 'Q, 'R] a k)) = seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a)
  #|thm SEQITERATE_SPAN_OUTERGA = |- ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ i m n : num, ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), m <= i ∧ i <= n ∧ IN x (span (GSPEC (λ `GEN%PVAR%1` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ j : num, SETSPEC `GEN%PVAR%1` (m <= j ∧ j <= n ∧ ¬(j = i)) (a j)))) ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (λ k : num, COND (k = i) (vector_add (o multivect['P, 'Q, 'R] a i) (multivect x)) (o multivect['P, 'Q, 'R] a k)) = seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a)
  #|thm SEQITERATE_DEPENDENT_OUTERGA = |- ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ m n : num, dependent (GSPEC (λ `GEN%PVAR%1` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` m n)) (a i))) ==> seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a) = vec[geomalg('P, 'Q, 'R)] 0
  #|thm SEQITERATE_OUTERGA_VSUM = |- ∀ m n : num, ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a) = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))) s)) (λ s : num -> bool, COND (CARD s = n + 1 - m) (`%` (setindex (seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a)) s) (mvbasis['P, 'Q, 'R] s)) (vec[geomalg('P, 'Q, 'R)] 0))
  #|thm SEQITERATE_OUTERGA_EQ_0 = |- ∀ m n : num, ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a) = vec[geomalg('P, 'Q, 'R)] 0 <=> (∀ s : num -> bool, SUBSET s (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R]))) ∧ CARD s = n + 1 - m ==> setindex (seqiterate outerga['P, 'Q, 'R] (`..` m n) (o multivect['P, 'Q, 'R] a)) s = real_of_num 0)
  #|thm reversionga = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), reversionga x = lambdaset['P, 'Q, 'R] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (setindex x s))
  #|thm REVERSION_MVBASIS = |- ∀ s : num -> bool, reversionga (mvbasis['?1, '?2, '?3] s) = `%` (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (mvbasis['?1, '?2, '?3] s)
  #|thm REVERSIONGA_LINEAR = |- (∀ x y : cart(real, geomalg('?1, '?2, '?3)), reversionga (vector_add x y) = vector_add (reversionga x) (reversionga y)) ∧ (∀ c : real, ∀ x : cart(real, geomalg('?4, '?5, '?6)), reversionga (`%` c x) = `%` c (reversionga x))
  #|thm REVERSION_VECTOR = |- ∀ x : cart(real, trip_fin_sum('P, 'Q, 'R)), multivect x = reversionga (multivect x)
  #|thm REVERSION_VECTOR_OUTER = |- ∀ x y : cart(real, trip_fin_sum('P, 'Q, 'R)), reversionga (outerga (multivect x) (multivect y)) = outerga (multivect y) (multivect x)
  #|thm REVERSION_MBASIS = |- ∀ s : num -> bool, reversionga (mvbasis['P, 'Q, 'R] s) = `%` (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (mvbasis['P, 'Q, 'R] s)
  #|thm EVEN_POW_EQ = |- ∀ m n : num, (EVEN n <=> EVEN m) ==> real_pow (real_neg (real_of_num 1)) n = real_pow (real_neg (real_of_num 1)) m
  #|thm REVERSION_OUTERGA = |- ∀ x y : cart(real, geomalg('P, 'Q, 'R)), reversionga (outerga x y) = outerga (reversionga y) (reversionga x)
  #|thm REVERSION_SEQITERATE_OUTERGA = |- ∀ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), ∀ k : num, reversionga (seqiterate outerga['P, 'Q, 'R] (`..` 1 k) (o multivect['P, 'Q, 'R] a)) = seqiterate outerga['P, 'Q, 'R] (`..` 1 k) (o multivect['P, 'Q, 'R] (o a (λ i : num, SUC k - i)))
  #|thm conjugation = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), conjugation x = lambdaset['P, 'Q, 'R] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2 + CARD (INTER s (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))))) (setindex x s))
  #|thm CONJUGATION_MVBASIS = |- ∀ s : num -> bool, conjugation (mvbasis['P, 'Q, 'R] s) = `%` (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2 + CARD (INTER s (`..` (pdimindex UNIV['P] + 1) (pdimindex UNIV['P] + pdimindex UNIV['Q]))))) (mvbasis['P, 'Q, 'R] s)
  #|thm CONJUGATION_LINEAR = |- (∀ x y : cart(real, geomalg('?1, '?2, '?3)), conjugation (vector_add x y) = vector_add (conjugation x) (conjugation y)) ∧ (∀ c : real, ∀ x : cart(real, geomalg('?4, '?5, '?6)), conjugation (`%` c x) = `%` c (conjugation x))
  #|thm blade = |- ∀ A : cart(real, geomalg('P, 'Q, 'R)), ∀ k : num, blade k A <=> (∃ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), independent (GSPEC (λ `GEN%PVAR%1` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 k)) (a i))) ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : cart(real, trip_fin_sum('P, 'Q, 'R)), ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 k)) (a i))) k ∧ A = seqiterate outerga['P, 'Q, 'R] (`..` 1 k) (o multivect['P, 'Q, 'R] a))
  #|thm is_blade = |- ∀ A : cart(real, geomalg('P, 'Q, 'R)), is_blade A <=> (∃ k : num, blade k A)
  #|thm pseudoscalar = |- pseudoscalar['P, 'Q, 'R] = mvbasis['P, 'Q, 'R] (`..` 1 (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])))
  #|thm is_versor = |- ∀ A : cart(real, geomalg('P, 'Q, 'R)), is_versor A <=> (∃ k : num, ∃ a : num -> cart(real, trip_fin_sum('P, 'Q, 'R)), (∀ i : num, IN i (`..` 1 k) ==> ¬is_null (multivect (a i))) ∧ A = seqiterate geomga_mul['P, 'Q, 'R] (`..` 1 k) (o multivect['P, 'Q, 'R] a))
  #|thm MVINVERTIBLE_VERSOR = |- ∀ x : cart(real, geomalg('P, 'Q, 'R)), is_versor x ==> mvinvertible x
  #|thm dual = |- ∀ x : cart(real, geomalg('P, 'Q, Zero)), dual x = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (pdimindex UNIV['P] + pdimindex UNIV['Q]))) s)) (λ s : num -> bool, innerga (`%` (setindex x s) (mvbasis['P, 'Q, Zero] s)) (mvinverse pseudoscalar['P, 'Q, Zero]))
  #|thm meet = |- ∀ A B : cart(real, geomalg('?1, '?2, Zero)), meet A B = innerga (dual A) B
  #|thm project = |- ∀ A B : cart(real, geomalg('?1, '?2, '?3)), project B A = geomga_mul (innerga A B) (mvinverse B)
  #|thm reject = |- ∀ A B : cart(real, geomalg('?1, '?2, '?3)), reject B A = geomga_mul (outerga A B) (mvinverse B)
  #|thm transform = |- ∀ x v : cart(real, geomalg('?1, '?2, '?3)), transform v x = geomga_mul v (geomga_mul x (mvinverse v))
  #|thm SUPERPOSE_TRANSFORM = |- ∀ x a b : cart(real, geomalg('?1, '?2, '?3)), is_versor a ∧ is_versor b ==> geomga_mul a (geomga_mul (geomga_mul b (geomga_mul x (mvinverse b))) (mvinverse a)) = geomga_mul (geomga_mul a b) (geomga_mul x (mvinverse (geomga_mul a b)))
  #|thm cross_product = |- ∀ u v : cart(real, trip_fin_sum(Three, Zero, Zero)), cross_product u v = dual (outerga (multivect u) (multivect v))
  #|
  #|state pair_def pdimindex
  #|state pair_def setindex
  #|state pair_def lambdaset
  #|state pair_def mvbasis
  #|state pair_def multivect
  #|state pair_def multivectorga
  #|state pair_def grade_geomalg
  #|state pair_def SYMDIFF
  #|state pair_def Productga_DEF
  #|state pair_def geomga_mul
  #|state pair_def outerga
  #|state pair_def innerga
  #|state pair_def lcinner
  #|state pair_def rcinner
  #|state pair_def scalarinner
  #|state pair_def swappair
  #|state pair_def mvinvertible
  #|state pair_def mvinverse
  #|state pair_def is_null
  #|state pair_def outergamorphism
  #|state pair_def reversionga
  #|state pair_def conjugation
  #|state pair_def blade
  #|state pair_def is_blade
  #|state pair_def pseudoscalar
  #|state pair_def is_versor
  #|state pair_def dual
  #|state pair_def meet
  #|state pair_def project
  #|state pair_def reject
  #|state pair_def transform
  #|state pair_def cross_product
  #|state tydef ("Zero", "mk_auto_define_finite_type_Zero", "dest_auto_define_finite_type_Zero") (|- ∃ x : num, IN x (`..` 1 (0 + 1))) (|- (∀ a : Zero, mk_auto_define_finite_type_Zero (dest_auto_define_finite_type_Zero a) = a) ∧ (∀ r : num, IN r (`..` 1 (0 + 1)) <=> dest_auto_define_finite_type_Zero (mk_auto_define_finite_type_Zero r) = r))
  #|state tydef ("One", "mk_auto_define_finite_type_One", "dest_auto_define_finite_type_One") (|- ∃ x : num, IN x (`..` 1 (1 + 1))) (|- (∀ a : One, mk_auto_define_finite_type_One (dest_auto_define_finite_type_One a) = a) ∧ (∀ r : num, IN r (`..` 1 (1 + 1)) <=> dest_auto_define_finite_type_One (mk_auto_define_finite_type_One r) = r))
  #|state tydef ("Two", "mk_auto_define_finite_type_Two", "dest_auto_define_finite_type_Two") (|- ∃ x : num, IN x (`..` 1 (2 + 1))) (|- (∀ a : Two, mk_auto_define_finite_type_Two (dest_auto_define_finite_type_Two a) = a) ∧ (∀ r : num, IN r (`..` 1 (2 + 1)) <=> dest_auto_define_finite_type_Two (mk_auto_define_finite_type_Two r) = r))
  #|state tydef ("Three", "mk_auto_define_finite_type_Three", "dest_auto_define_finite_type_Three") (|- ∃ x : num, IN x (`..` 1 (3 + 1))) (|- (∀ a : Three, mk_auto_define_finite_type_Three (dest_auto_define_finite_type_Three a) = a) ∧ (∀ r : num, IN r (`..` 1 (3 + 1)) <=> dest_auto_define_finite_type_Three (mk_auto_define_finite_type_Three r) = r))
  #|state tydef ("Four", "mk_auto_define_finite_type_Four", "dest_auto_define_finite_type_Four") (|- ∃ x : num, IN x (`..` 1 (4 + 1))) (|- (∀ a : Four, mk_auto_define_finite_type_Four (dest_auto_define_finite_type_Four a) = a) ∧ (∀ r : num, IN r (`..` 1 (4 + 1)) <=> dest_auto_define_finite_type_Four (mk_auto_define_finite_type_Four r) = r))
  #|state tydef ("trip_fin_sum", "mk_trip_fin_sum", "dest_trip_fin_sum") (|- ∃ x : num, IN x (`..` 1 (COND (1 <= pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) (pdimindex UNIV['P] + (pdimindex UNIV['Q] + pdimindex UNIV['R])) 1))) trip_fin_sum_tybij
  #|state tydef ("geomalg", "mk_geomalg", "dest_geomalg") geomalg_tybij_th geomalg_tybij

///|
fn init {
  @theory.register_interface("Geometric_Algebra/geometricalgebra", theory_interface)
}
