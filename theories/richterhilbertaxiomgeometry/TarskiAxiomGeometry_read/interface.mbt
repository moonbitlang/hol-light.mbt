// Checked-in human-readable theory interface for RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/richterhilbertaxiomgeometry/TarskiAxiomGeometry_read`.

///|
pub let theory_interface : String =
  #|theory "RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read"
  #|
  #|type TarskiPlane/0
  #|
  #|const TarskiCong : prod(TarskiPlane, TarskiPlane) -> prod(TarskiPlane, TarskiPlane) -> bool
  #|const TarskiBetween : TarskiPlane -> TarskiPlane -> TarskiPlane -> bool
  #|const TarskiTriangleCong : prod(TarskiPlane, prod(TarskiPlane, TarskiPlane)) -> prod(TarskiPlane, prod(TarskiPlane, TarskiPlane)) -> bool
  #|const is_ordered : prod(TarskiPlane, prod(TarskiPlane, prod(TarskiPlane, TarskiPlane))) -> bool
  #|const on_line : TarskiPlane -> prod(TarskiPlane, TarskiPlane) -> bool
  #|const equal_line : prod(TarskiPlane, TarskiPlane) -> prod(TarskiPlane, TarskiPlane) -> bool
  #|
  #|def TarskiTriangleCong = (λ _v1 _v2 : prod(TarskiPlane, prod(TarskiPlane, TarskiPlane)), TarskiCong (FST _v1, FST (SND _v1)) (FST _v2, FST (SND _v2)) ∧ TarskiCong (FST _v1, SND (SND _v1)) (FST _v2, SND (SND _v2)) ∧ TarskiCong (FST (SND _v1), SND (SND _v1)) (FST (SND _v2), SND (SND _v2)))
  #|def is_ordered = (λ _v1 : prod(TarskiPlane, prod(TarskiPlane, prod(TarskiPlane, TarskiPlane))), TarskiBetween (FST _v1) (FST (SND _v1)) (FST (SND (SND _v1))) ∧ TarskiBetween (FST _v1) (FST (SND _v1)) (SND (SND (SND _v1))) ∧ TarskiBetween (FST _v1) (FST (SND (SND _v1))) (SND (SND (SND _v1))) ∧ TarskiBetween (FST (SND _v1)) (FST (SND (SND _v1))) (SND (SND (SND _v1))))
  #|def on_line = (λ _v1 : TarskiPlane, λ _v2 : prod(TarskiPlane, TarskiPlane), ¬(FST _v2 = SND _v2) ∧ (TarskiBetween (FST _v2) (SND _v2) _v1 ∨ TarskiBetween (FST _v2) _v1 (SND _v2) ∨ TarskiBetween _v1 (FST _v2) (SND _v2)))
  #|def equal_line = (λ _v1 _v2 : prod(TarskiPlane, TarskiPlane), ¬(FST _v1 = SND _v1) ∧ ¬(FST _v2 = SND _v2) ∧ (∀ c : TarskiPlane, on_line c (FST _v1, SND _v1) <=> on_line c (FST _v2, SND _v2)))
  #|
  #|axiom ∀ a b : TarskiPlane, TarskiCong (a, b) (b, a)
  #|axiom ∀ a b p q r s : TarskiPlane, TarskiCong (a, b) (p, q) ∧ TarskiCong (a, b) (r, s) ==> TarskiCong (p, q) (r, s)
  #|axiom ∀ a b c : TarskiPlane, TarskiCong (a, b) (c, c) ==> a = b
  #|axiom ∀ a q b c : TarskiPlane, ∃ x : TarskiPlane, TarskiBetween q a x ∧ TarskiCong (a, x) (b, c)
  #|axiom ∀ a b c x a' b' c' x' : TarskiPlane, ¬(a = b) ∧ TarskiTriangleCong (a, b, c) (a', b', c') ∧ TarskiBetween a b x ∧ TarskiBetween a' b' x' ∧ TarskiCong (b, x) (b', x') ==> TarskiCong (c, x) (c', x')
  #|axiom ∀ a b : TarskiPlane, TarskiBetween a b a ==> a = b
  #|axiom ∀ a b p q z : TarskiPlane, TarskiBetween a p z ∧ TarskiBetween b q z ==> (∃ x : TarskiPlane, TarskiBetween p x b ∧ TarskiBetween q x a)
  #|
  #|thm cong_DEF = |- ∀ a x b c y z : TarskiPlane, TarskiTriangleCong (a, b, c) (x, y, z) <=> TarskiCong (a, b) (x, y) ∧ TarskiCong (a, c) (x, z) ∧ TarskiCong (b, c) (y, z)
  #|thm is_ordered_DEF = |- ∀ a b c d : TarskiPlane, is_ordered (a, b, c, d) <=> TarskiBetween a b c ∧ TarskiBetween a b d ∧ TarskiBetween a c d ∧ TarskiBetween b c d
  #|thm Line_DEF = |- ∀ x a b : TarskiPlane, on_line x (a, b) <=> ¬(a = b) ∧ (TarskiBetween a b x ∨ TarskiBetween a x b ∨ TarskiBetween x a b)
  #|thm LineEq_DEF = |- ∀ a b x y : TarskiPlane, equal_line (a, b) (x, y) <=> ¬(a = b) ∧ ¬(x = y) ∧ (∀ c : TarskiPlane, on_line c (a, b) <=> on_line c (x, y))
  #|thm A1 = |- ∀ a b : TarskiPlane, TarskiCong (a, b) (b, a)
  #|thm A2 = |- ∀ a b p q r s : TarskiPlane, TarskiCong (a, b) (p, q) ∧ TarskiCong (a, b) (r, s) ==> TarskiCong (p, q) (r, s)
  #|thm A3 = |- ∀ a b c : TarskiPlane, TarskiCong (a, b) (c, c) ==> a = b
  #|thm A4 = |- ∀ a q b c : TarskiPlane, ∃ x : TarskiPlane, TarskiBetween q a x ∧ TarskiCong (a, x) (b, c)
  #|thm A5 = |- ∀ a b c x a' b' c' x' : TarskiPlane, ¬(a = b) ∧ TarskiTriangleCong (a, b, c) (a', b', c') ∧ TarskiBetween a b x ∧ TarskiBetween a' b' x' ∧ TarskiCong (b, x) (b', x') ==> TarskiCong (c, x) (c', x')
  #|thm A6 = |- ∀ a b : TarskiPlane, TarskiBetween a b a ==> a = b
  #|thm A7 = |- ∀ a b p q z : TarskiPlane, TarskiBetween a p z ∧ TarskiBetween b q z ==> (∃ x : TarskiPlane, TarskiBetween p x b ∧ TarskiBetween q x a)
  #|thm EquivReflexive = |- ∀ a b : TarskiPlane, TarskiCong (a, b) (a, b)
  #|thm EquivSymmetric = |- ∀ a b c d : TarskiPlane, TarskiCong (a, b) (c, d) ==> TarskiCong (c, d) (a, b)
  #|thm EquivTransitive = |- ∀ a b p q r s : TarskiPlane, TarskiCong (a, b) (p, q) ∧ TarskiCong (p, q) (r, s) ==> TarskiCong (a, b) (r, s)
  #|thm Baaa_THM = |- ∀ a b : TarskiPlane, TarskiBetween a a a ∧ TarskiCong (a, a) (b, b)
  #|thm Bqaa_THM = |- ∀ a q : TarskiPlane, TarskiBetween q a a
  #|thm C1_THM = |- ∀ a b x y : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b x ∧ TarskiBetween a b y ∧ TarskiCong (b, x) (b, y) ==> y = x
  #|thm Bsymmetry_THM = |- ∀ a p z : TarskiPlane, TarskiBetween a p z ==> TarskiBetween z p a
  #|thm Baaq_THM = |- ∀ a q : TarskiPlane, TarskiBetween a a q
  #|thm BEquality_THM = |- ∀ a b c : TarskiPlane, TarskiBetween a b c ∧ TarskiBetween b a c ==> a = b
  #|thm B124and234then123_THM = |- ∀ a b c d : TarskiPlane, TarskiBetween a b d ∧ TarskiBetween b c d ==> TarskiBetween a b c
  #|thm BTransitivity_THM = |- ∀ a b c d : TarskiPlane, ¬(b = c) ∧ TarskiBetween a b c ∧ TarskiBetween b c d ==> TarskiBetween a c d
  #|thm BTransitivityOrdered_THM = |- ∀ a b c d : TarskiPlane, ¬(b = c) ∧ TarskiBetween a b c ∧ TarskiBetween b c d ==> is_ordered (a, b, c, d)
  #|thm B124and234Ordered_THM = |- ∀ a b c d : TarskiPlane, TarskiBetween a b d ∧ TarskiBetween b c d ==> is_ordered (a, b, c, d)
  #|thm SegmentAddition_THM = |- ∀ a b c a' b' c' : TarskiPlane, TarskiBetween a b c ∧ TarskiBetween a' b' c' ∧ TarskiCong (a, b) (a', b') ∧ TarskiCong (b, c) (b', c') ==> TarskiCong (a, c) (a', c')
  #|thm CongruenceDoubleSymmetry_THM = |- ∀ a b c d : TarskiPlane, TarskiCong (a, b) (c, d) ==> TarskiCong (b, a) (d, c)
  #|thm C1prime_THM = |- ∀ a b x y : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b x ∧ TarskiBetween a b y ∧ TarskiCong (a, x) (a, y) ==> x = y
  #|thm SegmentSubtraction_THM = |- ∀ a b c a' b' c' : TarskiPlane, TarskiBetween a b c ∧ TarskiBetween a' b' c' ∧ TarskiCong (a, b) (a', b') ∧ TarskiCong (a, c) (a', c') ==> TarskiCong (b, c) (b', c')
  #|thm EasyAngleTransport_THM = |- ∀ a O b : TarskiPlane, ¬(O = a) ==> (∃ x y : TarskiPlane, TarskiBetween b O x ∧ TarskiBetween a O y ∧ TarskiTriangleCong (x, y, O) (a, b, O))
  #|thm B123and134Ordered_THM = |- ∀ a b c d : TarskiPlane, TarskiBetween a b c ∧ TarskiBetween a c d ==> is_ordered (a, b, c, d)
  #|thm BextendToLine_THM = |- ∀ a b c d : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b c ∧ TarskiBetween a b d ==> (∃ x : TarskiPlane, is_ordered (a, b, c, x) ∧ is_ordered (a, b, d, x))
  #|thm GuptaEasy_THM = |- ∀ a b c d : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b c ∧ TarskiBetween a b d ∧ ¬(b = c) ∧ ¬(b = d) ==> ¬TarskiBetween c b d
  #|thm Inner5Segments_THM = |- ∀ a b c x a' b' c' x' : TarskiPlane, TarskiTriangleCong (a, b, c) (a', b', c') ∧ TarskiBetween a x c ∧ TarskiBetween a' x' c' ∧ TarskiCong (c, x) (c', x') ==> TarskiCong (b, x) (b', x')
  #|thm RhombusDiagBisect_THM = |- ∀ b c d c' d' : TarskiPlane, TarskiBetween b c d' ∧ TarskiBetween b d c' ∧ TarskiCong (c, d') (c, d) ∧ TarskiCong (d, c') (c, d) ∧ TarskiCong (d', c') (c, d) ==> (∃ e : TarskiPlane, TarskiBetween c e c' ∧ TarskiBetween d e d' ∧ TarskiCong (c, e) (c', e) ∧ TarskiCong (d, e) (d', e))
  #|thm FlatNormal_THM = |- ∀ a : '?1, ∀ b : '?2, ∀ c d d' e : TarskiPlane, TarskiBetween d e d' ∧ TarskiCong (c, d') (c, d) ∧ TarskiCong (d, e) (d', e) ∧ ¬(c = d) ∧ ¬(e = d) ==> (∃ p r q : TarskiPlane, TarskiBetween p r q ∧ TarskiBetween r c d' ∧ TarskiBetween e c p ∧ TarskiTriangleCong (r, c, p) (r, c, q) ∧ TarskiCong (r, c) (e, c) ∧ TarskiCong (p, r) (d, e))
  #|thm EqDist2PointsBetween_THM = |- ∀ a b c p q : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b c ∧ TarskiCong (a, p) (a, q) ∧ TarskiCong (b, p) (b, q) ==> TarskiCong (c, p) (c, q)
  #|thm EqDist2PointsInnerBetween_THM = |- ∀ a x c p q : TarskiPlane, TarskiBetween a x c ∧ TarskiCong (a, p) (a, q) ∧ TarskiCong (c, p) (c, q) ==> TarskiCong (x, p) (x, q)
  #|thm Gupta_THM = |- ∀ a b c d : TarskiPlane, ¬(a = b) ∧ TarskiBetween a b c ∧ TarskiBetween a b d ==> TarskiBetween b d c ∨ TarskiBetween b c d
  #|thm I1part1_THM = |- ∀ a b x : TarskiPlane, ¬(a = b) ∧ ¬(a = x) ∧ on_line x (a, b) ==> (∀ c : TarskiPlane, on_line c (a, b) ==> on_line c (a, x))
  #|thm I1part2_THM = |- ∀ a b x : TarskiPlane, ¬(a = b) ∧ ¬(a = x) ∧ on_line x (a, b) ==> equal_line (a, b) (a, x)
  #|thm LineEqRefl_THM = |- ∀ a b : TarskiPlane, ¬(a = b) ==> equal_line (a, b) (a, b)
  #|thm LineEqA1_THM = |- ∀ a b : TarskiPlane, ¬(a = b) ==> equal_line (a, b) (b, a)
  #|thm LineEqSymmetric_THM = |- ∀ a b c d : TarskiPlane, ¬(a = b) ∧ ¬(c = d) ==> equal_line (a, b) (c, d) ==> equal_line (c, d) (a, b)
  #|thm LineEqTrans_THM = |- ∀ a b c d e f : TarskiPlane, ¬(a = b) ∧ ¬(c = d) ∧ ¬(e = f) ==> equal_line (a, b) (c, d) ==> equal_line (c, d) (e, f) ==> equal_line (a, b) (e, f)
  #|thm onlineEq_THM = |- ∀ a b c d x : TarskiPlane, on_line x (a, b) ==> equal_line (a, b) (c, d) ==> on_line x (c, d)
  #|thm I1part2Reverse_THM = |- ∀ a b y : TarskiPlane, ¬(a = b) ∧ ¬(b = y) ==> on_line y (a, b) ==> equal_line (a, b) (y, b)
  #|thm I1_THM = |- ∀ a b x y : TarskiPlane, ¬(a = b) ∧ ¬(x = y) ∧ on_line a (x, y) ∧ on_line b (x, y) ==> equal_line (x, y) (a, b)
  #|
  #|state pair_def cong_DEF
  #|state pair_def is_ordered_DEF
  #|state pair_def Line_DEF
  #|state pair_def LineEq_DEF

///|
fn init {
  @theory.register_interface("RichterHilbertAxiomGeometry/TarskiAxiomGeometry_read", theory_interface)
}
