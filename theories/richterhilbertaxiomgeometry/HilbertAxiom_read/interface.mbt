// Checked-in human-readable theory interface for RichterHilbertAxiomGeometry/HilbertAxiom_read.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/richterhilbertaxiomgeometry/HilbertAxiom_read`.

///|
pub let theory_interface : String =
  #|theory "RichterHilbertAxiomGeometry/HilbertAxiom_read"
  #|
  #|type point/0
  #|
  #|const Between : point -> point -> point -> bool
  #|const Line : (point -> bool) -> bool
  #|const `===` : (point -> bool) -> (point -> bool) -> bool
  #|const NOTIN : '?1 -> ('?1 -> bool) -> bool
  #|const Open : prod(point, point) -> point -> bool
  #|const Collinear : point -> point -> point -> bool
  #|const same_side : prod(point, point) -> (point -> bool) -> bool
  #|const ray : point -> point -> point -> bool
  #|const ordered : point -> point -> point -> point -> bool
  #|const int_angle : point -> point -> point -> point -> bool
  #|const int_triangle : point -> point -> point -> point -> bool
  #|const Tetralateral : point -> point -> point -> point -> bool
  #|const Quadrilateral : point -> point -> point -> point -> bool
  #|const ConvexQuadrilateral : point -> point -> point -> point -> bool
  #|const seg : point -> point -> point -> bool
  #|const Segment : (point -> bool) -> bool
  #|const `<__` : (point -> bool) -> (point -> bool) -> bool
  #|const angle : point -> point -> point -> point -> bool
  #|const Angle : (point -> bool) -> bool
  #|const `<_ang` : (point -> bool) -> (point -> bool) -> bool
  #|const Ray : (point -> bool) -> bool
  #|const cong : prod(point, prod(point, point)) -> prod(point, prod(point, point)) -> bool
  #|const suppl : (point -> bool) -> (point -> bool) -> bool
  #|const Right : (point -> bool) -> bool
  #|const complement : ('?1 -> bool) -> '?1 -> bool
  #|const Convex : (point -> bool) -> bool
  #|const parallel : (point -> bool) -> (point -> bool) -> bool
  #|const Parallelogram : point -> point -> point -> point -> bool
  #|const int_circle : point -> point -> point -> bool
  #|const mu : (point -> bool) -> real
  #|
  #|def NOTIN['?1] = (λ _v1 : '?1, λ _v2 : '?1 -> bool, ¬IN _v1 _v2)
  #|def Open = (λ _v1 : prod(point, point), GSPEC (λ `GEN%PVAR%1` : point, ∃ X : point, SETSPEC `GEN%PVAR%1` (Between (FST _v1) X (SND _v1)) X))
  #|def Collinear = (λ _v1 _v2 _v3 : point, ∃ l : point -> bool, Line l ∧ IN _v1 l ∧ IN _v2 l ∧ IN _v3 l)
  #|def same_side = (λ _v1 : prod(point, point), λ _v2 : point -> bool, Line _v2 ∧ ¬(∃ X : point, IN X _v2 ∧ IN X (Open (FST _v1, SND _v1))))
  #|def ray = (λ _v1 _v2 : point, GSPEC (λ `GEN%PVAR%1` : point, ∃ X : point, SETSPEC `GEN%PVAR%1` (¬(_v1 = _v2) ∧ Collinear _v1 _v2 X ∧ NOTIN _v1 (Open (X, _v2))) X))
  #|def ordered = (λ _v1 _v2 _v3 _v4 : point, IN _v2 (Open (_v1, _v3)) ∧ IN _v2 (Open (_v1, _v4)) ∧ IN _v3 (Open (_v1, _v4)) ∧ IN _v3 (Open (_v2, _v4)))
  #|def int_angle = (λ _v1 _v2 _v3 : point, GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (¬Collinear _v1 _v2 _v3 ∧ (∃ a b : point -> bool, Line a ∧ IN _v2 a ∧ IN _v1 a ∧ Line b ∧ IN _v2 b ∧ IN _v3 b ∧ NOTIN P a ∧ NOTIN P b ∧ same_side (P, _v3) a ∧ same_side (P, _v1) b)) P))
  #|def int_triangle = (λ _v1 _v2 _v3 : point, GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (IN P (int_angle _v1 _v2 _v3) ∧ IN P (int_angle _v2 _v3 _v1) ∧ IN P (int_angle _v3 _v1 _v2)) P))
  #|def Tetralateral = (λ _v1 _v2 _v3 _v4 : point, ¬(_v1 = _v2) ∧ ¬(_v1 = _v3) ∧ ¬(_v1 = _v4) ∧ ¬(_v2 = _v3) ∧ ¬(_v2 = _v4) ∧ ¬(_v3 = _v4) ∧ ¬Collinear _v1 _v2 _v3 ∧ ¬Collinear _v2 _v3 _v4 ∧ ¬Collinear _v3 _v4 _v1 ∧ ¬Collinear _v4 _v1 _v2)
  #|def Quadrilateral = (λ _v1 _v2 _v3 _v4 : point, Tetralateral _v1 _v2 _v3 _v4 ∧ INTER (Open (_v1, _v2)) (Open (_v3, _v4)) = EMPTY[point] ∧ INTER (Open (_v2, _v3)) (Open (_v4, _v1)) = EMPTY[point])
  #|def ConvexQuadrilateral = (λ _v1 _v2 _v3 _v4 : point, Quadrilateral _v1 _v2 _v3 _v4 ∧ IN _v1 (int_angle _v2 _v3 _v4) ∧ IN _v2 (int_angle _v3 _v4 _v1) ∧ IN _v3 (int_angle _v4 _v1 _v2) ∧ IN _v4 (int_angle _v1 _v2 _v3))
  #|def seg = (λ _v1 _v2 : point, UNION (INSERT _v1 (INSERT _v2 EMPTY[point])) (Open (_v1, _v2)))
  #|def Segment = (λ _v1 : point -> bool, ∃ A B : point, _v1 = seg A B ∧ ¬(A = B))
  #|def `<__` = (λ _v1 _v2 : point -> bool, Segment _v1 ∧ (∃ C D X : point, _v2 = seg C D ∧ IN X (Open (C, D)) ∧ `===` _v1 (seg C X)))
  #|def angle = (λ _v1 _v2 _v3 : point, UNION (ray _v2 _v1) (ray _v2 _v3))
  #|def Angle = (λ _v1 : point -> bool, ∃ A O B : point, _v1 = angle A O B ∧ ¬Collinear A O B)
  #|def `<_ang` = (λ _v1 _v2 : point -> bool, Angle _v1 ∧ (∃ A O B G : point, ¬Collinear A O B ∧ _v2 = angle A O B ∧ IN G (int_angle A O B) ∧ `===` _v1 (angle A O G)))
  #|def Ray = (λ _v1 : point -> bool, ∃ O A : point, ¬(O = A) ∧ _v1 = ray O A)
  #|def cong = (λ _v1 _v2 : prod(point, prod(point, point)), ¬Collinear (FST _v1) (FST (SND _v1)) (SND (SND _v1)) ∧ ¬Collinear (FST _v2) (FST (SND _v2)) (SND (SND _v2)) ∧ `===` (seg (FST _v1) (FST (SND _v1))) (seg (FST _v2) (FST (SND _v2))) ∧ `===` (seg (FST _v1) (SND (SND _v1))) (seg (FST _v2) (SND (SND _v2))) ∧ `===` (seg (FST (SND _v1)) (SND (SND _v1))) (seg (FST (SND _v2)) (SND (SND _v2))) ∧ `===` (angle (FST _v1) (FST (SND _v1)) (SND (SND _v1))) (angle (FST _v2) (FST (SND _v2)) (SND (SND _v2))) ∧ `===` (angle (FST (SND _v1)) (SND (SND _v1)) (FST _v1)) (angle (FST (SND _v2)) (SND (SND _v2)) (FST _v2)) ∧ `===` (angle (SND (SND _v1)) (FST _v1) (FST (SND _v1))) (angle (SND (SND _v2)) (FST _v2) (FST (SND _v2))))
  #|def suppl = (λ _v1 _v2 : point -> bool, ∃ A O B A' : point, ¬Collinear A O B ∧ IN O (Open (A, A')) ∧ _v1 = angle A O B ∧ _v2 = angle B O A')
  #|def Right = (λ _v1 : point -> bool, ∃ beta : point -> bool, suppl _v1 beta ∧ `===` _v1 beta)
  #|def complement['?1] = (λ _v1 : '?1 -> bool, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ P : '?1, SETSPEC `GEN%PVAR%1` (NOTIN P _v1) P))
  #|def Convex = (λ _v1 : point -> bool, ∀ A B : point, IN A _v1 ∧ IN B _v1 ==> SUBSET (Open (A, B)) _v1)
  #|def parallel = (λ _v1 _v2 : point -> bool, Line _v1 ∧ Line _v2 ∧ INTER _v1 _v2 = EMPTY[point])
  #|def Parallelogram = (λ _v1 _v2 _v3 _v4 : point, Quadrilateral _v1 _v2 _v3 _v4 ∧ (∃ a b c d : point -> bool, Line a ∧ IN _v1 a ∧ IN _v2 a ∧ Line b ∧ IN _v2 b ∧ IN _v3 b ∧ Line c ∧ IN _v3 c ∧ IN _v4 d ∧ Line d ∧ IN _v4 d ∧ IN _v1 d ∧ parallel a c ∧ parallel b d))
  #|def int_circle = (λ _v1 _v2 : point, GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (¬(_v1 = _v2) ∧ (P = _v1 ∨ `<__` (seg _v1 P) (seg _v1 _v2))) P))
  #|
  #|axiom ∀ A B : point, ¬(A = B) ==> (∃! l : point -> bool, Line l ∧ IN A l ∧ IN B l)
  #|axiom ∀ l : point -> bool, Line l ==> (∃ A B : point, IN A l ∧ IN B l ∧ ¬(A = B))
  #|axiom ∃ A B C : point, ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ ¬Collinear A B C
  #|axiom ∀ A B C : point, Between A B C ==> ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ Between C B A ∧ Collinear A B C
  #|axiom ∀ A B : point, ¬(A = B) ==> (∃ C : point, Between A B C)
  #|axiom ∀ A B C : point, ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ Collinear A B C ==> (Between A B C ∨ Between B C A ∨ Between C A B) ∧ ¬(Between A B C ∧ Between B C A) ∧ ¬(Between A B C ∧ Between C A B) ∧ ¬(Between B C A ∧ Between C A B)
  #|axiom ∀ l : point -> bool, ∀ A B C : point, Line l ∧ ¬Collinear A B C ∧ NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ∧ (∃ X : point, IN X l ∧ Between A X C) ==> (∃ Y : point, IN Y l ∧ Between A Y B) ∨ (∃ Y : point, IN Y l ∧ Between B Y C)
  #|axiom ∀ s : point -> bool, ∀ O Z : point, Segment s ∧ ¬(O = Z) ==> (∃! P : point, IN P (DIFF (ray O Z) (INSERT O EMPTY[point])) ∧ `===` (seg O P) s)
  #|axiom [s : point -> bool] Segment s ==> `===` s s
  #|axiom [t : point -> bool, s : point -> bool] Segment s ∧ Segment t ∧ `===` s t ==> `===` t s
  #|axiom [t : point -> bool, s : point -> bool, u : point -> bool] Segment s ∧ Segment t ∧ Segment u ∧ `===` s t ∧ `===` t u ==> `===` s u
  #|axiom ∀ A B C A' B' C' : point, IN B (Open (A, C)) ∧ IN B' (Open (A', C')) ∧ `===` (seg A B) (seg A' B') ∧ `===` (seg B C) (seg B' C') ==> `===` (seg A C) (seg A' C')
  #|axiom ∀ alpha : point -> bool, ∀ O A : point, ∀ l : point -> bool, ∀ Y : point, Angle alpha ∧ ¬(O = A) ∧ Line l ∧ IN O l ∧ IN A l ∧ NOTIN Y l ==> (∃! r : point -> bool, Ray r ∧ (∃ B : point, ¬(O = B) ∧ r = ray O B ∧ NOTIN B l ∧ same_side (B, Y) l ∧ `===` (angle A O B) alpha))
  #|axiom [alpha : point -> bool] Angle alpha ==> `===` alpha alpha
  #|axiom [beta : point -> bool, alpha : point -> bool] Angle alpha ∧ Angle beta ∧ `===` alpha beta ==> `===` beta alpha
  #|axiom [beta : point -> bool, alpha : point -> bool, gamma : point -> bool] Angle alpha ∧ Angle beta ∧ Angle gamma ∧ `===` alpha beta ∧ `===` beta gamma ==> `===` alpha gamma
  #|axiom ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ∧ `===` (seg B A) (seg B' A') ∧ `===` (seg B C) (seg B' C') ∧ `===` (angle A B C) (angle A' B' C') ==> `===` (angle B C A) (angle B' C' A')
  #|axiom ∀ P : point, ∀ l : point -> bool, Line l ∧ NOTIN P l ==> (∃! m : point -> bool, Line m ∧ IN P m ∧ parallel m l)
  #|axiom ∀ alpha : point -> bool, Angle alpha ==> real_lt (real_of_num 0) (mu alpha) ∧ real_lt (mu alpha) (real_of_num 180)
  #|axiom ∀ alpha : point -> bool, Right alpha ==> mu alpha = real_of_num 90
  #|axiom ∀ alpha beta : point -> bool, Angle alpha ∧ Angle beta ∧ `===` alpha beta ==> mu alpha = mu beta
  #|axiom ∀ A O B P : point, IN P (int_angle A O B) ==> mu (angle A O B) = real_add (mu (angle A O P)) (mu (angle P O B))
  #|
  #|thm NOTIN = |- ∀ a : '?1, ∀ l : '?1 -> bool, NOTIN a l <=> ¬IN a l
  #|thm INTER_TENSOR = |- ∀ s s' t t' : '?1 -> bool, SUBSET s s' ∧ SUBSET t t' ==> SUBSET (INTER s t) (INTER s' t')
  #|thm Interval_DEF = |- ∀ A B : point, Open (A, B) = GSPEC (λ `GEN%PVAR%1` : point, ∃ X : point, SETSPEC `GEN%PVAR%1` (Between A X B) X)
  #|thm Collinear_DEF = |- ∀ A B C : point, Collinear A B C <=> (∃ l : point -> bool, Line l ∧ IN A l ∧ IN B l ∧ IN C l)
  #|thm SameSide_DEF = |- ∀ l : point -> bool, ∀ A B : point, same_side (A, B) l <=> Line l ∧ ¬(∃ X : point, IN X l ∧ IN X (Open (A, B)))
  #|thm Ray_DEF = |- ∀ A B : point, ray A B = GSPEC (λ `GEN%PVAR%1` : point, ∃ X : point, SETSPEC `GEN%PVAR%1` (¬(A = B) ∧ Collinear A B X ∧ NOTIN A (Open (X, B))) X)
  #|thm Ordered_DEF = |- ∀ A C B D : point, ordered A B C D <=> IN B (Open (A, C)) ∧ IN B (Open (A, D)) ∧ IN C (Open (A, D)) ∧ IN C (Open (B, D))
  #|thm InteriorAngle_DEF = |- ∀ A O B : point, int_angle A O B = GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (¬Collinear A O B ∧ (∃ a b : point -> bool, Line a ∧ IN O a ∧ IN A a ∧ Line b ∧ IN O b ∧ IN B b ∧ NOTIN P a ∧ NOTIN P b ∧ same_side (P, B) a ∧ same_side (P, A) b)) P)
  #|thm InteriorTriangle_DEF = |- ∀ A B C : point, int_triangle A B C = GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (IN P (int_angle A B C) ∧ IN P (int_angle B C A) ∧ IN P (int_angle C A B)) P)
  #|thm Tetralateral_DEF = |- ∀ C D A B : point, Tetralateral A B C D <=> ¬(A = B) ∧ ¬(A = C) ∧ ¬(A = D) ∧ ¬(B = C) ∧ ¬(B = D) ∧ ¬(C = D) ∧ ¬Collinear A B C ∧ ¬Collinear B C D ∧ ¬Collinear C D A ∧ ¬Collinear D A B
  #|thm Quadrilateral_DEF = |- ∀ B C D A : point, Quadrilateral A B C D <=> Tetralateral A B C D ∧ INTER (Open (A, B)) (Open (C, D)) = EMPTY[point] ∧ INTER (Open (B, C)) (Open (D, A)) = EMPTY[point]
  #|thm ConvexQuad_DEF = |- ∀ D A B C : point, ConvexQuadrilateral A B C D <=> Quadrilateral A B C D ∧ IN A (int_angle B C D) ∧ IN B (int_angle C D A) ∧ IN C (int_angle D A B) ∧ IN D (int_angle A B C)
  #|thm Segment_DEF = |- ∀ A B : point, seg A B = UNION (INSERT A (INSERT B EMPTY[point])) (Open (A, B))
  #|thm SEGMENT = |- ∀ s : point -> bool, Segment s <=> (∃ A B : point, s = seg A B ∧ ¬(A = B))
  #|thm SegmentOrdering_DEF = |- ∀ t s : point -> bool, `<__` s t <=> Segment s ∧ (∃ C D X : point, t = seg C D ∧ IN X (Open (C, D)) ∧ `===` s (seg C X))
  #|thm Angle_DEF = |- ∀ A O B : point, angle A O B = UNION (ray O A) (ray O B)
  #|thm ANGLE = |- ∀ alpha : point -> bool, Angle alpha <=> (∃ A O B : point, alpha = angle A O B ∧ ¬Collinear A O B)
  #|thm AngleOrdering_DEF = |- ∀ beta alpha : point -> bool, `<_ang` alpha beta <=> Angle alpha ∧ (∃ A O B G : point, ¬Collinear A O B ∧ beta = angle A O B ∧ IN G (int_angle A O B) ∧ `===` alpha (angle A O G))
  #|thm RAY = |- ∀ r : point -> bool, Ray r <=> (∃ O A : point, ¬(O = A) ∧ r = ray O A)
  #|thm TriangleCong_DEF = |- ∀ A B C A' B' C' : point, cong (A, B, C) (A', B', C') <=> ¬Collinear A B C ∧ ¬Collinear A' B' C' ∧ `===` (seg A B) (seg A' B') ∧ `===` (seg A C) (seg A' C') ∧ `===` (seg B C) (seg B' C') ∧ `===` (angle A B C) (angle A' B' C') ∧ `===` (angle B C A) (angle B' C' A') ∧ `===` (angle C A B) (angle C' A' B')
  #|thm SupplementaryAngles_DEF = |- ∀ alpha beta : point -> bool, suppl alpha beta <=> (∃ A O B A' : point, ¬Collinear A O B ∧ IN O (Open (A, A')) ∧ alpha = angle A O B ∧ beta = angle B O A')
  #|thm RightAngle_DEF = |- ∀ alpha : point -> bool, Right alpha <=> (∃ beta : point -> bool, suppl alpha beta ∧ `===` alpha beta)
  #|thm PlaneComplement_DEF = |- ∀ alpha : '?1 -> bool, complement alpha = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ P : '?1, SETSPEC `GEN%PVAR%1` (NOTIN P alpha) P)
  #|thm CONVEX = |- ∀ alpha : point -> bool, Convex alpha <=> (∀ A B : point, IN A alpha ∧ IN B alpha ==> SUBSET (Open (A, B)) alpha)
  #|thm PARALLEL = |- ∀ l k : point -> bool, parallel l k <=> Line l ∧ Line k ∧ INTER l k = EMPTY[point]
  #|thm Parallelogram_DEF = |- ∀ A B C D : point, Parallelogram A B C D <=> Quadrilateral A B C D ∧ (∃ a b c d : point -> bool, Line a ∧ IN A a ∧ IN B a ∧ Line b ∧ IN B b ∧ IN C b ∧ Line c ∧ IN C c ∧ IN D d ∧ Line d ∧ IN D d ∧ IN A d ∧ parallel a c ∧ parallel b d)
  #|thm InteriorCircle_DEF = |- ∀ O R : point, int_circle O R = GSPEC (λ `GEN%PVAR%1` : point, ∃ P : point, SETSPEC `GEN%PVAR%1` (¬(O = R) ∧ (P = O ∨ `<__` (seg O P) (seg O R))) P)
  #|thm I1 = |- ∀ A B : point, ¬(A = B) ==> (∃! l : point -> bool, Line l ∧ IN A l ∧ IN B l)
  #|thm I2 = |- ∀ l : point -> bool, Line l ==> (∃ A B : point, IN A l ∧ IN B l ∧ ¬(A = B))
  #|thm I3 = |- ∃ A B C : point, ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ ¬Collinear A B C
  #|thm B1 = |- ∀ A B C : point, Between A B C ==> ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ Between C B A ∧ Collinear A B C
  #|thm B2 = |- ∀ A B : point, ¬(A = B) ==> (∃ C : point, Between A B C)
  #|thm B3 = |- ∀ A B C : point, ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ Collinear A B C ==> (Between A B C ∨ Between B C A ∨ Between C A B) ∧ ¬(Between A B C ∧ Between B C A) ∧ ¬(Between A B C ∧ Between C A B) ∧ ¬(Between B C A ∧ Between C A B)
  #|thm B4 = |- ∀ l : point -> bool, ∀ A B C : point, Line l ∧ ¬Collinear A B C ∧ NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ∧ (∃ X : point, IN X l ∧ Between A X C) ==> (∃ Y : point, IN Y l ∧ Between A Y B) ∨ (∃ Y : point, IN Y l ∧ Between B Y C)
  #|thm C1 = |- ∀ s : point -> bool, ∀ O Z : point, Segment s ∧ ¬(O = Z) ==> (∃! P : point, IN P (DIFF (ray O Z) (INSERT O EMPTY[point])) ∧ `===` (seg O P) s)
  #|thm C2Reflexive = [s : point -> bool] |- Segment s ==> `===` s s
  #|thm C2Symmetric = [t : point -> bool, s : point -> bool] |- Segment s ∧ Segment t ∧ `===` s t ==> `===` t s
  #|thm C2Transitive = [t : point -> bool, s : point -> bool, u : point -> bool] |- Segment s ∧ Segment t ∧ Segment u ∧ `===` s t ∧ `===` t u ==> `===` s u
  #|thm C3 = |- ∀ A B C A' B' C' : point, IN B (Open (A, C)) ∧ IN B' (Open (A', C')) ∧ `===` (seg A B) (seg A' B') ∧ `===` (seg B C) (seg B' C') ==> `===` (seg A C) (seg A' C')
  #|thm C4 = |- ∀ alpha : point -> bool, ∀ O A : point, ∀ l : point -> bool, ∀ Y : point, Angle alpha ∧ ¬(O = A) ∧ Line l ∧ IN O l ∧ IN A l ∧ NOTIN Y l ==> (∃! r : point -> bool, Ray r ∧ (∃ B : point, ¬(O = B) ∧ r = ray O B ∧ NOTIN B l ∧ same_side (B, Y) l ∧ `===` (angle A O B) alpha))
  #|thm C5Reflexive = [alpha : point -> bool] |- Angle alpha ==> `===` alpha alpha
  #|thm C5Symmetric = [beta : point -> bool, alpha : point -> bool] |- Angle alpha ∧ Angle beta ∧ `===` alpha beta ==> `===` beta alpha
  #|thm C5Transitive = [beta : point -> bool, alpha : point -> bool, gamma : point -> bool] |- Angle alpha ∧ Angle beta ∧ Angle gamma ∧ `===` alpha beta ∧ `===` beta gamma ==> `===` alpha gamma
  #|thm C6 = |- ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ∧ `===` (seg B A) (seg B' A') ∧ `===` (seg B C) (seg B' C') ∧ `===` (angle A B C) (angle A' B' C') ==> `===` (angle B C A) (angle B' C' A')
  #|thm IN_Interval = |- ∀ A B X : point, IN X (Open (A, B)) <=> Between A X B
  #|thm IN_Ray = |- ∀ A B X : point, IN X (ray A B) <=> ¬(A = B) ∧ Collinear A B X ∧ NOTIN A (Open (X, B))
  #|thm IN_InteriorAngle = |- ∀ A O B P : point, IN P (int_angle A O B) <=> ¬Collinear A O B ∧ (∃ a b : point -> bool, Line a ∧ IN O a ∧ IN A a ∧ Line b ∧ IN O b ∧ IN B b ∧ NOTIN P a ∧ NOTIN P b ∧ same_side (P, B) a ∧ same_side (P, A) b)
  #|thm IN_InteriorTriangle = |- ∀ A B C P : point, IN P (int_triangle A B C) <=> IN P (int_angle A B C) ∧ IN P (int_angle B C A) ∧ IN P (int_angle C A B)
  #|thm IN_PlaneComplement = |- ∀ alpha : '?1 -> bool, ∀ P : '?1, IN P (complement alpha) <=> NOTIN P alpha
  #|thm IN_InteriorCircle = |- ∀ O R P : point, IN P (int_circle O R) <=> ¬(O = R) ∧ (P = O ∨ `<__` (seg O P) (seg O R))
  #|thm B1' = |- ∀ A B C : point, IN B (Open (A, C)) ==> ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ IN B (Open (C, A)) ∧ Collinear A B C
  #|thm B2' = |- ∀ A B : point, ¬(A = B) ==> (∃ C : point, IN B (Open (A, C)))
  #|thm B3' = |- ∀ A B C : point, ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C) ∧ Collinear A B C ==> (IN B (Open (A, C)) ∨ IN C (Open (B, A)) ∨ IN A (Open (C, B))) ∧ ¬(IN B (Open (A, C)) ∧ IN C (Open (B, A))) ∧ ¬(IN B (Open (A, C)) ∧ IN A (Open (C, B))) ∧ ¬(IN C (Open (B, A)) ∧ IN A (Open (C, B)))
  #|thm B4' = |- ∀ l : point -> bool, ∀ A B C : point, Line l ∧ ¬Collinear A B C ∧ NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ∧ (∃ X : point, IN X l ∧ IN X (Open (A, C))) ==> (∃ Y : point, IN Y l ∧ IN Y (Open (A, B))) ∨ (∃ Y : point, IN Y l ∧ IN Y (Open (B, C)))
  #|thm B4'' = |- ∀ l : point -> bool, ∀ A B C : point, Line l ∧ ¬Collinear A B C ∧ NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ∧ same_side (A, B) l ∧ same_side (B, C) l ==> same_side (A, C) l
  #|thm DisjointOneNotOther = |- ∀ l m : 'A -> bool, (∀ x : 'A, IN x m ==> NOTIN x l) <=> INTER l m = EMPTY['A]
  #|thm EquivIntersectionHelp = |- ∀ e x : 'A, ∀ l m : 'A -> bool, (INTER l m = INSERT x EMPTY['A] ∨ INTER m l = INSERT x EMPTY['A]) ∧ IN e (DIFF m (INSERT x EMPTY['A])) ==> NOTIN e l
  #|thm CollinearSymmetry = |- ∀ A B C : point, Collinear A B C ==> Collinear A C B ∧ Collinear B A C ∧ Collinear B C A ∧ Collinear C A B ∧ Collinear C B A
  #|thm ExistsNewPointOnLine = [l : point -> bool] |- ∀ P : point, Line l ∧ IN P l ==> (∃ Q : point, IN Q l ∧ ¬(P = Q))
  #|thm ExistsPointOffLine = |- ∀ l : point -> bool, Line l ==> (∃ Q : point, NOTIN Q l)
  #|thm BetweenLinear = |- ∀ A B C : point, ∀ m : point -> bool, Line m ∧ IN A m ∧ IN C m ∧ (IN B (Open (A, C)) ∨ IN C (Open (B, A)) ∨ IN A (Open (C, B))) ==> IN B m
  #|thm CollinearLinear = |- ∀ A B C : point, ∀ m : point -> bool, Line m ∧ IN A m ∧ IN C m ∧ (Collinear A B C ∨ Collinear B C A ∨ Collinear C A B) ∧ ¬(A = C) ==> IN B m
  #|thm NonCollinearImpliesDistinct = |- ∀ A B C : point, ¬Collinear A B C ==> ¬(A = B) ∧ ¬(A = C) ∧ ¬(B = C)
  #|thm NonCollinearRaa = |- ∀ A B C : point, ∀ l : point -> bool, ¬(A = C) ==> Line l ∧ IN A l ∧ IN C l ==> NOTIN B l ==> ¬Collinear A B C
  #|thm TwoSidesTriangle1Intersection = |- ∀ A B C Y : point, ¬Collinear A B C ∧ Collinear B C Y ∧ Collinear A C Y ==> Y = C
  #|thm OriginInRay = |- ∀ O Q : point, ¬(Q = O) ==> IN O (ray O Q)
  #|thm EndpointInRay = |- ∀ O Q : point, ¬(Q = O) ==> IN Q (ray O Q)
  #|thm I1Uniqueness = |- ∀ X : point, ∀ l m : point -> bool, Line l ∧ Line m ∧ ¬(l = m) ∧ IN X l ∧ IN X m ==> INTER l m = INSERT X EMPTY[point]
  #|thm DisjointLinesImplySameSide = |- ∀ l m : point -> bool, ∀ A B : point, Line l ∧ Line m ∧ IN A m ∧ IN B m ∧ INTER l m = EMPTY[point] ==> same_side (A, B) l
  #|thm EquivIntersection = |- ∀ A B X : point, ∀ l m : point -> bool, Line l ∧ Line m ∧ INTER l m = INSERT X EMPTY[point] ∧ IN A (DIFF m (INSERT X EMPTY[point])) ∧ IN B (DIFF m (INSERT X EMPTY[point])) ∧ NOTIN X (Open (A, B)) ==> same_side (A, B) l
  #|thm RayLine = |- ∀ O P : point, ∀ l : point -> bool, Line l ∧ IN O l ∧ IN P l ==> SUBSET (ray O P) l
  #|thm RaySameSide = |- ∀ l : point -> bool, ∀ O A P : point, Line l ∧ IN O l ∧ NOTIN A l ∧ IN P (DIFF (ray O A) (INSERT O EMPTY[point])) ==> NOTIN P l ∧ same_side (P, A) l
  #|thm IntervalRayEZ = |- ∀ A B C : point, IN B (Open (A, C)) ==> IN B (DIFF (ray A C) (INSERT A EMPTY[point])) ∧ IN C (DIFF (ray A B) (INSERT A EMPTY[point]))
  #|thm NoncollinearityExtendsToLine = |- ∀ A O B X : point, ¬Collinear A O B ==> Collinear O B X ∧ ¬(X = O) ==> ¬Collinear A O X
  #|thm SameSideReflexive = |- ∀ l : point -> bool, ∀ A : point, Line l ∧ NOTIN A l ==> same_side (A, A) l
  #|thm SameSideSymmetric = |- ∀ l : point -> bool, ∀ A B : point, Line l ∧ NOTIN A l ∧ NOTIN B l ==> same_side (A, B) l ==> same_side (B, A) l
  #|thm SameSideTransitive = |- ∀ l : point -> bool, ∀ A B C : point, Line l ==> NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ==> same_side (A, B) l ==> same_side (B, C) l ==> same_side (A, C) l
  #|thm ConverseCrossbar = |- ∀ O A B G : point, ¬Collinear A O B ∧ IN G (Open (A, B)) ==> IN G (int_angle A O B)
  #|thm InteriorUse = |- ∀ A O B P : point, ∀ a b : point -> bool, Line a ∧ IN O a ∧ IN A a ∧ Line b ∧ IN O b ∧ IN B b ==> IN P (int_angle A O B) ==> NOTIN P a ∧ NOTIN P b ∧ same_side (P, B) a ∧ same_side (P, A) b
  #|thm InteriorEZHelp = |- ∀ A O B P : point, IN P (int_angle A O B) ==> ¬(P = A) ∧ ¬(P = O) ∧ ¬(P = B) ∧ ¬Collinear A O P
  #|thm InteriorAngleSymmetry = |- ∀ A O B P : point, IN P (int_angle A O B) ==> IN P (int_angle B O A)
  #|thm InteriorWellDefined = |- ∀ A O B X P : point, IN P (int_angle A O B) ∧ IN X (DIFF (ray O B) (INSERT O EMPTY[point])) ==> IN P (int_angle A O X)
  #|thm WholeRayInterior = |- ∀ A O B X P : point, IN X (int_angle A O B) ∧ IN P (DIFF (ray O X) (INSERT O EMPTY[point])) ==> IN P (int_angle A O B)
  #|thm AngleOrdering = |- ∀ O A P Q : point, ∀ a : point -> bool, ¬(O = A) ==> Line a ∧ IN O a ∧ IN A a ==> NOTIN P a ∧ NOTIN Q a ==> same_side (P, Q) a ==> ¬Collinear P O Q ==> IN P (int_angle Q O A) ∨ IN Q (int_angle P O A)
  #|thm InteriorsDisjointSupplement = |- ∀ A O B A' : point, ¬Collinear A O B ∧ IN O (Open (A, A')) ==> INTER (int_angle B O A') (int_angle A O B) = EMPTY[point]
  #|thm InteriorReflectionInterior = |- ∀ A O B D A' : point, IN O (Open (A, A')) ∧ IN D (int_angle A O B) ==> IN B (int_angle D O A')
  #|thm Crossbar_THM = |- ∀ O A B D : point, IN D (int_angle A O B) ==> (∃ G : point, IN G (Open (A, B)) ∧ IN G (DIFF (ray O D) (INSERT O EMPTY[point])))
  #|thm AlternateConverseCrossbar = |- ∀ O A B G : point, Collinear A G B ∧ IN G (int_angle A O B) ==> IN G (Open (A, B))
  #|thm InteriorOpposite = |- ∀ A O B P : point, ∀ p : point -> bool, IN P (int_angle A O B) ==> Line p ∧ IN O p ∧ IN P p ==> ¬same_side (A, B) p
  #|thm IntervalTransitivity = |- ∀ O P Q R : point, ∀ m : point -> bool, Line m ∧ IN O m ==> IN P (DIFF m (INSERT O EMPTY[point])) ∧ IN Q (DIFF m (INSERT O EMPTY[point])) ∧ IN R (DIFF m (INSERT O EMPTY[point])) ==> NOTIN O (Open (P, Q)) ∧ NOTIN O (Open (Q, R)) ==> NOTIN O (Open (P, R))
  #|thm RayWellDefinedHalfway = |- ∀ O P Q : point, ¬(Q = O) ∧ IN P (DIFF (ray O Q) (INSERT O EMPTY[point])) ==> SUBSET (ray O P) (ray O Q)
  #|thm RayWellDefined = |- ∀ O P Q : point, ¬(Q = O) ∧ IN P (DIFF (ray O Q) (INSERT O EMPTY[point])) ==> ray O P = ray O Q
  #|thm OppositeRaysIntersect1pointHelp = |- ∀ A O B X : point, IN O (Open (A, B)) ∧ IN X (DIFF (ray O B) (INSERT O EMPTY[point])) ==> NOTIN X (ray O A) ∧ IN O (Open (X, A))
  #|thm OppositeRaysIntersect1point = |- ∀ A O B : point, IN O (Open (A, B)) ==> INTER (ray O A) (ray O B) = INSERT O EMPTY[point]
  #|thm IntervalRay = |- ∀ A B C : point, IN B (Open (A, C)) ==> ray A B = ray A C
  #|thm Reverse4Order = |- ∀ A B C D : point, ordered A B C D ==> ordered D C B A
  #|thm TransitivityBetweennessHelp = |- ∀ A B C D : point, IN B (Open (A, C)) ∧ IN C (Open (B, D)) ==> IN B (Open (A, D))
  #|thm TransitivityBetweenness = |- ∀ A B C D : point, IN B (Open (A, C)) ∧ IN C (Open (B, D)) ==> ordered A B C D
  #|thm IntervalsAreConvex = |- ∀ A B C : point, IN B (Open (A, C)) ==> SUBSET (Open (A, B)) (Open (A, C))
  #|thm TransitivityBetweennessVariant = |- ∀ A X B C : point, IN X (Open (A, B)) ∧ IN B (Open (A, C)) ==> ordered A X B C
  #|thm Interval2sides2aLineHelp = |- ∀ A B C X : point, IN B (Open (A, C)) ==> NOTIN X (Open (A, B)) ∨ NOTIN X (Open (B, C))
  #|thm Interval2sides2aLine = |- ∀ A B C X : point, Collinear A B C ==> NOTIN X (Open (A, B)) ∨ NOTIN X (Open (A, C)) ∨ NOTIN X (Open (B, C))
  #|thm TwosidesTriangle2aLine = |- ∀ A B C : point, ∀ l : point -> bool, Line l ∧ ¬Collinear A B C ==> NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ==> ¬same_side (A, B) l ∧ ¬same_side (B, C) l ==> same_side (A, C) l
  #|thm LineUnionOf2Rays = |- ∀ A O B : point, ∀ l : point -> bool, Line l ∧ IN A l ∧ IN B l ==> IN O (Open (A, B)) ==> l = UNION (ray O A) (ray O B)
  #|thm AtMost2Sides = |- ∀ A B C : point, ∀ l : point -> bool, Line l ==> NOTIN A l ∧ NOTIN B l ∧ NOTIN C l ==> same_side (A, B) l ∨ same_side (A, C) l ∨ same_side (B, C) l
  #|thm FourPointsOrder = |- ∀ A B C X : point, ∀ l : point -> bool, Line l ∧ IN A l ∧ IN B l ∧ IN C l ∧ IN X l ==> ¬(X = A) ∧ ¬(X = B) ∧ ¬(X = C) ==> IN B (Open (A, C)) ==> ordered X A B C ∨ ordered A X B C ∨ ordered A B X C ∨ ordered A B C X
  #|thm HilbertAxiomRedundantByMoore = |- ∀ A B C D : point, ∀ l : point -> bool, Line l ∧ IN A l ∧ IN B l ∧ IN C l ∧ IN D l ==> ¬(A = B) ∧ ¬(A = C) ∧ ¬(A = D) ∧ ¬(B = C) ∧ ¬(B = D) ∧ ¬(C = D) ==> ordered D A B C ∨ ordered A D B C ∨ ordered A B D C ∨ ordered A B C D ∨ ordered D A C B ∨ ordered A D C B ∨ ordered A C D B ∨ ordered A C B D ∨ ordered D C A B ∨ ordered C D A B ∨ ordered C A D B ∨ ordered C A B D
  #|thm InteriorTransitivity = |- ∀ A O B M G : point, IN G (int_angle A O B) ∧ IN M (int_angle A O G) ==> IN M (int_angle A O B)
  #|thm HalfPlaneConvexNonempty = |- ∀ l H : point -> bool, ∀ A : point, Line l ∧ NOTIN A l ==> H = GSPEC (λ `GEN%PVAR%1` : point, ∃ X : point, SETSPEC `GEN%PVAR%1` (NOTIN X l ∧ same_side (X, A) l) X) ==> ¬(H = EMPTY[point]) ∧ SUBSET H (complement l) ∧ Convex H
  #|thm PlaneSeparation = |- ∀ l : point -> bool, Line l ==> (∃ H1 H2 : point -> bool, INTER H1 H2 = EMPTY[point] ∧ ¬(H1 = EMPTY[point]) ∧ ¬(H2 = EMPTY[point]) ∧ Convex H1 ∧ Convex H2 ∧ complement l = UNION H1 H2 ∧ (∀ P Q : point, IN P H1 ∧ IN Q H2 ==> ¬same_side (P, Q) l))
  #|thm TetralateralSymmetry = |- ∀ A B C D : point, Tetralateral A B C D ==> Tetralateral B C D A ∧ Tetralateral A B D C
  #|thm EasyEmptyIntersectionsTetralateralHelp = |- ∀ A B C D : point, Tetralateral A B C D ==> INTER (Open (A, B)) (Open (B, C)) = EMPTY[point]
  #|thm EasyEmptyIntersectionsTetralateral = |- ∀ A B C D : point, Tetralateral A B C D ==> INTER (Open (A, B)) (Open (B, C)) = EMPTY[point] ∧ INTER (Open (B, C)) (Open (C, D)) = EMPTY[point] ∧ INTER (Open (C, D)) (Open (D, A)) = EMPTY[point] ∧ INTER (Open (D, A)) (Open (A, B)) = EMPTY[point]
  #|thm SegmentSameSideOppositeLine = |- ∀ A B C D : point, ∀ a c : point -> bool, Quadrilateral A B C D ==> Line a ∧ IN A a ∧ IN B a ==> Line c ∧ IN C c ∧ IN D c ==> same_side (A, B) c ∨ same_side (C, D) a
  #|thm ConvexImpliesQuad = |- ∀ A B C D : point, Tetralateral A B C D ==> IN C (int_angle D A B) ∧ IN D (int_angle A B C) ==> Quadrilateral A B C D
  #|thm DiagonalsIntersectImpliesConvexQuad = |- ∀ A B C D G : point, ¬Collinear B C D ==> IN G (Open (A, C)) ∧ IN G (Open (B, D)) ==> ConvexQuadrilateral A B C D
  #|thm DoubleNotSimImpliesDiagonalsIntersect = |- ∀ A B C D : point, ∀ l m : point -> bool, Line l ∧ IN A l ∧ IN C l ==> Line m ∧ IN B m ∧ IN D m ==> Tetralateral A B C D ==> ¬same_side (B, D) l ==> ¬same_side (A, C) m ==> (∃ G : point, IN G (INTER (Open (A, C)) (Open (B, D)))) ∧ ConvexQuadrilateral A B C D
  #|thm ConvexQuadImpliesDiagonalsIntersect = |- ∀ A B C D : point, ∀ l m : point -> bool, Line l ∧ IN A l ∧ IN C l ==> Line m ∧ IN B m ∧ IN D m ==> ConvexQuadrilateral A B C D ==> ¬same_side (B, D) l ∧ ¬same_side (A, C) m ∧ (∃ G : point, IN G (INTER (Open (A, C)) (Open (B, D)))) ∧ ¬Quadrilateral A B D C
  #|thm `FourChoicesTetralateralHelp#v1` = |- ∀ A B C D : point, Tetralateral A B C D ∧ IN C (int_angle D A B) ==> ConvexQuadrilateral A B C D ∨ IN C (int_triangle D A B)
  #|thm FourChoicesTetralateralHelp = |- ∀ A B C D : point, Tetralateral A B C D ∧ IN C (int_angle D A B) ==> ConvexQuadrilateral A B C D ∨ IN C (int_triangle D A B)
  #|thm InteriorTriangleSymmetry = |- ∀ A B C P : point, IN P (int_triangle A B C) ==> IN P (int_triangle B C A)
  #|thm FourChoicesTetralateral = |- ∀ A B C D : point, ∀ a : point -> bool, Tetralateral A B C D ==> Line a ∧ IN A a ∧ IN B a ==> same_side (C, D) a ==> ConvexQuadrilateral A B C D ∨ ConvexQuadrilateral A B D C ∨ IN D (int_triangle A B C) ∨ IN C (int_triangle D A B)
  #|thm QuadrilateralSymmetry = |- ∀ A B C D : point, Quadrilateral A B C D ==> Quadrilateral B C D A ∧ Quadrilateral C D A B ∧ Quadrilateral D A B C
  #|thm FiveChoicesQuadrilateral = |- ∀ A B C D : point, ∀ l m : point -> bool, Quadrilateral A B C D ==> Line l ∧ IN A l ∧ IN C l ∧ Line m ∧ IN B m ∧ IN D m ==> (ConvexQuadrilateral A B C D ∨ IN A (int_triangle B C D) ∨ IN B (int_triangle C D A) ∨ IN C (int_triangle D A B) ∨ IN D (int_triangle A B C)) ∧ (¬same_side (B, D) l ∨ ¬same_side (A, C) m)
  #|thm IntervalSymmetry = |- ∀ A B : point, Open (A, B) = Open (B, A)
  #|thm SegmentSymmetry = |- ∀ A B : point, seg A B = seg B A
  #|thm C1OppositeRay = |- ∀ O P : point, ∀ s : point -> bool, Segment s ∧ ¬(O = P) ==> (∃ Q : point, IN P (Open (O, Q)) ∧ `===` (seg P Q) s)
  #|thm OrderedCongruentSegments = |- ∀ A B C D G : point, ¬(A = C) ∧ ¬(D = G) ==> `===` (seg A C) (seg D G) ==> IN B (Open (A, C)) ==> (∃ E : point, IN E (Open (D, G)) ∧ `===` (seg A B) (seg D E))
  #|thm SegmentSubtraction = |- ∀ A B C A' B' C' : point, IN B (Open (A, C)) ∧ IN B' (Open (A', C')) ==> `===` (seg A B) (seg A' B') ==> `===` (seg A C) (seg A' C') ==> `===` (seg B C) (seg B' C')
  #|thm SegmentOrderingUse = |- ∀ A B : point, ∀ s : point -> bool, Segment s ∧ ¬(A = B) ==> `<__` s (seg A B) ==> (∃ G : point, IN G (Open (A, B)) ∧ `===` s (seg A G))
  #|thm SegmentTrichotomy1 = |- ∀ s t : point -> bool, `<__` s t ==> ¬`===` s t
  #|thm SegmentTrichotomy2 = |- ∀ s t u : point -> bool, `<__` s t ∧ Segment u ∧ `===` t u ==> `<__` s u
  #|thm SegmentOrderTransitivity = |- ∀ s t u : point -> bool, `<__` s t ∧ `<__` t u ==> `<__` s u
  #|thm SegmentTrichotomy = |- ∀ s t : point -> bool, Segment s ∧ Segment t ==> (`===` s t ∨ `<__` s t ∨ `<__` t s) ∧ ¬(`===` s t ∧ `<__` s t) ∧ ¬(`===` s t ∧ `<__` t s) ∧ ¬(`<__` s t ∧ `<__` t s)
  #|thm C4Uniqueness = |- ∀ O A B P : point, ∀ l : point -> bool, Line l ∧ IN O l ∧ IN A l ∧ ¬(O = A) ==> NOTIN B l ∧ NOTIN P l ∧ same_side (P, B) l ==> `===` (angle A O P) (angle A O B) ==> ray O B = ray O P
  #|thm AngleSymmetry = |- ∀ A O B : point, angle A O B = angle B O A
  #|thm TriangleCongSymmetry = |- ∀ A B C A' B' C' : point, cong (A, B, C) (A', B', C') ==> cong (A, C, B) (A', C', B') ∧ cong (B, A, C) (B', A', C') ∧ cong (B, C, A) (B', C', A') ∧ cong (C, A, B) (C', A', B') ∧ cong (C, B, A) (C', B', A')
  #|thm SAS = |- ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ==> `===` (seg B A) (seg B' A') ∧ `===` (seg B C) (seg B' C') ==> `===` (angle A B C) (angle A' B' C') ==> cong (A, B, C) (A', B', C')
  #|thm ASA = |- ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ==> `===` (seg A C) (seg A' C') ==> `===` (angle C A B) (angle C' A' B') ∧ `===` (angle B C A) (angle B' C' A') ==> cong (A, B, C) (A', B', C')
  #|thm AngleSubtraction = |- ∀ A O B A' O' B' G G' : point, IN G (int_angle A O B) ∧ IN G' (int_angle A' O' B') ==> `===` (angle A O B) (angle A' O' B') ∧ `===` (angle A O G) (angle A' O' G') ==> `===` (angle G O B) (angle G' O' B')
  #|thm OrderedCongruentAngles = |- ∀ A O B A' O' B' G : point, ¬Collinear A' O' B' ∧ `===` (angle A O B) (angle A' O' B') ∧ IN G (int_angle A O B) ==> (∃ G' : point, IN G' (int_angle A' O' B') ∧ `===` (angle A O G) (angle A' O' G'))
  #|thm AngleAddition = |- ∀ A O B A' O' B' G G' : point, IN G (int_angle A O B) ∧ IN G' (int_angle A' O' B') ==> `===` (angle A O G) (angle A' O' G') ∧ `===` (angle G O B) (angle G' O' B') ==> `===` (angle A O B) (angle A' O' B')
  #|thm AngleOrderingUse = |- ∀ A O B : point, ∀ alpha : point -> bool, Angle alpha ∧ ¬Collinear A O B ==> `<_ang` alpha (angle A O B) ==> (∃ G : point, IN G (int_angle A O B) ∧ `===` alpha (angle A O G))
  #|thm AngleTrichotomy1 = |- ∀ alpha beta : point -> bool, `<_ang` alpha beta ==> ¬`===` alpha beta
  #|thm AngleTrichotomy2 = |- ∀ alpha beta gamma : point -> bool, `<_ang` alpha beta ∧ Angle gamma ∧ `===` beta gamma ==> `<_ang` alpha gamma
  #|thm AngleOrderTransitivity = |- ∀ alpha beta gamma : point -> bool, `<_ang` alpha beta ∧ `<_ang` beta gamma ==> `<_ang` alpha gamma
  #|thm AngleTrichotomy = |- ∀ alpha beta : point -> bool, Angle alpha ∧ Angle beta ==> (`===` alpha beta ∨ `<_ang` alpha beta ∨ `<_ang` beta alpha) ∧ ¬(`===` alpha beta ∧ `<_ang` alpha beta) ∧ ¬(`===` alpha beta ∧ `<_ang` beta alpha) ∧ ¬(`<_ang` alpha beta ∧ `<_ang` beta alpha)
  #|thm SupplementExists = |- ∀ alpha : point -> bool, Angle alpha ==> (∃ alpha' : point -> bool, suppl alpha alpha')
  #|thm SupplementImpliesAngle = |- ∀ alpha beta : point -> bool, suppl alpha beta ==> Angle alpha ∧ Angle beta
  #|thm RightImpliesAngle = |- ∀ alpha : point -> bool, Right alpha ==> Angle alpha
  #|thm SupplementSymmetry = |- ∀ alpha beta : point -> bool, suppl alpha beta ==> suppl beta alpha
  #|thm SupplementsCongAnglesCong = |- ∀ alpha beta alpha' beta' : point -> bool, suppl alpha alpha' ∧ suppl beta beta' ==> `===` alpha beta ==> `===` alpha' beta'
  #|thm SupplementUnique = |- ∀ alpha beta beta' : point -> bool, suppl alpha beta ∧ suppl alpha beta' ==> `===` beta beta'
  #|thm CongRightImpliesRight = |- ∀ alpha beta : point -> bool, Angle alpha ∧ Right beta ==> `===` alpha beta ==> Right alpha
  #|thm RightAnglesCongruentHelp = |- ∀ A O B A' P : point, ∀ a : '?1, ¬Collinear A O B ∧ IN O (Open (A, A')) ==> Right (angle A O B) ∧ Right (angle A O P) ==> NOTIN P (int_angle A O B)
  #|thm RightAnglesCongruent = |- ∀ alpha beta : point -> bool, Right alpha ∧ Right beta ==> `===` alpha beta
  #|thm OppositeRightAnglesLinear = |- ∀ A B O H : point, ∀ h : point -> bool, ¬Collinear A O H ∧ ¬Collinear H O B ==> Right (angle A O H) ∧ Right (angle H O B) ==> Line h ∧ IN O h ∧ IN H h ∧ ¬same_side (A, B) h ==> IN O (Open (A, B))
  #|thm RightImpliesSupplRight = |- ∀ A O B A' : point, ¬Collinear A O B ∧ IN O (Open (A, A')) ∧ Right (angle A O B) ==> Right (angle B O A')
  #|thm IsoscelesCongBaseAngles = |- ∀ A B C : point, ¬Collinear A B C ∧ `===` (seg B A) (seg B C) ==> `===` (angle C A B) (angle A C B)
  #|thm C4withC1 = |- ∀ alpha l : point -> bool, ∀ O A Y P Q : point, Angle alpha ∧ ¬(O = A) ∧ ¬(P = Q) ==> Line l ∧ IN O l ∧ IN A l ∧ NOTIN Y l ==> (∃ N : point, ¬(O = N) ∧ NOTIN N l ∧ same_side (N, Y) l ∧ `===` (seg O N) (seg P Q) ∧ `===` (angle A O N) alpha)
  #|thm C4OppositeSide = |- ∀ alpha l : point -> bool, ∀ O A Z P Q : point, Angle alpha ∧ ¬(O = A) ∧ ¬(P = Q) ==> Line l ∧ IN O l ∧ IN A l ∧ NOTIN Z l ==> (∃ N : point, ¬(O = N) ∧ NOTIN N l ∧ ¬same_side (Z, N) l ∧ `===` (seg O N) (seg P Q) ∧ `===` (angle A O N) alpha)
  #|thm SSS = |- ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ==> `===` (seg A B) (seg A' B') ∧ `===` (seg A C) (seg A' C') ∧ `===` (seg B C) (seg B' C') ==> cong (A, B, C) (A', B', C')
  #|thm AngleBisector = |- ∀ A B C : point, ¬Collinear B A C ==> (∃ M : point, IN M (int_angle B A C) ∧ `===` (angle B A M) (angle M A C))
  #|thm EuclidPropositionI_6 = |- ∀ A B C : point, ¬Collinear A B C ∧ `===` (angle B A C) (angle B C A) ==> `===` (seg B A) (seg B C)
  #|thm IsoscelesExists = |- ∀ A B : point, ¬(A = B) ==> (∃ D : point, ¬Collinear A D B ∧ `===` (seg D A) (seg D B))
  #|thm MidpointExists = |- ∀ A B : point, ¬(A = B) ==> (∃ M : point, IN M (Open (A, B)) ∧ `===` (seg A M) (seg M B))
  #|thm EuclidPropositionI_7short = |- ∀ A B C D : point, ∀ a : point -> bool, ¬(A = B) ∧ Line a ∧ IN A a ∧ IN B a ==> ¬(C = D) ∧ NOTIN C a ∧ NOTIN D a ∧ same_side (C, D) a ==> `===` (seg A C) (seg A D) ==> ¬`===` (seg B C) (seg B D)
  #|thm EuclidPropositionI_7Help = |- ∀ A B C D : point, ∀ a : point -> bool, ¬(A = B) ==> Line a ∧ IN A a ∧ IN B a ==> ¬(C = D) ∧ NOTIN C a ∧ NOTIN D a ∧ same_side (C, D) a ==> `===` (seg A C) (seg A D) ==> IN C (int_triangle D A B) ∨ ConvexQuadrilateral A B C D ==> ¬`===` (seg B C) (seg B D)
  #|thm EuclidPropositionI_7 = |- ∀ A B C D : point, ∀ a : point -> bool, ¬(A = B) ==> Line a ∧ IN A a ∧ IN B a ==> ¬(C = D) ∧ NOTIN C a ∧ NOTIN D a ∧ same_side (C, D) a ==> `===` (seg A C) (seg A D) ==> ¬`===` (seg B C) (seg B D)
  #|thm EuclidPropositionI_11 = |- ∀ A B : point, ¬(A = B) ==> (∃ F : point, Right (angle A B F))
  #|thm DropPerpendicularToLine = |- ∀ P : point, ∀ l : point -> bool, Line l ∧ NOTIN P l ==> (∃ E Q : point, IN E l ∧ IN Q l ∧ Right (angle P Q E))
  #|thm EuclidPropositionI_14 = |- ∀ A B C D : point, ∀ l : point -> bool, Line l ∧ IN A l ∧ IN B l ∧ ¬(A = B) ==> NOTIN C l ∧ NOTIN D l ∧ ¬same_side (C, D) l ==> suppl (angle C B A) (angle A B D) ==> IN B (Open (C, D))
  #|thm VerticalAnglesCong = |- ∀ A B O A' B' : point, ¬Collinear A O B ==> IN O (Open (A, A')) ∧ IN O (Open (B, B')) ==> `===` (angle B O A') (angle B' O A)
  #|thm EuclidPropositionI_16 = |- ∀ A B C D : point, ¬Collinear A B C ∧ IN C (Open (B, D)) ==> `<_ang` (angle B A C) (angle D C A)
  #|thm ExteriorAngle = |- ∀ A B C D : point, ¬Collinear A B C ∧ IN C (Open (B, D)) ==> `<_ang` (angle A B C) (angle A C D)
  #|thm EuclidPropositionI_17 = |- ∀ A B C : point, ∀ alpha beta gamma : point -> bool, ¬Collinear A B C ∧ alpha = angle A B C ∧ beta = angle B C A ==> suppl beta gamma ==> `<_ang` alpha gamma
  #|thm EuclidPropositionI_18 = |- ∀ A B C : point, ¬Collinear A B C ∧ `<__` (seg A C) (seg A B) ==> `<_ang` (angle A B C) (angle B C A)
  #|thm EuclidPropositionI_19 = |- ∀ A B C : point, ¬Collinear A B C ∧ `<_ang` (angle A B C) (angle B C A) ==> `<__` (seg A C) (seg A B)
  #|thm EuclidPropositionI_20 = |- ∀ A B C D : point, ¬Collinear A B C ==> IN A (Open (B, D)) ∧ `===` (seg A D) (seg A C) ==> `<__` (seg B C) (seg B D)
  #|thm EuclidPropositionI_21 = |- ∀ A B C D : point, ¬Collinear A B C ∧ IN D (int_triangle A B C) ==> `<_ang` (angle A B C) (angle C D A)
  #|thm AngleTrichotomy3 = |- ∀ alpha beta gamma : point -> bool, `<_ang` alpha beta ∧ Angle gamma ∧ `===` gamma alpha ==> `<_ang` gamma beta
  #|thm InteriorCircleConvexHelp = |- ∀ O A B C : point, ¬Collinear A O C ==> IN B (Open (A, C)) ==> `<__` (seg O A) (seg O C) ∨ `===` (seg O A) (seg O C) ==> `<__` (seg O B) (seg O C)
  #|thm InteriorCircleConvex = |- ∀ O R A B C : point, ¬(O = R) ==> IN B (Open (A, C)) ==> IN A (int_circle O R) ∧ IN C (int_circle O R) ==> IN B (int_circle O R)
  #|thm SegmentTrichotomy3 = |- ∀ s t u : point -> bool, `<__` s t ∧ Segment u ∧ `===` u s ==> `<__` u t
  #|thm EuclidPropositionI_24Help = |- ∀ O A C O' D M : point, ¬Collinear A O C ∧ ¬Collinear D O' M ==> `===` (seg O' D) (seg O A) ∧ `===` (seg O' M) (seg O C) ==> `<_ang` (angle D O' M) (angle A O C) ==> `<__` (seg O A) (seg O C) ∨ `===` (seg O A) (seg O C) ==> `<__` (seg D M) (seg A C)
  #|thm EuclidPropositionI_24 = |- ∀ O A C O' D M : point, ¬Collinear A O C ∧ ¬Collinear D O' M ==> `===` (seg O' D) (seg O A) ∧ `===` (seg O' M) (seg O C) ==> `<_ang` (angle D O' M) (angle A O C) ==> `<__` (seg D M) (seg A C)
  #|thm EuclidPropositionI_25 = |- ∀ O A C O' D M : point, ¬Collinear A O C ∧ ¬Collinear D O' M ==> `===` (seg O' D) (seg O A) ∧ `===` (seg O' M) (seg O C) ==> `<__` (seg D M) (seg A C) ==> `<_ang` (angle D O' M) (angle A O C)
  #|thm AAS = |- ∀ A B C A' B' C' : point, ¬Collinear A B C ∧ ¬Collinear A' B' C' ==> `===` (angle A B C) (angle A' B' C') ∧ `===` (angle B C A) (angle B' C' A') ==> `===` (seg A B) (seg A' B') ==> cong (A, B, C) (A', B', C')
  #|thm ParallelSymmetry = |- ∀ l k : point -> bool, parallel l k ==> parallel k l
  #|thm AlternateInteriorAngles = |- ∀ A B C E : point, ∀ l m t : point -> bool, Line l ∧ IN A l ∧ IN E l ==> Line m ∧ IN B m ∧ IN C m ==> Line t ∧ IN A t ∧ IN B t ==> ¬(A = E) ∧ ¬(B = C) ∧ ¬(A = B) ∧ NOTIN E t ∧ NOTIN C t ==> ¬same_side (C, E) t ==> `===` (angle E A B) (angle C B A) ==> parallel l m
  #|thm EuclidPropositionI_28 = |- ∀ A B C D E F G H : point, ∀ l m t : point -> bool, Line l ∧ IN A l ∧ IN B l ∧ IN G l ==> Line m ∧ IN C m ∧ IN D m ∧ IN H m ==> Line t ∧ IN G t ∧ IN H t ==> NOTIN G m ∧ NOTIN H l ==> IN G (Open (A, B)) ∧ IN H (Open (C, D)) ==> IN G (Open (E, H)) ∧ IN H (Open (F, G)) ==> ¬same_side (D, A) t ==> `===` (angle E G B) (angle G H D) ∨ suppl (angle B G H) (angle G H D) ==> parallel l m
  #|thm OppositeSidesCongImpliesParallelogram = |- ∀ A B C D : point, Quadrilateral A B C D ==> `===` (seg A B) (seg C D) ∧ `===` (seg B C) (seg D A) ==> Parallelogram A B C D
  #|thm OppositeAnglesCongImpliesParallelogramHelp = |- ∀ A B C D : point, ∀ a c : point -> bool, Quadrilateral A B C D ==> `===` (angle A B C) (angle C D A) ∧ `===` (angle D A B) (angle B C D) ==> Line a ∧ IN A a ∧ IN B a ==> Line c ∧ IN C c ∧ IN D c ==> parallel a c
  #|thm OppositeAnglesCongImpliesParallelogram = |- ∀ A B C D : point, Quadrilateral A B C D ==> `===` (angle A B C) (angle C D A) ∧ `===` (angle D A B) (angle B C D) ==> Parallelogram A B C D
  #|thm P = |- ∀ P : point, ∀ l : point -> bool, Line l ∧ NOTIN P l ==> (∃! m : point -> bool, Line m ∧ IN P m ∧ parallel m l)
  #|thm AMa = |- ∀ alpha : point -> bool, Angle alpha ==> real_lt (real_of_num 0) (mu alpha) ∧ real_lt (mu alpha) (real_of_num 180)
  #|thm AMb = |- ∀ alpha : point -> bool, Right alpha ==> mu alpha = real_of_num 90
  #|thm AMc = |- ∀ alpha beta : point -> bool, Angle alpha ∧ Angle beta ∧ `===` alpha beta ==> mu alpha = mu beta
  #|thm AMd = |- ∀ A O B P : point, IN P (int_angle A O B) ==> mu (angle A O B) = real_add (mu (angle A O P)) (mu (angle P O B))
  #|thm ConverseAlternateInteriorAngles = [t : point -> bool] |- ∀ A B C E : point, ∀ l m : point -> bool, Line l ∧ IN A l ∧ IN E l ==> Line m ∧ IN B m ∧ IN C m ==> Line t ∧ IN A t ∧ IN B t ==> ¬(A = E) ∧ ¬(B = C) ∧ ¬(A = B) ∧ NOTIN E t ∧ NOTIN C t ==> ¬same_side (C, E) t ==> parallel l m ==> `===` (angle E A B) (angle C B A)
  #|thm HilbertTriangleSum = |- ∀ A B C : point, ¬Collinear A B C ==> (∃ E F : point, IN B (Open (E, F)) ∧ IN C (int_angle A B F) ∧ `===` (angle E B A) (angle C A B) ∧ `===` (angle C B F) (angle B C A))
  #|thm EuclidPropositionI_13 = |- ∀ A O B A' : point, ¬Collinear A O B ∧ IN O (Open (A, A')) ==> real_add (mu (angle A O B)) (mu (angle B O A')) = real_of_num 180
  #|thm TriangleSum = |- ∀ A B C : point, ¬Collinear A B C ==> real_add (mu (angle A B C)) (real_add (mu (angle B C A)) (mu (angle C A B))) = real_of_num 180
  #|thm CircleConvex2_THM = |- ∀ O A B C : point, ¬Collinear A O B ==> IN B (Open (A, C)) ==> `<__` (seg O A) (seg O B) ∨ `===` (seg O A) (seg O B) ==> `<__` (seg O B) (seg O C)
  #|
  #|state pair_def NOTIN
  #|state pair_def Interval_DEF
  #|state pair_def Collinear_DEF
  #|state pair_def SameSide_DEF
  #|state pair_def Ray_DEF
  #|state pair_def Ordered_DEF
  #|state pair_def InteriorAngle_DEF
  #|state pair_def InteriorTriangle_DEF
  #|state pair_def Tetralateral_DEF
  #|state pair_def Quadrilateral_DEF
  #|state pair_def ConvexQuad_DEF
  #|state pair_def Segment_DEF
  #|state pair_def SEGMENT
  #|state pair_def SegmentOrdering_DEF
  #|state pair_def Angle_DEF
  #|state pair_def ANGLE
  #|state pair_def AngleOrdering_DEF
  #|state pair_def RAY
  #|state pair_def TriangleCong_DEF
  #|state pair_def SupplementaryAngles_DEF
  #|state pair_def RightAngle_DEF
  #|state pair_def PlaneComplement_DEF
  #|state pair_def CONVEX
  #|state pair_def PARALLEL
  #|state pair_def Parallelogram_DEF
  #|state pair_def InteriorCircle_DEF

///|
fn init {
  @theory.register_interface("RichterHilbertAxiomGeometry/HilbertAxiom_read", theory_interface)
}
