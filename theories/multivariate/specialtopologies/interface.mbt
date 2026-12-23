// Checked-in human-readable theory interface for Multivariate/specialtopologies.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/specialtopologies`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/specialtopologies"
  #|
  #|const indiscrete_topology : ('A -> bool) -> topology('A)
  #|const cofinite_topology : ('A -> bool) -> topology('A)
  #|const cocountable_topology : ('A -> bool) -> topology('A)
  #|
  #|def indiscrete_topology['A] = (λ _v1 : 'A -> bool, topology (INSERT EMPTY['A] (INSERT _v1 EMPTY['A -> bool])))
  #|def cofinite_topology['A] = (λ _v1 : 'A -> bool, topology (INSERT EMPTY['A] (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s _v1 ∧ FINITE (DIFF _v1 s)) s))))
  #|def cocountable_topology['A] = (λ _v1 : 'A -> bool, topology (INSERT EMPTY['A] (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s _v1 ∧ COUNTABLE (DIFF _v1 s)) s))))
  #|
  #|thm indiscrete_topology = |- ∀ u : 'A -> bool, indiscrete_topology u = topology (INSERT EMPTY['A] (INSERT u EMPTY['A -> bool]))
  #|thm OPEN_IN_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, open_in (indiscrete_topology u) s <=> s = EMPTY['A] ∨ s = u
  #|thm TOPSPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, topspace (indiscrete_topology u) = u
  #|thm CLOSED_IN_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, closed_in (indiscrete_topology u) s <=> s = EMPTY['A] ∨ s = u
  #|thm SUBTOPOLOGY_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, subtopology (indiscrete_topology u) s = indiscrete_topology (INTER u s)
  #|thm COMPACT_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, compact_space (indiscrete_topology u)
  #|thm COMPACT_IN_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, compact_in (indiscrete_topology u) s <=> SUBSET s u
  #|thm LOCALLY_COMPACT_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, locally_compact_space (indiscrete_topology u)
  #|thm COMPLETELY_REGULAR_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, completely_regular_space (indiscrete_topology u)
  #|thm REGULAR_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, regular_space (indiscrete_topology u)
  #|thm T1_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, t1_space (indiscrete_topology u) <=> (∃ a : 'A, SUBSET u (INSERT a EMPTY['A]))
  #|thm T0_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, t0_space (indiscrete_topology u) <=> (∃ a : 'A, SUBSET u (INSERT a EMPTY['A]))
  #|thm HAUSDORFF_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, hausdorff_space (indiscrete_topology u) <=> (∃ a : 'A, SUBSET u (INSERT a EMPTY['A]))
  #|thm NORMAL_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, normal_space (indiscrete_topology u)
  #|thm DERIVED_SET_OF_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, derived_set_of (indiscrete_topology u) s = COND (∃ a : 'A, SUBSET (INTER u s) (INSERT a EMPTY['A])) (COND (DISJOINT u s) EMPTY['A] (DIFF u s)) u
  #|thm DERIVED_SET_OF_TOPSPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, derived_set_of (indiscrete_topology u) u = COND (∃ a : 'A, SUBSET u (INSERT a EMPTY['A])) EMPTY['A] u
  #|thm PERFECT_SET_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, derived_set_of (indiscrete_topology u) s = s <=> s = EMPTY['A] ∨ s = u ∧ ¬(∃ a : 'A, SUBSET u (INSERT a EMPTY['A]))
  #|thm CONTINUOUS_MAP_INTO_INDISCRETE_TOPOLOGY = |- ∀ f : 'A -> 'B, ∀ top : topology('A), ∀ u : 'B -> bool, continuous_map (top, indiscrete_topology u) f <=> SUBSET (IMAGE f (topspace top)) u
  #|thm CONTINUOUS_MAP_FROM_INDISCRETE_TOPOLOGY = |- ∀ top : topology('B), ∀ u : 'A -> bool, ∀ f : 'A -> 'B, t1_space top ==> (continuous_map (indiscrete_topology u, top) f <=> u = EMPTY['A] ∨ (∃ a : 'B, IN a (topspace top) ∧ (∀ x : 'A, IN x u ==> f x = a)))
  #|thm PATH_CONNECTED_SPACE_INDISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, path_connected_space (indiscrete_topology u)
  #|thm PATH_CONNECTED_IN_INDISCRETE_TOPOLOGY = |- ∀ u s : 'A -> bool, path_connected_in (indiscrete_topology u) s <=> SUBSET s u
  #|thm NEIGHBOURHOOD_BASE_OF_INDISCRETE_TOPOLOGY = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, neighbourhood_base_of P (indiscrete_topology u) <=> u = EMPTY['A] ∨ P u
  #|thm cofinite_topology = |- ∀ u : 'A -> bool, cofinite_topology u = topology (INSERT EMPTY['A] (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s u ∧ FINITE (DIFF u s)) s)))
  #|thm OPEN_IN_COFINITE_TOPOLOGY = |- ∀ u s : 'A -> bool, open_in (cofinite_topology u) s <=> s = EMPTY['A] ∨ SUBSET s u ∧ FINITE (DIFF u s)
  #|thm TOPSPACE_COFINITE_TOPOLOGY = |- ∀ u : 'A -> bool, topspace (cofinite_topology u) = u
  #|thm CLOSED_IN_COFINITE_TOPOLOGY = |- ∀ u s : 'A -> bool, closed_in (cofinite_topology u) s <=> s = u ∨ SUBSET s u ∧ FINITE s
  #|thm T1_SPACE_COFINITE_TOPOLOGY = |- ∀ u : 'A -> bool, t1_space (cofinite_topology u)
  #|thm T1_SPACE_COFINITE_TOPOLOGY_MINIMAL = |- ∀ top : topology('A), ∀ s : 'A -> bool, t1_space top ∧ closed_in (cofinite_topology (topspace top)) s ==> closed_in top s
  #|thm COFINITE_EQ_DISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, FINITE u ==> cofinite_topology u = discrete_topology u
  #|thm CONNECTED_IN_COFINITE_TOPOLOGY = |- ∀ u s : 'A -> bool, INFINITE s ∧ SUBSET s u ==> connected_in (cofinite_topology u) s
  #|thm CONNECTED_SPACE_COFINITE_TOPOLOGY = |- ∀ u : 'A -> bool, connected_space (cofinite_topology u) <=> (∃ a : 'A, SUBSET u (INSERT a EMPTY['A])) ∨ INFINITE u
  #|thm COMPACT_IN_COFINITE_TOPOLOGY = |- ∀ u s : 'A -> bool, compact_in (cofinite_topology u) s <=> SUBSET s u
  #|thm COMPACT_SPACE_COFINITE_TOPOLOGY = |- ∀ u : 'A -> bool, compact_space (cofinite_topology u)
  #|thm HAUSDORFF_SPACE_SUBTOPOLOGY_COFINITE_TOPOLOGY = |- ∀ u s : 'A -> bool, hausdorff_space (subtopology (cofinite_topology u) s) <=> FINITE (INTER u s)
  #|thm HAUSDORFF_SPACE_COFINITE_TOPOLOGY = |- ∀ u : 'A -> bool, hausdorff_space (cofinite_topology u) <=> FINITE u
  #|thm cocountable_topology = |- ∀ u : 'A -> bool, cocountable_topology u = topology (INSERT EMPTY['A] (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s u ∧ COUNTABLE (DIFF u s)) s)))
  #|thm OPEN_IN_COCOUNTABLE_TOPOLOGY = |- ∀ u s : 'A -> bool, open_in (cocountable_topology u) s <=> s = EMPTY['A] ∨ SUBSET s u ∧ COUNTABLE (DIFF u s)
  #|thm TOPSPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, topspace (cocountable_topology u) = u
  #|thm CLOSED_IN_COCOUNTABLE_TOPOLOGY = |- ∀ u s : 'A -> bool, closed_in (cocountable_topology u) s <=> s = u ∨ SUBSET s u ∧ COUNTABLE s
  #|thm T1_SPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, t1_space (cocountable_topology u)
  #|thm COCOUNTABLE_EQ_DISCRETE_TOPOLOGY = |- ∀ u : 'A -> bool, COUNTABLE u ==> cocountable_topology u = discrete_topology u
  #|thm CONNECTED_IN_COCOUNTABLE_TOPOLOGY = |- ∀ u s : 'A -> bool, ¬COUNTABLE s ∧ SUBSET s u ==> connected_in (cocountable_topology u) s
  #|thm CONNECTED_SPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, connected_space (cocountable_topology u) <=> (∃ a : 'A, SUBSET u (INSERT a EMPTY['A])) ∨ ¬COUNTABLE u
  #|thm COMPACT_IN_COCOUNTABLE_TOPOLOGY = |- ∀ u s : 'A -> bool, compact_in (cocountable_topology u) s <=> SUBSET s u ∧ FINITE s
  #|thm COMPACT_SPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, compact_space (cocountable_topology u) <=> FINITE u
  #|thm HAUSDORFF_SPACE_SUBTOPOLOGY_COCOUNTABLE_TOPOLOGY = |- ∀ u s : 'A -> bool, hausdorff_space (subtopology (cocountable_topology u) s) <=> COUNTABLE (INTER u s)
  #|thm HAUSDORFF_SPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, hausdorff_space (cocountable_topology u) <=> COUNTABLE u
  #|thm KC_SPACE_COCOUNTABLE_TOPOLOGY = |- ∀ u : 'A -> bool, kc_space (cocountable_topology u)
  #|
  #|state pair_def indiscrete_topology
  #|state pair_def cofinite_topology
  #|state pair_def cocountable_topology

///|
fn init {
  @theory.register_interface("Multivariate/specialtopologies", theory_interface)
}
