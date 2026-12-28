// Checked-in human-readable theory interface for RichterHilbertAxiomGeometry/Topology.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/richterhilbertaxiomgeometry/Topology`.

///|
pub let theory_interface : String =
  #|theory "RichterHilbertAxiomGeometry/Topology"
  #|
  #|type topology/1
  #|
  #|const NOTIN : '?1 -> ('?1 -> bool) -> bool
  #|const istopology : prod('?1 -> bool, ('?1 -> bool) -> bool) -> bool
  #|const UnderlyingSpace : prod('?1, '?2) -> '?1
  #|const OpenSets : prod('?1, '?2) -> '?2
  #|const mk_topology : prod('?1 -> bool, ('?1 -> bool) -> bool) -> topology('?1)
  #|const dest_topology : topology('?1) -> prod('?1 -> bool, ('?1 -> bool) -> bool)
  #|const open_in : topology('?1) -> ('?1 -> bool) -> bool
  #|const topspace : topology('?1) -> '?1 -> bool
  #|const closed_in : topology('?1) -> ('?1 -> bool) -> bool
  #|const subtopology : topology('?1) -> ('?1 -> bool) -> topology('?1)
  #|const Connected : topology('?1) -> bool
  #|const LimitPointOf : topology('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const Interior : topology('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const Closure : topology('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const Frontier : topology('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const open : (cart(real, '?1) -> bool) -> bool
  #|const closed : (cart(real, '?1) -> bool) -> bool
  #|const euclidean : topology(cart(real, '?1))
  #|const ball : prod(cart(real, '?1), real) -> cart(real, '?1) -> bool
  #|const cball : prod(cart(real, '?1), real) -> cart(real, '?1) -> bool
  #|const connected : (cart(real, '?1) -> bool) -> bool
  #|const limit_point_of : cart(real, '?1) -> (cart(real, '?1) -> bool) -> bool
  #|const interior : (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const closure : (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const frontier : (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|
  #|def NOTIN['?1] = (λ _v1 : '?1, λ _v2 : '?1 -> bool, ¬IN _v1 _v2)
  #|def istopology['?1] = (λ _v1 : prod('?1 -> bool, ('?1 -> bool) -> bool), (∀ U : '?1 -> bool, IN U (SND _v1) ==> SUBSET U (FST _v1)) ∧ IN EMPTY['?1] (SND _v1) ∧ IN (FST _v1) (SND _v1) ∧ (∀ s t : '?1 -> bool, IN s (SND _v1) ∧ IN t (SND _v1) ==> IN (INTER s t) (SND _v1)) ∧ (∀ k : ('?1 -> bool) -> bool, SUBSET k (SND _v1) ==> IN (UNIONS k) (SND _v1)))
  #|def UnderlyingSpace['?1, '?2] = (λ _v1 : prod('?1, '?2), FST _v1)
  #|def OpenSets['?1, '?2] = (λ _v1 : prod('?1, '?2), SND _v1)
  #|def open_in['?1] = (λ _v1 : topology('?1), OpenSets (dest_topology _v1))
  #|def topspace['?1] = (λ _v1 : topology('?1), UnderlyingSpace (dest_topology _v1))
  #|def closed_in['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, SUBSET _v2 (topspace _v1) ∧ open_in _v1 (DIFF (topspace _v1) _v2))
  #|def subtopology['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, mk_topology (_v2, GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ s : '?1 -> bool, SETSPEC `GEN%PVAR%1` (open_in _v1 s) (INTER s _v2))))
  #|def Connected['?1] = (λ _v1 : topology('?1), ¬(∃ e1 e2 : '?1 -> bool, open_in _v1 e1 ∧ open_in _v1 e2 ∧ topspace _v1 = UNION e1 e2 ∧ INTER e1 e2 = EMPTY['?1] ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1])))
  #|def LimitPointOf['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (SUBSET _v2 (topspace _v1) ∧ IN x (topspace _v1) ∧ (∀ t : '?1 -> bool, IN x t ∧ open_in _v1 t ==> (∃ y : '?1, ¬(y = x) ∧ IN y _v2 ∧ IN y t))) x))
  #|def Interior['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (SUBSET _v2 (topspace _v1) ∧ (∃ t : '?1 -> bool, open_in _v1 t ∧ IN x t ∧ SUBSET t _v2)) x))
  #|def Closure['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, UNION _v2 (LimitPointOf _v1 _v2))
  #|def Frontier['?1] = (λ _v1 : topology('?1), λ _v2 : '?1 -> bool, DIFF (Closure _v1 _v2) (Interior _v1 _v2))
  #|def open['?1] = (λ _v1 : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), IN x _v1 ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ x' : cart(real, '?1), real_lt (distance (x', x)) e ==> IN x' _v1)))
  #|def closed['?1] = (λ _v1 : cart(real, '?1) -> bool, open (DIFF UNIV[cart(real, '?1)] _v1))
  #|def euclidean['?1] = mk_topology (UNIV[cart(real, '?1)], open['?1])
  #|def ball['?1] = (λ _v1 : prod(cart(real, '?1), real), GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (real_lt (distance (FST _v1, y)) (SND _v1)) y))
  #|def cball['?1] = (λ _v1 : prod(cart(real, '?1), real), GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (real_le (distance (FST _v1, y)) (SND _v1)) y))
  #|def connected['?1] = (λ _v1 : cart(real, '?1) -> bool, Connected (subtopology euclidean['?1] _v1))
  #|def limit_point_of['?1] = (λ _v1 : cart(real, '?1), λ _v2 : cart(real, '?1) -> bool, IN _v1 (LimitPointOf euclidean['?1] _v2))
  #|def interior['?1] = Interior euclidean['?1]
  #|def closure['?1] = Closure euclidean['?1]
  #|def frontier['?1] = Frontier euclidean['?1]
  #|
  #|thm NOTIN = |- ∀ a : '?1, ∀ l : '?1 -> bool, NOTIN a l <=> ¬IN a l
  #|thm DIFF_UNION = |- ∀ u s t : '?1 -> bool, DIFF u (UNION s t) = INTER (DIFF u s) (DIFF u t)
  #|thm DIFF_INTER = |- ∀ u s t : '?1 -> bool, DIFF u (INTER s t) = UNION (DIFF u s) (DIFF u t)
  #|thm DIFF_REFL = |- ∀ u t : '?1 -> bool, SUBSET t u ==> DIFF u (DIFF u t) = t
  #|thm DIFF_SUBSET = |- ∀ u s t : '?1 -> bool, SUBSET s t ==> SUBSET (DIFF s u) (DIFF t u)
  #|thm DOUBLE_DIFF_UNION = |- ∀ A s t : '?1 -> bool, DIFF (DIFF A s) t = DIFF A (UNION s t)
  #|thm SUBSET_COMPLEMENT = |- ∀ s t A : '?1 -> bool, SUBSET s A ==> (SUBSET s (DIFF A t) <=> INTER s t = EMPTY['?1])
  #|thm COMPLEMENT_DISJOINT = |- ∀ A s t : '?1 -> bool, SUBSET s A ==> (SUBSET s t <=> INTER s (DIFF A t) = EMPTY['?1])
  #|thm COMPLEMENT_DUALITY = |- ∀ A s t : '?1 -> bool, SUBSET s A ∧ SUBSET t A ==> (s = t <=> DIFF A s = DIFF A t)
  #|thm COMPLEMENT_DUALITY_UNION = [u : '?1 -> bool] |- ∀ A s t : '?1 -> bool, SUBSET s A ∧ SUBSET t A ∧ SUBSET u A ==> (s = UNION t u <=> DIFF A s = INTER (DIFF A t) (DIFF A u))
  #|thm SUBSET_DUALITY = |- ∀ s t u : '?1 -> bool, SUBSET t u ==> SUBSET (DIFF s u) (DIFF s t)
  #|thm COMPLEMENT_INTER_DIFF = |- ∀ A s t : '?1 -> bool, SUBSET s A ==> DIFF s t = INTER s (DIFF A t)
  #|thm INTERS_SUBSET = |- ∀ f : ('?1 -> bool) -> bool, ∀ t : '?1 -> bool, ¬(f = EMPTY['?1 -> bool]) ∧ (∀ s : '?1 -> bool, IN s f ==> SUBSET s t) ==> SUBSET (INTERS f) t
  #|thm IN_SET_FUNCTION_PREDICATE = |- ∀ x : '?1, ∀ f : '?2 -> '?1, ∀ P : '?2 -> bool, IN x (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (P y) (f y))) <=> (∃ y : '?2, x = f y ∧ P y)
  #|thm INTER_TENSOR = |- ∀ s s' t t' : '?1 -> bool, SUBSET s s' ∧ SUBSET t t' ==> SUBSET (INTER s t) (INTER s' t')
  #|thm UNION_TENSOR = |- ∀ s s' t t' : '?1 -> bool, SUBSET s s' ∧ SUBSET t t' ==> SUBSET (UNION s t) (UNION s' t')
  #|thm ExistsTensorInter = |- ∀ F G H : ('?1 -> bool) -> bool, (∀ x y : '?1 -> bool, F x ∧ G y ==> H (INTER x y)) ==> (∃ x : '?1 -> bool, F x) ∧ (∃ y : '?1 -> bool, G y) ==> (∃ z : '?1 -> bool, H z)
  #|thm istopology = |- ∀ X : '?1 -> bool, ∀ L : ('?1 -> bool) -> bool, istopology (X, L) <=> (∀ U : '?1 -> bool, IN U L ==> SUBSET U X) ∧ IN EMPTY['?1] L ∧ IN X L ∧ (∀ s t : '?1 -> bool, IN s L ∧ IN t L ==> IN (INTER s t) L) ∧ (∀ k : ('?1 -> bool) -> bool, SUBSET k L ==> IN (UNIONS k) L)
  #|thm UnderlyingSpace = |- ∀ alpha : prod('?1, '?2), UnderlyingSpace alpha = FST alpha
  #|thm OpenSets = |- ∀ alpha : prod('?1, '?2), OpenSets alpha = SND alpha
  #|thm ExistsTopology = |- ∀ X : '?1 -> bool, ∃ alpha : prod('?1 -> bool, ('?1 -> bool) -> bool), istopology alpha ∧ UnderlyingSpace alpha = X
  #|thm topology_tybij_th = |- ∃ t : prod('?1 -> bool, ('?1 -> bool) -> bool), istopology t
  #|thm topology_tybij = |- (∀ a : topology('?1), mk_topology (dest_topology a) = a) ∧ (∀ r : prod('?1 -> bool, ('?1 -> bool) -> bool), istopology r <=> dest_topology (mk_topology r) = r)
  #|thm ISTOPOLOGYdest_topology = |- ∀ alpha : topology('?1), istopology (dest_topology alpha)
  #|thm OpenIn = |- ∀ alpha : topology('?1), open_in alpha = OpenSets (dest_topology alpha)
  #|thm topspace = |- ∀ alpha : topology('?1), topspace alpha = UnderlyingSpace (dest_topology alpha)
  #|thm TopologyPAIR = |- ∀ alpha : topology('?1), dest_topology alpha = (topspace alpha, open_in alpha)
  #|thm Topology_Eq = |- ∀ alpha beta : topology('?1), topspace alpha = topspace beta ∧ (∀ U : '?1 -> bool, open_in alpha U <=> open_in beta U) <=> alpha = beta
  #|thm OpenInCLAUSES = |- ∀ alpha : topology('?1), ∀ X : '?1 -> bool, topspace alpha = X ==> (∀ U : '?1 -> bool, open_in alpha U ==> SUBSET U X) ∧ open_in alpha EMPTY['?1] ∧ open_in alpha X ∧ (∀ s t : '?1 -> bool, open_in alpha s ∧ open_in alpha t ==> open_in alpha (INTER s t)) ∧ (∀ k : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s k ==> open_in alpha s) ==> open_in alpha (UNIONS k))
  #|thm OPEN_IN_SUBSET = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s ==> SUBSET s (topspace alpha)
  #|thm OPEN_IN_EMPTY = |- ∀ alpha : topology('?1), open_in alpha EMPTY['?1]
  #|thm OPEN_IN_INTER = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, open_in alpha s ∧ open_in alpha t ==> open_in alpha (INTER s t)
  #|thm OPEN_IN_UNIONS = |- ∀ alpha : topology('?1), ∀ k : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s k ==> open_in alpha s) ==> open_in alpha (UNIONS k)
  #|thm OpenInTopspace = |- ∀ alpha : topology('?1), open_in alpha (topspace alpha)
  #|thm OPEN_IN_UNION = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, open_in alpha s ∧ open_in alpha t ==> open_in alpha (UNION s t)
  #|thm OPEN_IN_TOPSPACE = |- ∀ alpha : topology('?1), open_in alpha (topspace alpha)
  #|thm OPEN_IN_INTERS = |- ∀ alpha : topology('?1), ∀ s : ('?1 -> bool) -> bool, FINITE s ∧ ¬(s = EMPTY['?1 -> bool]) ∧ (∀ t : '?1 -> bool, IN t s ==> open_in alpha t) ==> open_in alpha (INTERS s)
  #|thm OPEN_IN_SUBOPEN = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s <=> (∀ x : '?1, IN x s ==> (∃ t : '?1 -> bool, open_in alpha t ∧ IN x t ∧ SUBSET t s))
  #|thm closed_in = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, closed_in alpha s <=> SUBSET s (topspace alpha) ∧ open_in alpha (DIFF (topspace alpha) s)
  #|thm CLOSED_IN_SUBSET = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, closed_in alpha s ==> SUBSET s (topspace alpha)
  #|thm CLOSED_IN_EMPTY = |- ∀ alpha : topology('?1), closed_in alpha EMPTY['?1]
  #|thm CLOSED_IN_TOPSPACE = |- ∀ alpha : topology('?1), closed_in alpha (topspace alpha)
  #|thm CLOSED_IN_UNION = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, closed_in alpha s ∧ closed_in alpha t ==> closed_in alpha (UNION s t)
  #|thm CLOSED_IN_INTERS = |- ∀ alpha : topology('?1), ∀ k : ('?1 -> bool) -> bool, ¬(k = EMPTY['?1 -> bool]) ∧ (∀ s : '?1 -> bool, IN s k ==> closed_in alpha s) ==> closed_in alpha (INTERS k)
  #|thm CLOSED_IN_FORALL_IN = |- ∀ alpha : topology('?1), ∀ P : '?2 -> bool, ∀ Q : '?2 -> '?1 -> bool, ¬(P = EMPTY['?2]) ∧ (∀ a : '?2, P a ==> closed_in alpha (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> closed_in alpha (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (∀ a : '?2, P a ==> Q a x) x))
  #|thm CLOSED_IN_INTER = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, closed_in alpha s ∧ closed_in alpha t ==> closed_in alpha (INTER s t)
  #|thm OPEN_IN_CLOSED_IN_EQ = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s <=> SUBSET s (topspace alpha) ∧ closed_in alpha (DIFF (topspace alpha) s)
  #|thm OPEN_IN_CLOSED_IN = [alpha : topology('?1)] |- ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (open_in alpha s <=> closed_in alpha (DIFF (topspace alpha) s))
  #|thm OPEN_IN_DIFF = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, open_in alpha s ∧ closed_in alpha t ==> open_in alpha (DIFF s t)
  #|thm CLOSED_IN_DIFF = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, closed_in alpha s ∧ open_in alpha t ==> closed_in alpha (DIFF s t)
  #|thm CLOSED_IN_UNIONS = |- ∀ alpha : topology('?1), ∀ s : ('?1 -> bool) -> bool, FINITE s ∧ (∀ t : '?1 -> bool, IN t s ==> closed_in alpha t) ==> closed_in alpha (UNIONS s)
  #|thm subtopology = |- ∀ alpha : topology('?1), ∀ u : '?1 -> bool, subtopology alpha u = mk_topology (u, GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ s : '?1 -> bool, SETSPEC `GEN%PVAR%1` (open_in alpha s) (INTER s u)))
  #|thm IstopologySubtopology = |- ∀ alpha : topology('A), ∀ u : 'A -> bool, SUBSET u (topspace alpha) ==> istopology (u, GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (open_in alpha s) (INTER s u)))
  #|thm OpenInSubtopology = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> (open_in (subtopology alpha u) s <=> (∃ t : '?1 -> bool, open_in alpha t ∧ s = INTER t u))
  #|thm TopspaceSubtopology = |- ∀ alpha : topology('?1), ∀ u : '?1 -> bool, SUBSET u (topspace alpha) ==> topspace (subtopology alpha u) = u
  #|thm OpenInRefl = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> open_in (subtopology alpha s) s
  #|thm ClosedInRefl = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in (subtopology alpha s) s
  #|thm ClosedInSubtopology = |- ∀ alpha : topology('?1), ∀ u C : '?1 -> bool, SUBSET u (topspace alpha) ==> (closed_in (subtopology alpha u) C <=> (∃ D : '?1 -> bool, closed_in alpha D ∧ C = INTER D u))
  #|thm OPEN_IN_SUBTOPOLOGY_EMPTY = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in (subtopology alpha EMPTY['?1]) s <=> s = EMPTY['?1]
  #|thm CLOSED_IN_SUBTOPOLOGY_EMPTY = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, closed_in (subtopology alpha EMPTY['?1]) s <=> s = EMPTY['?1]
  #|thm SUBTOPOLOGY_TOPSPACE = |- ∀ alpha : topology('?1), subtopology alpha (topspace alpha) = alpha
  #|thm OpenInImpSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> open_in (subtopology alpha s) t ==> SUBSET t s
  #|thm ClosedInImpSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in (subtopology alpha s) t ==> SUBSET t s
  #|thm OpenInSubtopologyUnion = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET u (topspace alpha) ==> open_in (subtopology alpha t) s ∧ open_in (subtopology alpha u) s ==> open_in (subtopology alpha (UNION t u)) s
  #|thm ClosedInSubtopologyUnion = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET u (topspace alpha) ==> closed_in (subtopology alpha t) s ∧ closed_in (subtopology alpha u) s ==> closed_in (subtopology alpha (UNION t u)) s
  #|thm OpenInSubtopologyInterOpen = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET u (topspace alpha) ==> open_in (subtopology alpha u) s ∧ open_in alpha t ==> open_in (subtopology alpha u) (INTER s t)
  #|thm OpenInOpenInter = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> open_in alpha s ==> open_in (subtopology alpha u) (INTER u s)
  #|thm OpenOpenInTrans = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, open_in alpha s ∧ open_in alpha t ∧ SUBSET t s ==> open_in (subtopology alpha s) t
  #|thm ClosedClosedInTrans = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, closed_in alpha s ∧ closed_in alpha t ∧ SUBSET t s ==> closed_in (subtopology alpha s) t
  #|thm OpenSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> SUBSET s t ∧ open_in alpha s ==> open_in (subtopology alpha t) s
  #|thm ClosedSubsetEq = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> closed_in alpha s ==> (closed_in (subtopology alpha u) s <=> SUBSET s u)
  #|thm ClosedInInterClosed = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET u (topspace alpha) ==> closed_in (subtopology alpha u) s ∧ closed_in alpha t ==> closed_in (subtopology alpha u) (INTER s t)
  #|thm ClosedInClosedInter = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> closed_in alpha s ==> closed_in (subtopology alpha u) (INTER u s)
  #|thm ClosedSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> SUBSET s t ∧ closed_in alpha s ==> closed_in (subtopology alpha t) s
  #|thm OpenInSubsetTrans = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET u (topspace alpha) ∧ SUBSET t (topspace alpha) ==> open_in (subtopology alpha u) s ∧ SUBSET s t ∧ SUBSET t u ==> open_in (subtopology alpha t) s
  #|thm ClosedInSubsetTrans = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET u (topspace alpha) ∧ SUBSET t (topspace alpha) ==> closed_in (subtopology alpha u) s ∧ SUBSET s t ∧ SUBSET t u ==> closed_in (subtopology alpha t) s
  #|thm OpenInTrans = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET u (topspace alpha) ==> open_in (subtopology alpha t) s ∧ open_in (subtopology alpha u) t ==> open_in (subtopology alpha u) s
  #|thm OpenInTransEq = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET s (topspace alpha) ==> ((∀ u : '?1 -> bool, open_in (subtopology alpha t) u ==> open_in (subtopology alpha s) t) <=> open_in (subtopology alpha s) t)
  #|thm OpenInOpenTrans = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> open_in (subtopology alpha u) s ∧ open_in alpha u ==> open_in alpha s
  #|thm OpenInSubtopologyTrans = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET u (topspace alpha) ==> open_in (subtopology alpha t) s ∧ open_in (subtopology alpha u) t ==> open_in (subtopology alpha u) s
  #|thm SubtopologyOpenInSubopen = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> (open_in (subtopology alpha u) s <=> SUBSET s u ∧ (∀ x : '?1, IN x s ==> (∃ t : '?1 -> bool, open_in alpha t ∧ IN x t ∧ SUBSET (INTER t u) s)))
  #|thm ClosedInSubtopologyTrans = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET u (topspace alpha) ==> closed_in (subtopology alpha t) s ∧ closed_in (subtopology alpha u) t ==> closed_in (subtopology alpha u) s
  #|thm ClosedInSubtopologyTransEq = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ∧ SUBSET s (topspace alpha) ==> ((∀ u : '?1 -> bool, closed_in (subtopology alpha t) u ==> closed_in (subtopology alpha s) t) <=> closed_in (subtopology alpha s) t)
  #|thm ClosedInClosedTrans = [u : '?1 -> bool] |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, ∀ t : '?2, SUBSET u (topspace alpha) ==> closed_in (subtopology alpha u) s ∧ closed_in alpha u ==> closed_in alpha s
  #|thm OpenInSubtopologyInterSubset = |- ∀ alpha : topology('?1), ∀ s u v : '?1 -> bool, SUBSET u (topspace alpha) ∧ SUBSET v (topspace alpha) ==> open_in (subtopology alpha u) (INTER u s) ∧ SUBSET v u ==> open_in (subtopology alpha v) (INTER v s)
  #|thm OpenInOpenEq = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> open_in alpha s ==> (open_in (subtopology alpha s) t <=> open_in alpha t ∧ SUBSET t s)
  #|thm ClosedInClosedEq = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in alpha s ==> (closed_in (subtopology alpha s) t <=> closed_in alpha t ∧ SUBSET t s)
  #|thm OpenImpliesSubtopologyInterOpen = |- ∀ alpha : topology('?1), ∀ u s : '?1 -> bool, SUBSET u (topspace alpha) ==> open_in alpha s ==> open_in (subtopology alpha u) (INTER u s)
  #|thm OPEN_IN_EXISTS_IN = |- ∀ alpha : topology('?1), ∀ P : '?2 -> bool, ∀ Q : '?2 -> '?1 -> bool, (∀ a : '?2, P a ==> open_in alpha (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> open_in alpha (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (∃ a : '?2, P a ∧ Q a x) x))
  #|thm Connected_DEF = |- ∀ alpha : topology('?1), Connected alpha <=> ¬(∃ e1 e2 : '?1 -> bool, open_in alpha e1 ∧ open_in alpha e2 ∧ topspace alpha = UNION e1 e2 ∧ INTER e1 e2 = EMPTY['?1] ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1]))
  #|thm ConnectedClosedHelp = |- ∀ alpha : topology('?1), ∀ e1 e2 : '?1 -> bool, topspace alpha = UNION e1 e2 ∧ INTER e1 e2 = EMPTY['?1] ==> (closed_in alpha e1 ∧ closed_in alpha e2 <=> open_in alpha e1 ∧ open_in alpha e2)
  #|thm ConnectedClosed = |- ∀ alpha : topology('?1), Connected alpha <=> ¬(∃ e1 e2 : '?1 -> bool, closed_in alpha e1 ∧ closed_in alpha e2 ∧ topspace alpha = UNION e1 e2 ∧ INTER e1 e2 = EMPTY['?1] ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1]))
  #|thm ConnectedOpenIn = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, open_in (subtopology alpha s) e1 ∧ open_in (subtopology alpha s) e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 e2 = EMPTY['?1] ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1])))
  #|thm ConnectedClosedIn = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, closed_in (subtopology alpha s) e1 ∧ closed_in (subtopology alpha s) e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 e2 = EMPTY['?1] ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1])))
  #|thm ConnectedSubtopology = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, open_in alpha e1 ∧ open_in alpha e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY['?1] ∧ ¬(INTER e1 s = EMPTY['?1]) ∧ ¬(INTER e2 s = EMPTY['?1])))
  #|thm ConnectedSubtopology_ALT = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> (∀ e1 e2 : '?1 -> bool, open_in alpha e1 ∧ open_in alpha e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY['?1] ==> INTER e1 s = EMPTY['?1] ∨ INTER e2 s = EMPTY['?1]))
  #|thm ConnectedClosedSubtopology = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, closed_in alpha e1 ∧ closed_in alpha e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY['?1] ∧ ¬(INTER e1 s = EMPTY['?1]) ∧ ¬(INTER e2 s = EMPTY['?1])))
  #|thm ConnectedClosedSubtopology_ALT = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Connected (subtopology alpha s) <=> (∀ e1 e2 : '?1 -> bool, closed_in alpha e1 ∧ closed_in alpha e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY['?1] ==> INTER e1 s = EMPTY['?1] ∨ INTER e2 s = EMPTY['?1]))
  #|thm ConnectedClopen = |- ∀ alpha : topology('?1), Connected alpha <=> (∀ t : '?1 -> bool, open_in alpha t ∧ closed_in alpha t ==> t = EMPTY['?1] ∨ t = topspace alpha)
  #|thm ConnectedClosedSet = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in alpha s ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, closed_in alpha e1 ∧ closed_in alpha e2 ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1]) ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY['?1]))
  #|thm ConnectedOpenSet = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s ==> (Connected (subtopology alpha s) <=> ¬(∃ e1 e2 : '?1 -> bool, open_in alpha e1 ∧ open_in alpha e2 ∧ ¬(e1 = EMPTY['?1]) ∧ ¬(e2 = EMPTY['?1]) ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY['?1]))
  #|thm ConnectedEmpty = |- ∀ alpha : topology('?1), Connected (subtopology alpha EMPTY['?1])
  #|thm ConnectedSing = |- ∀ alpha : topology('?1), ∀ a : '?1, IN a (topspace alpha) ==> Connected (subtopology alpha (INSERT a EMPTY['?1]))
  #|thm ConnectedUnions = |- ∀ alpha : topology('?1), ∀ P : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s P ==> SUBSET s (topspace alpha)) ==> (∀ s : '?1 -> bool, IN s P ==> Connected (subtopology alpha s)) ∧ ¬(INTERS P = EMPTY['?1]) ==> Connected (subtopology alpha (UNIONS P))
  #|thm ConnectedUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ∧ ¬(INTER s t = EMPTY['?1]) ∧ Connected (subtopology alpha s) ∧ Connected (subtopology alpha t) ==> Connected (subtopology alpha (UNION s t))
  #|thm ConnectedDiffOpenFromClosed = |- ∀ alpha : topology('?1), ∀ s t u : '?1 -> bool, SUBSET u (topspace alpha) ==> SUBSET s t ∧ SUBSET t u ∧ open_in alpha s ∧ closed_in alpha t ∧ Connected (subtopology alpha u) ∧ Connected (subtopology alpha (DIFF t s)) ==> Connected (subtopology alpha (DIFF u s))
  #|thm ConnectedDisjointUnionsOpenUniquePart1 = |- ∀ alpha : topology('?1), ∀ f f' : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, ∀ a : '?1, pairwise DISJOINT['?1] f ∧ pairwise DISJOINT['?1] f' ∧ (∀ s : '?1 -> bool, IN s f ==> open_in alpha s ∧ Connected (subtopology alpha s) ∧ ¬(s = EMPTY['?1])) ∧ (∀ s : '?1 -> bool, IN s f' ==> open_in alpha s ∧ Connected (subtopology alpha s) ∧ ¬(s = EMPTY['?1])) ∧ UNIONS f = UNIONS f' ∧ IN s f ∧ IN t f' ∧ IN a s ∧ IN a t ==> SUBSET s t
  #|thm ConnectedDisjointUnionsOpenUnique = |- ∀ alpha : topology('?1), ∀ f f' : ('?1 -> bool) -> bool, pairwise DISJOINT['?1] f ∧ pairwise DISJOINT['?1] f' ∧ (∀ s : '?1 -> bool, IN s f ==> open_in alpha s ∧ Connected (subtopology alpha s) ∧ ¬(s = EMPTY['?1])) ∧ (∀ s : '?1 -> bool, IN s f' ==> open_in alpha s ∧ Connected (subtopology alpha s) ∧ ¬(s = EMPTY['?1])) ∧ UNIONS f = UNIONS f' ==> f = f'
  #|thm ConnectedFromClosedUnionAndInter = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ∧ closed_in alpha s ∧ closed_in alpha t ∧ Connected (subtopology alpha (UNION s t)) ∧ Connected (subtopology alpha (INTER s t)) ==> Connected (subtopology alpha s) ∧ Connected (subtopology alpha t)
  #|thm ConnectedFromOpenUnionAndInter = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ∧ open_in alpha s ∧ open_in alpha t ∧ Connected (subtopology alpha (UNION s t)) ∧ Connected (subtopology alpha (INTER s t)) ==> Connected (subtopology alpha s) ∧ Connected (subtopology alpha t)
  #|thm ConnectedInduction = |- ∀ alpha : topology('?1), ∀ P Q s : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ∧ (∀ t : '?1 -> bool, ∀ a : '?1, open_in (subtopology alpha s) t ∧ IN a t ==> (∃ z : '?1, IN z t ∧ P z)) ∧ (∀ a : '?1, IN a s ==> (∃ t : '?1 -> bool, open_in (subtopology alpha s) t ∧ IN a t ∧ (∀ x y : '?1, IN x t ∧ IN y t ∧ P x ∧ P y ∧ Q x ==> Q y))) ==> (∀ a b : '?1, IN a s ∧ IN b s ∧ P a ∧ P b ∧ Q a ==> Q b)
  #|thm ConnectedEquivalenceRelationGen = |- ∀ alpha : topology('?1), ∀ P : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ∧ (∀ x y z : '?1, R x y ∧ R y z ==> R x z) ∧ (∀ t : '?1 -> bool, ∀ a : '?1, open_in (subtopology alpha s) t ∧ IN a t ==> (∃ z : '?1, IN z t ∧ P z)) ∧ (∀ a : '?1, IN a s ==> (∃ t : '?1 -> bool, open_in (subtopology alpha s) t ∧ IN a t ∧ (∀ x y : '?1, IN x t ∧ IN y t ∧ P x ∧ P y ==> R x y))) ==> (∀ a b : '?1, IN a s ∧ IN b s ∧ P a ∧ P b ==> R a b)
  #|thm ConnectedInductionSimple = |- ∀ alpha : topology('?1), ∀ P s : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ∧ (∀ a : '?1, IN a s ==> (∃ t : '?1 -> bool, open_in (subtopology alpha s) t ∧ IN a t ∧ (∀ x y : '?1, IN x t ∧ IN y t ∧ P x ==> P y))) ==> (∀ a b : '?1, IN a s ∧ IN b s ∧ P a ==> P b)
  #|thm ConnectedEquivalenceRelation = |- ∀ alpha : topology('?1), ∀ R : '?1 -> '?1 -> bool, ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ∧ (∀ x y : '?1, R x y ==> R y x) ∧ (∀ x y z : '?1, R x y ∧ R y z ==> R x z) ∧ (∀ a : '?1, IN a s ==> (∃ t : '?1 -> bool, open_in (subtopology alpha s) t ∧ IN a t ∧ (∀ x : '?1, IN x t ==> R a x))) ==> (∀ a b : '?1, IN a s ∧ IN b s ==> R a b)
  #|thm LimitPointOf = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, LimitPointOf alpha s = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (SUBSET s (topspace alpha) ∧ IN x (topspace alpha) ∧ (∀ t : '?1 -> bool, IN x t ∧ open_in alpha t ==> (∃ y : '?1, ¬(y = x) ∧ IN y s ∧ IN y t))) x)
  #|thm IN_LimitPointOf = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, ∀ x : '?1, SUBSET s (topspace alpha) ==> (IN x (LimitPointOf alpha s) <=> IN x (topspace alpha) ∧ (∀ t : '?1 -> bool, IN x t ∧ open_in alpha t ==> (∃ y : '?1, ¬(y = x) ∧ IN y s ∧ IN y t)))
  #|thm NotLimitPointOf = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, ∀ x : '?1, SUBSET s (topspace alpha) ∧ IN x (topspace alpha) ==> (NOTIN x (LimitPointOf alpha s) <=> (∃ t : '?1 -> bool, IN x t ∧ open_in alpha t ∧ INTER s (DIFF t (INSERT x EMPTY['?1])) = EMPTY['?1]))
  #|thm LimptSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> SUBSET s t ==> SUBSET (LimitPointOf alpha s) (LimitPointOf alpha t)
  #|thm ClosedLimpt = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (closed_in alpha s <=> SUBSET (LimitPointOf alpha s) s)
  #|thm LimptEmpty = |- ∀ alpha : topology('?1), ∀ x : '?1, IN x (topspace alpha) ==> NOTIN x (LimitPointOf alpha EMPTY['?1])
  #|thm NoLimitPointImpClosed = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (∀ x : '?1, NOTIN x (LimitPointOf alpha s)) ==> closed_in alpha s
  #|thm LimitPointUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> LimitPointOf alpha (UNION s t) = UNION (LimitPointOf alpha s) (LimitPointOf alpha t)
  #|thm Interior_DEF = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, Interior alpha s = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (SUBSET s (topspace alpha) ∧ (∃ t : '?1 -> bool, open_in alpha t ∧ IN x t ∧ SUBSET t s)) x)
  #|thm Interior_THM = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha s = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (SUBSET s (topspace alpha) ∧ (∃ t : '?1 -> bool, open_in alpha t ∧ IN x t ∧ SUBSET t s)) x)
  #|thm IN_Interior = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, ∀ x : '?1, SUBSET s (topspace alpha) ==> (IN x (Interior alpha s) <=> (∃ t : '?1 -> bool, open_in alpha t ∧ IN x t ∧ SUBSET t s))
  #|thm InteriorEq = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (open_in alpha s <=> s = Interior alpha s)
  #|thm InteriorOpen = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s ==> Interior alpha s = s
  #|thm InteriorEmpty = |- ∀ alpha : topology('?1), Interior alpha EMPTY['?1] = EMPTY['?1]
  #|thm InteriorUniv = |- ∀ alpha : topology('?1), Interior alpha (topspace alpha) = topspace alpha
  #|thm OpenInterior = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> open_in alpha (Interior alpha s)
  #|thm InteriorInterior = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (Interior alpha s) = Interior alpha s
  #|thm InteriorSubset = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Interior alpha s) s
  #|thm InteriorTopspace = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Interior alpha s) (topspace alpha)
  #|thm SubsetInterior = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> SUBSET s t ==> SUBSET (Interior alpha s) (Interior alpha t)
  #|thm InteriorMaximal = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET t s ∧ open_in alpha t ==> SUBSET t (Interior alpha s)
  #|thm InteriorMaximalEq = [alpha : topology('?1)] |- ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> open_in alpha s ==> (SUBSET s (Interior alpha t) <=> SUBSET s t)
  #|thm InteriorUnique = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET t s ∧ open_in alpha t ∧ (∀ t' : '?1 -> bool, SUBSET t' s ∧ open_in alpha t' ==> SUBSET t' t) ==> Interior alpha s = t
  #|thm OpenSubsetInterior = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> open_in alpha s ==> (SUBSET s (Interior alpha t) <=> SUBSET s t)
  #|thm InteriorInter = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> Interior alpha (INTER s t) = INTER (Interior alpha s) (Interior alpha t)
  #|thm InteriorFiniteInters = |- ∀ alpha : topology('?1), ∀ s : ('?1 -> bool) -> bool, FINITE s ==> ¬(s = EMPTY['?1 -> bool]) ==> (∀ t : '?1 -> bool, IN t s ==> SUBSET t (topspace alpha)) ==> Interior alpha (INTERS s) = INTERS (IMAGE (Interior alpha) s)
  #|thm InteriorIntersSubset = |- ∀ alpha : topology('?1), ∀ f : ('?1 -> bool) -> bool, ¬(f = EMPTY['?1 -> bool]) ∧ (∀ t : '?1 -> bool, IN t f ==> SUBSET t (topspace alpha)) ==> SUBSET (Interior alpha (INTERS f)) (INTERS (IMAGE (Interior alpha) f))
  #|thm UnionInteriorSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> SUBSET (UNION (Interior alpha s) (Interior alpha t)) (Interior alpha (UNION s t))
  #|thm InteriorEqEmpty = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Interior alpha s = EMPTY['?1] <=> (∀ t : '?1 -> bool, open_in alpha t ∧ SUBSET t s ==> t = EMPTY['?1]))
  #|thm InteriorEqEmptyAlt = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Interior alpha s = EMPTY['?1] <=> (∀ t : '?1 -> bool, open_in alpha t ∧ ¬(t = EMPTY['?1]) ==> ¬(DIFF t s = EMPTY['?1])))
  #|thm InteriorUnionsOpenSubsets = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> UNIONS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ t : '?1 -> bool, SETSPEC `GEN%PVAR%1` (open_in alpha t ∧ SUBSET t s) t)) = Interior alpha s
  #|thm InteriorClosedUnionEmptyInterior = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> closed_in alpha s ∧ Interior alpha t = EMPTY['?1] ==> Interior alpha (UNION s t) = Interior alpha s
  #|thm InteriorUnionEqEmpty = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> closed_in alpha s ∨ closed_in alpha t ==> (Interior alpha (UNION s t) = EMPTY['?1] <=> Interior alpha s = EMPTY['?1] ∧ Interior alpha t = EMPTY['?1])
  #|thm Closure_DEF = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, Closure alpha s = UNION s (LimitPointOf alpha s)
  #|thm Closure_THM = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha s = UNION s (LimitPointOf alpha s)
  #|thm IN_Closure = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, ∀ x : '?1, SUBSET s (topspace alpha) ==> (IN x (Closure alpha s) <=> IN x (topspace alpha) ∧ (∀ t : '?1 -> bool, IN x t ∧ open_in alpha t ==> (∃ y : '?1, IN y s ∧ IN y t)))
  #|thm ClosureSubset = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET s (Closure alpha s)
  #|thm ClosureTopspace = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Closure alpha s) (topspace alpha)
  #|thm ClosureInterior = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha s = DIFF (topspace alpha) (Interior alpha (DIFF (topspace alpha) s))
  #|thm InteriorClosure = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha s = DIFF (topspace alpha) (Closure alpha (DIFF (topspace alpha) s))
  #|thm ClosedClosure = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in alpha (Closure alpha s)
  #|thm SubsetClosure = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> SUBSET s t ==> SUBSET (Closure alpha s) (Closure alpha t)
  #|thm ClosureHull = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha s = hull (closed_in alpha) s
  #|thm ClosureEq = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Closure alpha s = s <=> closed_in alpha s)
  #|thm ClosureClosed = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, closed_in alpha s ==> Closure alpha s = s
  #|thm ClosureClosure = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha (Closure alpha s) = Closure alpha s
  #|thm ClosureUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> Closure alpha (UNION s t) = UNION (Closure alpha s) (Closure alpha t)
  #|thm ClosureInterSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> SUBSET (Closure alpha (INTER s t)) (INTER (Closure alpha s) (Closure alpha t))
  #|thm ClosureIntersSubset = |- ∀ alpha : topology('?1), ∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> SUBSET s (topspace alpha)) ==> SUBSET (Closure alpha (INTERS f)) (INTERS (IMAGE (Closure alpha) f))
  #|thm ClosureMinimal = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s t ∧ closed_in alpha t ==> SUBSET (Closure alpha s) t
  #|thm ClosureMinimalEq = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in alpha t ==> (SUBSET (Closure alpha s) t <=> SUBSET s t)
  #|thm ClosureUnique = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s t ∧ closed_in alpha t ∧ (∀ u : '?1 -> bool, SUBSET s u ∧ closed_in alpha u ==> SUBSET t u) ==> Closure alpha s = t
  #|thm ClosureUniv = |- ∀ alpha : topology('?1), Closure alpha (topspace alpha) = topspace alpha
  #|thm ClosureEmpty = [alpha : topology('?1)] |- Closure alpha EMPTY['?1] = EMPTY['?1]
  #|thm ClosureUnions = |- ∀ alpha : topology('?1), ∀ f : ('?1 -> bool) -> bool, FINITE f ==> (∀ t : '?1 -> bool, IN t f ==> SUBSET t (topspace alpha)) ==> Closure alpha (UNIONS f) = UNIONS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ t : '?1 -> bool, SETSPEC `GEN%PVAR%1` (IN t f) (Closure alpha t)))
  #|thm ClosureEqEmpty = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Closure alpha s = EMPTY['?1] <=> s = EMPTY['?1])
  #|thm ClosureSubsetEq = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (SUBSET (Closure alpha s) s <=> closed_in alpha s)
  #|thm OpenInterClosureEqEmpty = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> open_in alpha s ==> (INTER s (Closure alpha t) = EMPTY['?1] <=> INTER s t = EMPTY['?1])
  #|thm OpenInterClosureSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET t (topspace alpha) ==> open_in alpha s ==> SUBSET (INTER s (Closure alpha t)) (Closure alpha (INTER s t))
  #|thm ClosureOpenInterSuperset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> open_in alpha s ∧ SUBSET s (Closure alpha t) ==> Closure alpha (INTER s t) = Closure alpha s
  #|thm ClosureComplement = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha (DIFF (topspace alpha) s) = DIFF (topspace alpha) (Interior alpha s)
  #|thm InteriorComplement = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (DIFF (topspace alpha) s) = DIFF (topspace alpha) (Closure alpha s)
  #|thm ClosureInteriorComplement = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> DIFF (topspace alpha) (Closure alpha (Interior alpha s)) = Interior alpha (Closure alpha (DIFF (topspace alpha) s))
  #|thm InteriorClosureComplement = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> DIFF (topspace alpha) (Interior alpha (Closure alpha s)) = Closure alpha (Interior alpha (DIFF (topspace alpha) s))
  #|thm ConnectedIntermediateClosure = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ∧ SUBSET s t ∧ SUBSET t (Closure alpha s) ==> Connected (subtopology alpha t)
  #|thm ConnectedClosure = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Connected (subtopology alpha s) ==> Connected (subtopology alpha (Closure alpha s))
  #|thm ConnectedUnionStrong = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> Connected (subtopology alpha s) ∧ Connected (subtopology alpha t) ∧ ¬(INTER (Closure alpha s) t = EMPTY['?1]) ==> Connected (subtopology alpha (UNION s t))
  #|thm InteriorDiff = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> Interior alpha (DIFF s t) = DIFF (Interior alpha s) (Closure alpha t)
  #|thm ClosedInLimpt = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> (closed_in (subtopology alpha t) s <=> SUBSET s t ∧ SUBSET (INTER (LimitPointOf alpha s) t) s)
  #|thm ClosedInLimpt_ALT = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> (closed_in (subtopology alpha t) s <=> SUBSET s t ∧ (∀ x : '?1, IN x (LimitPointOf alpha s) ∧ IN x t ==> IN x s))
  #|thm ClosedInInterClosure = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> (closed_in (subtopology alpha s) t <=> INTER s (Closure alpha t) = t)
  #|thm `InteriorClosureIdemp#v1` = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (Closure alpha (Interior alpha (Closure alpha s))) = Interior alpha (Closure alpha s)
  #|thm InteriorClosureIdemp = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (Closure alpha (Interior alpha (Closure alpha s))) = Interior alpha (Closure alpha s)
  #|thm ClosureInteriorIdemp = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha (Interior alpha (Closure alpha (Interior alpha s))) = Closure alpha (Interior alpha s)
  #|thm InteriorClosureDiffSpaceEmpty = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (DIFF (Closure alpha s) s) = EMPTY['?1]
  #|thm NowhereDenseUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> (Interior alpha (Closure alpha (UNION s t)) = EMPTY['?1] <=> Interior alpha (Closure alpha s) = EMPTY['?1] ∧ Interior alpha (Closure alpha t) = EMPTY['?1])
  #|thm NowhereDense = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (Interior alpha (Closure alpha s) = EMPTY['?1] <=> (∀ t : '?1 -> bool, open_in alpha t ∧ ¬(t = EMPTY['?1]) ==> (∃ u : '?1 -> bool, open_in alpha u ∧ ¬(u = EMPTY['?1]) ∧ SUBSET u t ∧ INTER u s = EMPTY['?1])))
  #|thm InteriorClosureInterOpen = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, open_in alpha s ∧ open_in alpha t ==> Interior alpha (Closure alpha (INTER s t)) = INTER (Interior alpha (Closure alpha s)) (Interior alpha (Closure alpha t))
  #|thm ClosureInteriorUnionClosed = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, closed_in alpha s ∧ closed_in alpha t ==> Closure alpha (Interior alpha (UNION s t)) = UNION (Closure alpha (Interior alpha s)) (Closure alpha (Interior alpha t))
  #|thm RegularOpenInter = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> Interior alpha (Closure alpha s) = s ∧ Interior alpha (Closure alpha t) = t ==> Interior alpha (Closure alpha (INTER s t)) = INTER s t
  #|thm RegularClosedUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> Closure alpha (Interior alpha s) = s ∧ Closure alpha (Interior alpha t) = t ==> Closure alpha (Interior alpha (UNION s t)) = UNION s t
  #|thm DiffClosureSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET s (topspace alpha) ∧ SUBSET t (topspace alpha) ==> SUBSET (DIFF (Closure alpha s) (Closure alpha t)) (Closure alpha (DIFF s t))
  #|thm Frontier_DEF = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, Frontier alpha s = DIFF (Closure alpha s) (Interior alpha s)
  #|thm Frontier_THM = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Frontier alpha s = DIFF (Closure alpha s) (Interior alpha s)
  #|thm FrontierTopspace = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Frontier alpha s) (topspace alpha)
  #|thm FrontierClosed = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> closed_in alpha (Frontier alpha s)
  #|thm FrontierClosures = [alpha : topology('?1)] |- ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Frontier alpha s = INTER (Closure alpha s) (Closure alpha (DIFF (topspace alpha) s))
  #|thm FrontierStraddle = |- ∀ alpha : topology('?1), ∀ a : '?1, ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (IN a (Frontier alpha s) <=> IN a (topspace alpha) ∧ (∀ t : '?1 -> bool, open_in alpha t ∧ IN a t ==> (∃ x : '?1, IN x s ∧ IN x t) ∧ (∃ x : '?1, ¬IN x s ∧ IN x t)))
  #|thm FrontierSubsetClosed = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, closed_in alpha s ==> SUBSET (Frontier alpha s) s
  #|thm FrontierEmpty = |- ∀ alpha : topology('?1), Frontier alpha EMPTY['?1] = EMPTY['?1]
  #|thm FrontierUniv = |- ∀ alpha : topology('?1), Frontier alpha (topspace alpha) = EMPTY['?1]
  #|thm FrontierSubsetEq = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (SUBSET (Frontier alpha s) s <=> closed_in alpha s)
  #|thm `FrontierComplement#v1` = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Frontier alpha (DIFF (topspace alpha) s) = Frontier alpha s
  #|thm FrontierComplement = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Frontier alpha (DIFF (topspace alpha) s) = Frontier alpha s
  #|thm FrontierDisjointEq = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (INTER (Frontier alpha s) s = EMPTY['?1] <=> open_in alpha s)
  #|thm FrontierInterSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> SUBSET (Frontier alpha (INTER s t)) (UNION (Frontier alpha s) (Frontier alpha t))
  #|thm FrontierUnionSubset = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> SUBSET (Frontier alpha (UNION s t)) (UNION (Frontier alpha s) (Frontier alpha t))
  #|thm FrontierInteriors = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Frontier alpha s = DIFF (DIFF (topspace alpha) (Interior alpha s)) (Interior alpha (DIFF (topspace alpha) s))
  #|thm FrontierFrontierSubset = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Frontier alpha (Frontier alpha s)) (Frontier alpha s)
  #|thm InteriorFrontier = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Interior alpha (Frontier alpha s) = DIFF (Interior alpha (Closure alpha s)) (Closure alpha (Interior alpha s))
  #|thm InteriorFrontierEmpty = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s ∨ closed_in alpha s ==> Interior alpha (Frontier alpha s) = EMPTY['?1]
  #|thm FrontierFrontier = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, open_in alpha s ∨ closed_in alpha s ==> Frontier alpha (Frontier alpha s) = Frontier alpha s
  #|thm UnionFrontierPart1 = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> SUBSET (INTER (Frontier alpha s) (Interior alpha t)) (Frontier alpha (INTER s t))
  #|thm UnionFrontierPart2 = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> SUBSET (DIFF (Frontier alpha s) (Frontier alpha t)) (UNION (Frontier alpha (INTER s t)) (Frontier alpha (UNION s t)))
  #|thm UnionFrontierPart3 = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, ∀ a : '?1, SUBSET (UNION s t) (topspace alpha) ==> IN a (Frontier alpha s) ∧ NOTIN a (Frontier alpha t) ==> IN a (Frontier alpha (INTER s t)) ∨ IN a (Frontier alpha (UNION s t))
  #|thm UnionFrontier = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> UNION (Frontier alpha s) (Frontier alpha t) = UNION (Frontier alpha (UNION s t)) (UNION (Frontier alpha (INTER s t)) (INTER (Frontier alpha s) (Frontier alpha t)))
  #|thm ConnectedInterFrontier = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> Connected (subtopology alpha s) ∧ ¬(INTER s t = EMPTY['?1]) ∧ ¬(DIFF s t = EMPTY['?1]) ==> ¬(INTER s (Frontier alpha t) = EMPTY['?1])
  #|thm InteriorClosedEqEmptyAsFrontier = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> (closed_in alpha s ∧ Interior alpha s = EMPTY['?1] <=> (∃ t : '?1 -> bool, open_in alpha t ∧ s = Frontier alpha t))
  #|thm ClosureUnionFrontier = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> Closure alpha s = UNION s (Frontier alpha s)
  #|thm FrontierInteriorSubset = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Frontier alpha (Interior alpha s)) (Frontier alpha s)
  #|thm FrontierClosureSubset = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> SUBSET (Frontier alpha (Closure alpha s)) (Frontier alpha s)
  #|thm SetDiffFrontier = |- ∀ alpha : topology('?1), ∀ s : '?1 -> bool, SUBSET s (topspace alpha) ==> DIFF s (Frontier alpha s) = Interior alpha s
  #|thm FrontierInterSubsetInter = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> SUBSET (Frontier alpha (INTER s t)) (UNION (INTER (Closure alpha s) (Frontier alpha t)) (INTER (Frontier alpha s) (Closure alpha t)))
  #|thm FrontierUnionPart1 = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> INTER (Closure alpha s) (Closure alpha t) = EMPTY['?1] ==> INTER (Frontier alpha s) (Interior alpha (UNION s t)) = EMPTY['?1]
  #|thm FrontierUnion = |- ∀ alpha : topology('?1), ∀ s t : '?1 -> bool, SUBSET (UNION s t) (topspace alpha) ==> INTER (Closure alpha s) (Closure alpha t) = EMPTY['?1] ==> Frontier alpha (UNION s t) = UNION (Frontier alpha s) (Frontier alpha t)
  #|thm open_def = |- ∀ s : cart(real, '?1) -> bool, open s <=> (∀ x : cart(real, '?1), IN x s ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ x' : cart(real, '?1), real_lt (distance (x', x)) e ==> IN x' s)))
  #|thm closed = |- ∀ s : cart(real, '?1) -> bool, closed s <=> open (DIFF UNIV[cart(real, '?1)] s)
  #|thm euclidean = |- euclidean['?1] = mk_topology (UNIV[cart(real, '?1)], open['?1])
  #|thm OPEN_EMPTY = |- open EMPTY[cart(real, '?1)]
  #|thm OPEN_UNIV = |- open UNIV[cart(real, '?1)]
  #|thm OPEN_INTER = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ open t ==> open (INTER s t)
  #|thm OPEN_UNIONS = [f : (cart(real, '?1) -> bool) -> bool] |- (∀ s : cart(real, '?1) -> bool, IN s f ==> open s) ==> open (UNIONS f)
  #|thm IstopologyEuclidean = |- istopology (UNIV[cart(real, '?1)], open['?1])
  #|thm OPEN_IN = |- open['?1] = open_in euclidean['?1]
  #|thm TOPSPACE_EUCLIDEAN = |- topspace euclidean['?1] = UNIV[cart(real, '?1)]
  #|thm OPEN_EXISTS_IN = |- ∀ P : '?1 -> bool, ∀ Q : '?1 -> cart(real, '?2) -> bool, (∀ a : '?1, P a ==> open (GSPEC (λ `GEN%PVAR%1` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> open (GSPEC (λ `GEN%PVAR%2` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%2` (∃ a : '?1, P a ∧ Q a x) x))
  #|thm OPEN_EXISTS = |- ∀ Q : '?1 -> cart(real, '?2) -> bool, (∀ a : '?1, open (GSPEC (λ `GEN%PVAR%1` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> open (GSPEC (λ `GEN%PVAR%2` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%2` (∃ a : '?1, Q a x) x))
  #|thm TOPSPACE_EUCLIDEAN_SUBTOPOLOGY = |- ∀ s : cart(real, '?1) -> bool, topspace (subtopology euclidean['?1] s) = s
  #|thm OPEN_IN_REFL = |- ∀ s : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) s
  #|thm CLOSED_IN_REFL = |- ∀ s : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] s) s
  #|thm CLOSED_IN = |- ∀ s : '?1, closed['?2] = closed_in euclidean['?2]
  #|thm OPEN_UNION = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ open t ==> open (UNION s t)
  #|thm OPEN_SUBOPEN = |- ∀ s : cart(real, '?1) -> bool, open s <=> (∀ x : cart(real, '?1), IN x s ==> (∃ t : cart(real, '?1) -> bool, open t ∧ IN x t ∧ SUBSET t s))
  #|thm CLOSED_EMPTY = |- closed EMPTY[cart(real, '?1)]
  #|thm CLOSED_UNIV = |- closed UNIV[cart(real, '?1)]
  #|thm CLOSED_UNION = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ closed t ==> closed (UNION s t)
  #|thm CLOSED_INTER = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ closed t ==> closed (INTER s t)
  #|thm CLOSED_INTERS = |- ∀ f : (cart(real, '?1) -> bool) -> bool, (∀ s : cart(real, '?1) -> bool, IN s f ==> closed s) ==> closed (INTERS f)
  #|thm CLOSED_FORALL_IN = |- ∀ P : '?1 -> bool, ∀ Q : '?1 -> cart(real, '?2) -> bool, (∀ a : '?1, P a ==> closed (GSPEC (λ `GEN%PVAR%1` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> closed (GSPEC (λ `GEN%PVAR%2` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%2` (∀ a : '?1, P a ==> Q a x) x))
  #|thm CLOSED_FORALL = |- ∀ Q : '?1 -> cart(real, '?2) -> bool, (∀ a : '?1, closed (GSPEC (λ `GEN%PVAR%1` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%1` (Q a x) x))) ==> closed (GSPEC (λ `GEN%PVAR%2` : cart(real, '?2), ∃ x : cart(real, '?2), SETSPEC `GEN%PVAR%2` (∀ a : '?1, Q a x) x))
  #|thm OPEN_CLOSED = |- ∀ s : cart(real, '?1) -> bool, open s <=> closed (DIFF UNIV[cart(real, '?1)] s)
  #|thm OPEN_DIFF = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ closed t ==> open (DIFF s t)
  #|thm CLOSED_DIFF = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ open t ==> closed (DIFF s t)
  #|thm OPEN_INTERS = |- ∀ s : (cart(real, '?1) -> bool) -> bool, FINITE s ∧ (∀ t : cart(real, '?1) -> bool, IN t s ==> open t) ==> open (INTERS s)
  #|thm CLOSED_UNIONS = |- ∀ s : (cart(real, '?1) -> bool) -> bool, FINITE s ∧ (∀ t : cart(real, '?1) -> bool, IN t s ==> closed t) ==> closed (UNIONS s)
  #|thm ball = |- ∀ x : cart(real, '?1), ∀ e : real, ball (x, e) = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (real_lt (distance (x, y)) e) y)
  #|thm cball = |- ∀ x : cart(real, '?1), ∀ e : real, cball (x, e) = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (real_le (distance (x, y)) e) y)
  #|thm IN_BALL = |- ∀ x y : cart(real, '?1), ∀ e : real, IN y (ball (x, e)) <=> real_lt (distance (x, y)) e
  #|thm IN_CBALL = |- ∀ x y : cart(real, '?1), ∀ e : real, IN y (cball (x, e)) <=> real_le (distance (x, y)) e
  #|thm BALL_SUBSET_CBALL = |- ∀ x : cart(real, '?1), ∀ e : real, SUBSET (ball (x, e)) (cball (x, e))
  #|thm OPEN_BALL = |- ∀ x : cart(real, '?1), ∀ e : real, open (ball (x, e))
  #|thm CENTRE_IN_BALL = |- ∀ x : cart(real, '?1), ∀ e : real, IN x (ball (x, e)) <=> real_lt (real_of_num 0) e
  #|thm OPEN_CONTAINS_BALL = |- ∀ s : cart(real, '?1) -> bool, open s <=> (∀ x : cart(real, '?1), IN x s ==> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (ball (x, e)) s))
  #|thm HALF_CBALL_IN_BALL = [x : cart(real, '?1)] |- ∀ e : real, real_lt (real_of_num 0) e ==> real_lt (real_of_num 0) (real_div e (real_of_num 2)) ∧ real_lt (real_div e (real_of_num 2)) e ∧ SUBSET (cball (x, real_div e (real_of_num 2))) (ball (x, e))
  #|thm OPEN_IN_CONTAINS_CBALL_LEMMA = |- ∀ t s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), IN x s ==> ((∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (INTER (ball (x, e)) t) s) <=> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (INTER (cball (x, e)) t) s))
  #|thm OPEN_IN_OPEN = |- ∀ s u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s <=> (∃ t : cart(real, '?1) -> bool, open t ∧ s = INTER u t)
  #|thm OPEN_IN_INTER_OPEN = |- ∀ s t u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s ∧ open t ==> open_in (subtopology euclidean['?1] u) (INTER s t)
  #|thm OPEN_IN_OPEN_INTER = |- ∀ u s : cart(real, '?1) -> bool, open s ==> open_in (subtopology euclidean['?1] u) (INTER u s)
  #|thm OPEN_OPEN_IN_TRANS = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ open t ∧ SUBSET t s ==> open_in (subtopology euclidean['?1] s) t
  #|thm OPEN_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ∧ open s ==> open_in (subtopology euclidean['?1] t) s
  #|thm CLOSED_IN_CLOSED = |- ∀ s u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) s <=> (∃ t : cart(real, '?1) -> bool, closed t ∧ s = INTER u t)
  #|thm CLOSED_SUBSET_EQ = |- ∀ u s : cart(real, '?1) -> bool, closed s ==> (closed_in (subtopology euclidean['?1] u) s <=> SUBSET s u)
  #|thm CLOSED_IN_INTER_CLOSED = |- ∀ s t u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) s ∧ closed t ==> closed_in (subtopology euclidean['?1] u) (INTER s t)
  #|thm CLOSED_IN_CLOSED_INTER = |- ∀ u s : cart(real, '?1) -> bool, closed s ==> closed_in (subtopology euclidean['?1] u) (INTER u s)
  #|thm CLOSED_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ∧ closed s ==> closed_in (subtopology euclidean['?1] t) s
  #|thm OPEN_IN_SUBSET_TRANS = |- ∀ s t u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s ∧ SUBSET s t ∧ SUBSET t u ==> open_in (subtopology euclidean['?1] t) s
  #|thm CLOSED_IN_SUBSET_TRANS = |- ∀ s t u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) s ∧ SUBSET s t ∧ SUBSET t u ==> closed_in (subtopology euclidean['?1] t) s
  #|thm OPEN_IN_CONTAINS_BALL_LEMMA = |- ∀ t s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), IN x s ==> ((∃ E : cart(real, '?1) -> bool, open E ∧ IN x E ∧ SUBSET (INTER E t) s) <=> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (INTER (ball (x, e)) t) s))
  #|thm OPEN_IN_CONTAINS_BALL = |- ∀ s t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] t) s <=> SUBSET s t ∧ (∀ x : cart(real, '?1), IN x s ==> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (INTER (ball (x, e)) t) s))
  #|thm OPEN_IN_CONTAINS_CBALL = |- ∀ s t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] t) s <=> SUBSET s t ∧ (∀ x : cart(real, '?1), IN x s ==> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (INTER (cball (x, e)) t) s))
  #|thm open_in = |- ∀ u s : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s <=> SUBSET s u ∧ (∀ x : cart(real, '?1), IN x s ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ x' : cart(real, '?1), IN x' u ∧ real_lt (distance (x', x)) e ==> IN x' s)))
  #|thm OPEN_IN_TRANS = |- ∀ s t u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] t) s ∧ open_in (subtopology euclidean['?1] u) t ==> open_in (subtopology euclidean['?1] u) s
  #|thm OPEN_IN_TRANS_EQ = |- ∀ s t : cart(real, '?1) -> bool, (∀ u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] t) u ==> open_in (subtopology euclidean['?1] s) t) <=> open_in (subtopology euclidean['?1] s) t
  #|thm OPEN_IN_OPEN_TRANS = |- ∀ u s : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s ∧ open u ==> open s
  #|thm CLOSED_IN_TRANS = |- ∀ s t u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] t) s ∧ closed_in (subtopology euclidean['?1] u) t ==> closed_in (subtopology euclidean['?1] u) s
  #|thm CLOSED_IN_TRANS_EQ = |- ∀ s t : cart(real, '?1) -> bool, (∀ u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] t) u ==> closed_in (subtopology euclidean['?1] s) t) <=> closed_in (subtopology euclidean['?1] s) t
  #|thm CLOSED_IN_CLOSED_TRANS = |- ∀ s u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) s ∧ closed u ==> closed s
  #|thm OPEN_IN_SUBTOPOLOGY_INTER_SUBSET = |- ∀ s u v : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) (INTER u s) ∧ SUBSET v u ==> open_in (subtopology euclidean['?1] v) (INTER v s)
  #|thm OPEN_IN_OPEN_EQ = |- ∀ s t : cart(real, '?1) -> bool, open s ==> (open_in (subtopology euclidean['?1] s) t <=> open t ∧ SUBSET t s)
  #|thm CLOSED_IN_CLOSED_EQ = |- ∀ s t : cart(real, '?1) -> bool, closed s ==> (closed_in (subtopology euclidean['?1] s) t <=> closed t ∧ SUBSET t s)
  #|thm OPEN_IN_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s t : cart(real, '?1) -> bool, linear f ∧ (∀ x y : cart(real, '?1), f x = f y ==> x = y) ==> (open_in (subtopology euclidean['?2] (IMAGE f t)) (IMAGE f s) <=> open_in (subtopology euclidean['?1] t) s)
  #|thm CLOSED_IN_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s t : cart(real, '?1) -> bool, linear f ∧ (∀ x y : cart(real, '?1), f x = f y ==> x = y) ==> (closed_in (subtopology euclidean['?2] (IMAGE f t)) (IMAGE f s) <=> closed_in (subtopology euclidean['?1] t) s)
  #|thm OPEN_IN_SUBTOPOLOGY = |- ∀ u s : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) s <=> (∃ t : cart(real, '?1) -> bool, open_in euclidean['?1] t ∧ s = INTER t u)
  #|thm TOPSPACE_SUBTOPOLOGY = |- ∀ u : cart(real, '?1) -> bool, topspace (subtopology euclidean['?1] u) = INTER (topspace euclidean['?1]) u
  #|thm CLOSED_IN_SUBTOPOLOGY = |- ∀ u s : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) s <=> (∃ t : cart(real, '?1) -> bool, closed_in euclidean['?1] t ∧ s = INTER t u)
  #|thm OPEN_IN_SUBTOPOLOGY_REFL = |- ∀ u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] u) u <=> SUBSET u (topspace euclidean['?1])
  #|thm CLOSED_IN_SUBTOPOLOGY_REFL = |- ∀ u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] u) u <=> SUBSET u (topspace euclidean['?1])
  #|thm SUBTOPOLOGY_UNIV = |- subtopology euclidean['?1] UNIV[cart(real, '?1)] = euclidean['?1]
  #|thm SUBTOPOLOGY_SUPERSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET (topspace euclidean['?1]) s ==> subtopology euclidean['?1] s = euclidean['?1]
  #|thm OPEN_IN_IMP_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ==> SUBSET t s
  #|thm CLOSED_IN_IMP_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] s) t ==> SUBSET t s
  #|thm OPEN_IN_SUBTOPOLOGY_UNION = |- ∀ s t u : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] t) s ∧ open_in (subtopology euclidean['?1] u) s ==> open_in (subtopology euclidean['?1] (UNION t u)) s
  #|thm CLOSED_IN_SUBTOPOLOGY_UNION = |- ∀ s t u : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] t) s ∧ closed_in (subtopology euclidean['?1] u) s ==> closed_in (subtopology euclidean['?1] (UNION t u)) s
  #|thm connected_DEF = |- ∀ s : cart(real, '?1) -> bool, connected s <=> Connected (subtopology euclidean['?1] s)
  #|thm connected = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, open e1 ∧ open e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY[cart(real, '?1)] ∧ ¬(INTER e1 s = EMPTY[cart(real, '?1)]) ∧ ¬(INTER e2 s = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_CLOSED = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, closed e1 ∧ closed e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 (INTER e2 s) = EMPTY[cart(real, '?1)] ∧ ¬(INTER e1 s = EMPTY[cart(real, '?1)]) ∧ ¬(INTER e2 s = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_OPEN_IN = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) e1 ∧ open_in (subtopology euclidean['?1] s) e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 e2 = EMPTY[cart(real, '?1)] ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_OPEN_IN_EQ = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) e1 ∧ open_in (subtopology euclidean['?1] s) e2 ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY[cart(real, '?1)] ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_CLOSED_IN = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] s) e1 ∧ closed_in (subtopology euclidean['?1] s) e2 ∧ SUBSET s (UNION e1 e2) ∧ INTER e1 e2 = EMPTY[cart(real, '?1)] ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_CLOSED_IN_EQ = |- ∀ s : cart(real, '?1) -> bool, connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] s) e1 ∧ closed_in (subtopology euclidean['?1] s) e2 ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY[cart(real, '?1)] ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_CLOPEN = |- ∀ s : cart(real, '?1) -> bool, connected s <=> (∀ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ closed_in (subtopology euclidean['?1] s) t ==> t = EMPTY[cart(real, '?1)] ∨ t = s)
  #|thm CONNECTED_CLOSED_SET = |- ∀ s : cart(real, '?1) -> bool, closed s ==> (connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, closed e1 ∧ closed e2 ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]) ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_OPEN_SET = |- ∀ s : cart(real, '?1) -> bool, open s ==> (connected s <=> ¬(∃ e1 e2 : cart(real, '?1) -> bool, open e1 ∧ open e2 ∧ ¬(e1 = EMPTY[cart(real, '?1)]) ∧ ¬(e2 = EMPTY[cart(real, '?1)]) ∧ UNION e1 e2 = s ∧ INTER e1 e2 = EMPTY[cart(real, '?1)]))
  #|thm CONNECTED_EMPTY = |- connected EMPTY[cart(real, '?1)]
  #|thm CONNECTED_SING = |- ∀ a : cart(real, '?1), connected (INSERT a EMPTY[cart(real, '?1)])
  #|thm CONNECTED_UNIONS = |- ∀ P : (cart(real, '?1) -> bool) -> bool, (∀ s : cart(real, '?1) -> bool, IN s P ==> connected s) ∧ ¬(INTERS P = EMPTY[cart(real, '?1)]) ==> connected (UNIONS P)
  #|thm CONNECTED_UNION = |- ∀ s t : cart(real, '?1) -> bool, connected s ∧ connected t ∧ ¬(INTER s t = EMPTY[cart(real, '?1)]) ==> connected (UNION s t)
  #|thm CONNECTED_DIFF_OPEN_FROM_CLOSED = |- ∀ s t u : cart(real, '?1) -> bool, SUBSET s t ∧ SUBSET t u ∧ open s ∧ closed t ∧ connected u ∧ connected (DIFF t s) ==> connected (DIFF u s)
  #|thm CONNECTED_DISJOINT_UNIONS_OPEN_UNIQUE = |- ∀ f f' : (cart(real, '?1) -> bool) -> bool, pairwise DISJOINT[cart(real, '?1)] f ∧ pairwise DISJOINT[cart(real, '?1)] f' ∧ (∀ s : cart(real, '?1) -> bool, IN s f ==> open s ∧ connected s ∧ ¬(s = EMPTY[cart(real, '?1)])) ∧ (∀ s : cart(real, '?1) -> bool, IN s f' ==> open s ∧ connected s ∧ ¬(s = EMPTY[cart(real, '?1)])) ∧ UNIONS f = UNIONS f' ==> f = f'
  #|thm CONNECTED_FROM_CLOSED_UNION_AND_INTER = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ closed t ∧ connected (UNION s t) ∧ connected (INTER s t) ==> connected s ∧ connected t
  #|thm CONNECTED_FROM_OPEN_UNION_AND_INTER = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ open t ∧ connected (UNION s t) ∧ connected (INTER s t) ==> connected s ∧ connected t
  #|thm CONNECTED_INDUCTION = |- ∀ P Q s : cart(real, '?1) -> bool, connected s ∧ (∀ t : cart(real, '?1) -> bool, ∀ a : cart(real, '?1), open_in (subtopology euclidean['?1] s) t ∧ IN a t ==> (∃ z : cart(real, '?1), IN z t ∧ P z)) ∧ (∀ a : cart(real, '?1), IN a s ==> (∃ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ IN a t ∧ (∀ x y : cart(real, '?1), IN x t ∧ IN y t ∧ P x ∧ P y ∧ Q x ==> Q y))) ==> (∀ a b : cart(real, '?1), IN a s ∧ IN b s ∧ P a ∧ P b ∧ Q a ==> Q b)
  #|thm CONNECTED_EQUIVALENCE_RELATION_GEN_LEMMA = |- ∀ P : cart(real, '?1) -> bool, ∀ R : cart(real, '?1) -> cart(real, '?1) -> bool, ∀ s : cart(real, '?1) -> bool, connected s ∧ (∀ x y z : cart(real, '?1), R x y ∧ R y z ==> R x z) ∧ (∀ t : cart(real, '?1) -> bool, ∀ a : cart(real, '?1), open_in (subtopology euclidean['?1] s) t ∧ IN a t ==> (∃ z : cart(real, '?1), IN z t ∧ P z)) ∧ (∀ a : cart(real, '?1), IN a s ==> (∃ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ IN a t ∧ (∀ x y : cart(real, '?1), IN x t ∧ IN y t ∧ P x ∧ P y ==> R x y))) ==> (∀ a b : cart(real, '?1), IN a s ∧ IN b s ∧ P a ∧ P b ==> R a b)
  #|thm CONNECTED_EQUIVALENCE_RELATION_GEN = |- ∀ P : cart(real, '?1) -> bool, ∀ R : cart(real, '?1) -> cart(real, '?1) -> bool, ∀ s : cart(real, '?1) -> bool, connected s ∧ (∀ x y : cart(real, '?1), R x y ==> R y x) ∧ (∀ x y z : cart(real, '?1), R x y ∧ R y z ==> R x z) ∧ (∀ t : cart(real, '?1) -> bool, ∀ a : cart(real, '?1), open_in (subtopology euclidean['?1] s) t ∧ IN a t ==> (∃ z : cart(real, '?1), IN z t ∧ P z)) ∧ (∀ a : cart(real, '?1), IN a s ==> (∃ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ IN a t ∧ (∀ x y : cart(real, '?1), IN x t ∧ IN y t ∧ P x ∧ P y ==> R x y))) ==> (∀ a b : cart(real, '?1), IN a s ∧ IN b s ∧ P a ∧ P b ==> R a b)
  #|thm CONNECTED_INDUCTION_SIMPLE = |- ∀ P s : cart(real, '?1) -> bool, connected s ∧ (∀ a : cart(real, '?1), IN a s ==> (∃ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ IN a t ∧ (∀ x y : cart(real, '?1), IN x t ∧ IN y t ∧ P x ==> P y))) ==> (∀ a b : cart(real, '?1), IN a s ∧ IN b s ∧ P a ==> P b)
  #|thm CONNECTED_EQUIVALENCE_RELATION = |- ∀ R : cart(real, '?1) -> cart(real, '?1) -> bool, ∀ s : cart(real, '?1) -> bool, connected s ∧ (∀ x y : cart(real, '?1), R x y ==> R y x) ∧ (∀ x y z : cart(real, '?1), R x y ∧ R y z ==> R x z) ∧ (∀ a : cart(real, '?1), IN a s ==> (∃ t : cart(real, '?1) -> bool, open_in (subtopology euclidean['?1] s) t ∧ IN a t ∧ (∀ x : cart(real, '?1), IN x t ==> R a x))) ==> (∀ a b : cart(real, '?1), IN a s ∧ IN b s ==> R a b)
  #|thm limit_point_of_DEF = |- ∀ x : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, limit_point_of x s <=> IN x (LimitPointOf euclidean['?1] s)
  #|thm limit_point_of = [x : cart(real, '?1), s : cart(real, '?1) -> bool] |- limit_point_of x s <=> (∀ t : cart(real, '?1) -> bool, IN x t ∧ open t ==> (∃ y : cart(real, '?1), ¬(y = x) ∧ IN y s ∧ IN y t))
  #|thm LIMPT_SUBSET = |- ∀ x : cart(real, '?1), ∀ s t : cart(real, '?1) -> bool, limit_point_of x s ∧ SUBSET s t ==> limit_point_of x t
  #|thm CLOSED_LIMPT = |- ∀ s : cart(real, '?1) -> bool, closed s <=> (∀ x : cart(real, '?1), limit_point_of x s ==> IN x s)
  #|thm LIMPT_EMPTY = |- ∀ x : cart(real, '?1), ¬limit_point_of x EMPTY[cart(real, '?1)]
  #|thm NO_LIMIT_POINT_IMP_CLOSED = |- ∀ s : cart(real, '?1) -> bool, ¬(∃ x : cart(real, '?1), limit_point_of x s) ==> closed s
  #|thm LIMIT_POINT_UNION = |- ∀ s t : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), limit_point_of x (UNION s t) <=> limit_point_of x s ∨ limit_point_of x t
  #|thm LimitPointOf_euclidean = |- ∀ s : cart(real, '?1) -> bool, LimitPointOf euclidean['?1] s = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x : cart(real, '?1), SETSPEC `GEN%PVAR%1` (limit_point_of x s) x)
  #|thm interior_DEF = |- interior['?1] = Interior euclidean['?1]
  #|thm interior = |- ∀ s : cart(real, '?1) -> bool, interior s = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x : cart(real, '?1), SETSPEC `GEN%PVAR%1` (∃ t : cart(real, '?1) -> bool, open t ∧ IN x t ∧ SUBSET t s) x)
  #|thm INTERIOR_EQ = |- ∀ s : cart(real, '?1) -> bool, interior s = s <=> open s
  #|thm INTERIOR_OPEN = |- ∀ s : cart(real, '?1) -> bool, open s ==> interior s = s
  #|thm INTERIOR_EMPTY = |- interior EMPTY[cart(real, '?1)] = EMPTY[cart(real, '?1)]
  #|thm INTERIOR_UNIV = |- interior UNIV[cart(real, '?1)] = UNIV[cart(real, '?1)]
  #|thm OPEN_INTERIOR = |- ∀ s : cart(real, '?1) -> bool, open (interior s)
  #|thm INTERIOR_INTERIOR = |- ∀ s : cart(real, '?1) -> bool, interior (interior s) = interior s
  #|thm INTERIOR_SUBSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET (interior s) s
  #|thm SUBSET_INTERIOR = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ==> SUBSET (interior s) (interior t)
  #|thm INTERIOR_MAXIMAL = |- ∀ s t : cart(real, '?1) -> bool, SUBSET t s ∧ open t ==> SUBSET t (interior s)
  #|thm INTERIOR_MAXIMAL_EQ = |- ∀ s t : cart(real, '?1) -> bool, open s ==> (SUBSET s (interior t) <=> SUBSET s t)
  #|thm INTERIOR_UNIQUE = |- ∀ s t : cart(real, '?1) -> bool, SUBSET t s ∧ open t ∧ (∀ t' : cart(real, '?1) -> bool, SUBSET t' s ∧ open t' ==> SUBSET t' t) ==> interior s = t
  #|thm IN_INTERIOR = |- ∀ x : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN x (interior s) <=> (∃ e : real, real_lt (real_of_num 0) e ∧ SUBSET (ball (x, e)) s)
  #|thm OPEN_SUBSET_INTERIOR = |- ∀ s t : cart(real, '?1) -> bool, open s ==> (SUBSET s (interior t) <=> SUBSET s t)
  #|thm INTERIOR_INTER = |- ∀ s t : cart(real, '?1) -> bool, interior (INTER s t) = INTER (interior s) (interior t)
  #|thm `INTERIOR_FINITE_INTERS#v1` = |- ∀ s : (cart(real, '?1) -> bool) -> bool, FINITE s ==> interior (INTERS s) = INTERS (IMAGE interior['?1] s)
  #|thm INTERIOR_FINITE_INTERS = |- ∀ s : (cart(real, '?1) -> bool) -> bool, FINITE s ==> interior (INTERS s) = INTERS (IMAGE interior['?1] s)
  #|thm INTERIOR_INTERS_SUBSET = |- ∀ f : (cart(real, '?1) -> bool) -> bool, SUBSET (interior (INTERS f)) (INTERS (IMAGE interior['?1] f))
  #|thm UNION_INTERIOR_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (UNION (interior s) (interior t)) (interior (UNION s t))
  #|thm INTERIOR_EQ_EMPTY = |- ∀ s : cart(real, '?1) -> bool, interior s = EMPTY[cart(real, '?1)] <=> (∀ t : cart(real, '?1) -> bool, open t ∧ SUBSET t s ==> t = EMPTY[cart(real, '?1)])
  #|thm INTERIOR_EQ_EMPTY_ALT = |- ∀ s : cart(real, '?1) -> bool, interior s = EMPTY[cart(real, '?1)] <=> (∀ t : cart(real, '?1) -> bool, open t ∧ ¬(t = EMPTY[cart(real, '?1)]) ==> ¬(DIFF t s = EMPTY[cart(real, '?1)]))
  #|thm INTERIOR_UNIONS_OPEN_SUBSETS = |- ∀ s : cart(real, '?1) -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1) -> bool, ∃ t : cart(real, '?1) -> bool, SETSPEC `GEN%PVAR%1` (open t ∧ SUBSET t s) t)) = interior s
  #|thm closure_DEF = |- closure['?1] = Closure euclidean['?1]
  #|thm closure = |- ∀ s : cart(real, '?1) -> bool, closure s = UNION s (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x : cart(real, '?1), SETSPEC `GEN%PVAR%1` (limit_point_of x s) x))
  #|thm CLOSURE_INTERIOR = |- ∀ s : cart(real, '?1) -> bool, closure s = DIFF UNIV[cart(real, '?1)] (interior (DIFF UNIV[cart(real, '?1)] s))
  #|thm INTERIOR_CLOSURE = |- ∀ s : cart(real, '?1) -> bool, interior s = DIFF UNIV[cart(real, '?1)] (closure (DIFF UNIV[cart(real, '?1)] s))
  #|thm CLOSED_CLOSURE = |- ∀ s : cart(real, '?1) -> bool, closed (closure s)
  #|thm CLOSURE_SUBSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET s (closure s)
  #|thm SUBSET_CLOSURE = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ==> SUBSET (closure s) (closure t)
  #|thm CLOSURE_HULL = |- ∀ s : cart(real, '?1) -> bool, closure s = hull closed['?1] s
  #|thm CLOSURE_EQ = |- ∀ s : cart(real, '?1) -> bool, closure s = s <=> closed s
  #|thm CLOSURE_CLOSED = |- ∀ s : cart(real, '?1) -> bool, closed s ==> closure s = s
  #|thm CLOSURE_CLOSURE = |- ∀ s : cart(real, '?1) -> bool, closure (closure s) = closure s
  #|thm CLOSURE_UNION = |- ∀ s t : cart(real, '?1) -> bool, closure (UNION s t) = UNION (closure s) (closure t)
  #|thm CLOSURE_INTER_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (closure (INTER s t)) (INTER (closure s) (closure t))
  #|thm CLOSURE_INTERS_SUBSET = |- ∀ f : (cart(real, '?1) -> bool) -> bool, SUBSET (closure (INTERS f)) (INTERS (IMAGE closure['?1] f))
  #|thm CLOSURE_MINIMAL = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ∧ closed t ==> SUBSET (closure s) t
  #|thm CLOSURE_MINIMAL_EQ = |- ∀ s t : cart(real, '?1) -> bool, closed t ==> (SUBSET (closure s) t <=> SUBSET s t)
  #|thm CLOSURE_UNIQUE = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ∧ closed t ∧ (∀ t' : cart(real, '?1) -> bool, SUBSET s t' ∧ closed t' ==> SUBSET t t') ==> closure s = t
  #|thm CLOSURE_EMPTY = |- closure EMPTY[cart(real, '?1)] = EMPTY[cart(real, '?1)]
  #|thm CLOSURE_UNIV = |- closure UNIV[cart(real, '?1)] = UNIV[cart(real, '?1)]
  #|thm CLOSURE_UNIONS = |- ∀ f : (cart(real, '?1) -> bool) -> bool, FINITE f ==> closure (UNIONS f) = UNIONS (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1) -> bool, ∃ s : cart(real, '?1) -> bool, SETSPEC `GEN%PVAR%1` (IN s f) (closure s)))
  #|thm CLOSURE_EQ_EMPTY = |- ∀ s : cart(real, '?1) -> bool, closure s = EMPTY[cart(real, '?1)] <=> s = EMPTY[cart(real, '?1)]
  #|thm CLOSURE_SUBSET_EQ = |- ∀ s : cart(real, '?1) -> bool, SUBSET (closure s) s <=> closed s
  #|thm OPEN_INTER_CLOSURE_EQ_EMPTY = |- ∀ s t : cart(real, '?1) -> bool, open s ==> (INTER s (closure t) = EMPTY[cart(real, '?1)] <=> INTER s t = EMPTY[cart(real, '?1)])
  #|thm OPEN_INTER_CLOSURE_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, open s ==> SUBSET (INTER s (closure t)) (closure (INTER s t))
  #|thm CLOSURE_OPEN_INTER_SUPERSET = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ SUBSET s (closure t) ==> closure (INTER s t) = closure s
  #|thm CLOSURE_COMPLEMENT = |- ∀ s : cart(real, '?1) -> bool, closure (DIFF UNIV[cart(real, '?1)] s) = DIFF UNIV[cart(real, '?1)] (interior s)
  #|thm INTERIOR_COMPLEMENT = |- ∀ s : cart(real, '?1) -> bool, interior (DIFF UNIV[cart(real, '?1)] s) = DIFF UNIV[cart(real, '?1)] (closure s)
  #|thm CONNECTED_INTERMEDIATE_CLOSURE = |- ∀ s t : cart(real, '?1) -> bool, connected s ∧ SUBSET s t ∧ SUBSET t (closure s) ==> connected t
  #|thm CONNECTED_CLOSURE = |- ∀ s : cart(real, '?1) -> bool, connected s ==> connected (closure s)
  #|thm CONNECTED_UNION_STRONG = |- ∀ s t : cart(real, '?1) -> bool, connected s ∧ connected t ∧ ¬(INTER (closure s) t = EMPTY[cart(real, '?1)]) ==> connected (UNION s t)
  #|thm INTERIOR_DIFF = |- ∀ s t : cart(real, '?1) -> bool, interior (DIFF s t) = DIFF (interior s) (closure t)
  #|thm CLOSED_IN_LIMPT = |- ∀ s t : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] t) s <=> SUBSET s t ∧ (∀ x : cart(real, '?1), limit_point_of x s ∧ IN x t ==> IN x s)
  #|thm CLOSED_IN_INTER_CLOSURE = |- ∀ s t : cart(real, '?1) -> bool, closed_in (subtopology euclidean['?1] s) t <=> INTER s (closure t) = t
  #|thm INTERIOR_CLOSURE_IDEMP = |- ∀ s : cart(real, '?1) -> bool, interior (closure (interior (closure s))) = interior (closure s)
  #|thm CLOSURE_INTERIOR_IDEMP = |- ∀ s : cart(real, '?1) -> bool, closure (interior (closure (interior s))) = closure (interior s)
  #|thm INTERIOR_CLOSED_UNION_EMPTY_INTERIOR = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ interior t = EMPTY[cart(real, '?1)] ==> interior (UNION s t) = interior s
  #|thm INTERIOR_UNION_EQ_EMPTY = |- ∀ s t : cart(real, '?1) -> bool, closed s ∨ closed t ==> (interior (UNION s t) = EMPTY[cart(real, '?1)] <=> interior s = EMPTY[cart(real, '?1)] ∧ interior t = EMPTY[cart(real, '?1)])
  #|thm NOWHERE_DENSE_UNION = |- ∀ s t : cart(real, '?1) -> bool, interior (closure (UNION s t)) = EMPTY[cart(real, '?1)] <=> interior (closure s) = EMPTY[cart(real, '?1)] ∧ interior (closure t) = EMPTY[cart(real, '?1)]
  #|thm NOWHERE_DENSE = |- ∀ s : cart(real, '?1) -> bool, interior (closure s) = EMPTY[cart(real, '?1)] <=> (∀ t : cart(real, '?1) -> bool, open t ∧ ¬(t = EMPTY[cart(real, '?1)]) ==> (∃ u : cart(real, '?1) -> bool, open u ∧ ¬(u = EMPTY[cart(real, '?1)]) ∧ SUBSET u t ∧ INTER u s = EMPTY[cart(real, '?1)]))
  #|thm INTERIOR_CLOSURE_INTER_OPEN = |- ∀ s t : cart(real, '?1) -> bool, open s ∧ open t ==> interior (closure (INTER s t)) = INTER (interior (closure s)) (interior (closure t))
  #|thm CLOSURE_INTERIOR_UNION_CLOSED = |- ∀ s t : cart(real, '?1) -> bool, closed s ∧ closed t ==> closure (interior (UNION s t)) = UNION (closure (interior s)) (closure (interior t))
  #|thm REGULAR_OPEN_INTER = |- ∀ s t : cart(real, '?1) -> bool, interior (closure s) = s ∧ interior (closure t) = t ==> interior (closure (INTER s t)) = INTER s t
  #|thm REGULAR_CLOSED_UNION = |- ∀ s t : cart(real, '?1) -> bool, closure (interior s) = s ∧ closure (interior t) = t ==> closure (interior (UNION s t)) = UNION s t
  #|thm DIFF_CLOSURE_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (DIFF (closure s) (closure t)) (closure (DIFF s t))
  #|thm frontier_DEF = |- frontier['?1] = Frontier euclidean['?1]
  #|thm frontier = |- ∀ s : cart(real, '?1) -> bool, frontier s = DIFF (closure s) (interior s)
  #|thm FRONTIER_CLOSED = |- ∀ s : cart(real, '?1) -> bool, closed (frontier s)
  #|thm FRONTIER_CLOSURES = |- ∀ s : cart(real, '?1) -> bool, frontier s = INTER (closure s) (closure (DIFF UNIV[cart(real, '?1)] s))
  #|thm FRONTIER_STRADDLE = |- ∀ a : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN a (frontier s) <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ x : cart(real, '?1), IN x s ∧ real_lt (distance (a, x)) e) ∧ (∃ x : cart(real, '?1), ¬IN x s ∧ real_lt (distance (a, x)) e))
  #|thm FRONTIER_SUBSET_CLOSED = |- ∀ s : cart(real, '?1) -> bool, closed s ==> SUBSET (frontier s) s
  #|thm FRONTIER_EMPTY = |- frontier EMPTY[cart(real, '?1)] = EMPTY[cart(real, '?1)]
  #|thm FRONTIER_UNIV = |- frontier UNIV[cart(real, '?1)] = EMPTY[cart(real, '?1)]
  #|thm FRONTIER_SUBSET_EQ = |- ∀ s : cart(real, '?1) -> bool, SUBSET (frontier s) s <=> closed s
  #|thm FRONTIER_COMPLEMENT = |- ∀ s : cart(real, '?1) -> bool, frontier (DIFF UNIV[cart(real, '?1)] s) = frontier s
  #|thm FRONTIER_DISJOINT_EQ = |- ∀ s : cart(real, '?1) -> bool, INTER (frontier s) s = EMPTY[cart(real, '?1)] <=> open s
  #|thm FRONTIER_INTER_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (frontier (INTER s t)) (UNION (frontier s) (frontier t))
  #|thm FRONTIER_UNION_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (frontier (UNION s t)) (UNION (frontier s) (frontier t))
  #|thm FRONTIER_INTERIORS = [s : cart(real, '?1) -> bool] |- frontier s = DIFF (DIFF UNIV[cart(real, '?1)] (interior s)) (interior (DIFF UNIV[cart(real, '?1)] s))
  #|thm FRONTIER_FRONTIER_SUBSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET (frontier (frontier s)) (frontier s)
  #|thm INTERIOR_FRONTIER = |- ∀ s : cart(real, '?1) -> bool, interior (frontier s) = DIFF (interior (closure s)) (closure (interior s))
  #|thm INTERIOR_FRONTIER_EMPTY = |- ∀ s : cart(real, '?1) -> bool, open s ∨ closed s ==> interior (frontier s) = EMPTY[cart(real, '?1)]
  #|thm UNION_FRONTIER = |- ∀ s t : cart(real, '?1) -> bool, UNION (frontier s) (frontier t) = UNION (frontier (UNION s t)) (UNION (frontier (INTER s t)) (INTER (frontier s) (frontier t)))
  #|thm CONNECTED_INTER_FRONTIER = |- ∀ s t : cart(real, '?1) -> bool, connected s ∧ ¬(INTER s t = EMPTY[cart(real, '?1)]) ∧ ¬(DIFF s t = EMPTY[cart(real, '?1)]) ==> ¬(INTER s (frontier t) = EMPTY[cart(real, '?1)])
  #|thm INTERIOR_CLOSED_EQ_EMPTY_AS_FRONTIER = |- ∀ s : cart(real, '?1) -> bool, closed s ∧ interior s = EMPTY[cart(real, '?1)] <=> (∃ t : cart(real, '?1) -> bool, open t ∧ s = frontier t)
  #|thm FRONTIER_UNION = |- ∀ s t : cart(real, '?1) -> bool, INTER (closure s) (closure t) = EMPTY[cart(real, '?1)] ==> frontier (UNION s t) = UNION (frontier s) (frontier t)
  #|thm CLOSURE_UNION_FRONTIER = |- ∀ s : cart(real, '?1) -> bool, closure s = UNION s (frontier s)
  #|thm FRONTIER_INTERIOR_SUBSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET (frontier (interior s)) (frontier s)
  #|thm FRONTIER_CLOSURE_SUBSET = |- ∀ s : cart(real, '?1) -> bool, SUBSET (frontier (closure s)) (frontier s)
  #|thm SET_DIFF_FRONTIER = |- ∀ s : cart(real, '?1) -> bool, DIFF s (frontier s) = interior s
  #|thm FRONTIER_INTER_SUBSET_INTER = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (frontier (INTER s t)) (UNION (INTER (closure s) (frontier t)) (INTER (frontier s) (closure t)))
  #|
  #|state pair_def NOTIN
  #|state pair_def istopology
  #|state pair_def UnderlyingSpace
  #|state pair_def OpenSets
  #|state pair_def OpenIn
  #|state pair_def topspace
  #|state pair_def closed_in
  #|state pair_def subtopology
  #|state pair_def Connected_DEF
  #|state pair_def LimitPointOf
  #|state pair_def Interior_DEF
  #|state pair_def Closure_DEF
  #|state pair_def Frontier_DEF
  #|state pair_def open_def
  #|state pair_def closed
  #|state pair_def euclidean
  #|state pair_def ball
  #|state pair_def cball
  #|state pair_def connected_DEF
  #|state pair_def limit_point_of_DEF
  #|state pair_def interior_DEF
  #|state pair_def closure_DEF
  #|state pair_def frontier_DEF
  #|state tydef ("topology", "mk_topology", "dest_topology") topology_tybij_th topology_tybij

///|
fn init {
  @theory.register_interface("RichterHilbertAxiomGeometry/Topology", theory_interface)
}
