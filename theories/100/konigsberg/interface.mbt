// Checked-in human-readable theory interface for 100/konigsberg.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/konigsberg`.

///|
pub let theory_interface : String =
  #|theory "100/konigsberg"
  #|
  #|const edges : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)) -> 'E -> bool
  #|const vertices : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)) -> 'V -> bool
  #|const termini : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)) -> 'E -> 'V -> bool
  #|const graph : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> bool
  #|const connects : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> '?1 -> prod('?2, '?2) -> bool
  #|const delete_edge : '?1 -> prod('?1 -> bool, prod('?2, '?3)) -> prod('?1 -> bool, prod('?2, '?3))
  #|const locally_finite : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> bool
  #|const localdegree : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> '?2 -> '?1 -> num
  #|const degree : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> '?2 -> num
  #|const eulerian : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> list('?1) -> prod('?2, '?2) -> bool
  #|
  #|def edges['E, 'V] = (λ _v1 : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)), FST _v1)
  #|def vertices['E, 'V] = (λ _v1 : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)), FST (SND _v1))
  #|def termini['E, 'V] = (λ _v1 : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)), SND (SND _v1))
  #|def graph['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ e : '?1, IN e (edges _v1) ==> (∃ a b : '?2, IN a (vertices _v1) ∧ IN b (vertices _v1) ∧ termini _v1 e = INSERT a (INSERT b EMPTY['?2])))
  #|def connects['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), λ _v2 : '?1, λ _v3 : prod('?2, '?2), termini _v1 _v2 = INSERT (FST _v3) (INSERT (SND _v3) EMPTY['?2]))
  #|def delete_edge['?1, '?2, '?3] = (λ _v1 : '?1, λ _v2 : prod('?1 -> bool, prod('?2, '?3)), (DELETE (FST _v2) _v1, FST (SND _v2), SND (SND _v2)))
  #|def locally_finite['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ v : '?2, IN v (vertices _v1) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ e : '?1, SETSPEC `GEN%PVAR%1` (IN e (edges _v1) ∧ IN v (termini _v1 e)) e)))
  #|def localdegree['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), λ _v2 : '?2, λ _v3 : '?1, COND (termini _v1 _v3 = INSERT _v2 EMPTY['?2]) 2 (COND (IN _v2 (termini _v1 _v3)) 1 0))
  #|def degree['?1, '?2] = (λ _v1 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), λ _v2 : '?2, nsum (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ e : '?1, SETSPEC `GEN%PVAR%1` (IN e (edges _v1) ∧ IN _v2 (termini _v1 e)) e)) (localdegree _v1 _v2))
  #|def eulerian['?1, '?2] = (λ a0 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), λ a1 : list('?1), λ a2 : prod('?2, '?2), ∀ eulerian' : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> list('?1) -> prod('?2, '?2) -> bool, (∀ a0 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a1 : list('?1), ∀ a2 : prod('?2, '?2), (∃ a : '?2, a1 = NIL['?1] ∧ a2 = (a, a) ∧ IN a (vertices a0) ∧ edges a0 = EMPTY['?1]) ∨ (∃ a b c : '?2, ∃ e : '?1, ∃ es : list('?1), a1 = CONS e es ∧ a2 = (a, c) ∧ IN e (edges a0) ∧ connects a0 e (a, b) ∧ eulerian' (delete_edge e a0) es (b, c)) ==> eulerian' a0 a1 a2) ==> eulerian' a0 a1 a2)
  #|
  #|thm edges = |- ∀ V : 'V -> bool, ∀ Ter : 'E -> 'V -> bool, ∀ E : 'E -> bool, edges (E, V, Ter) = E
  #|thm vertices = |- ∀ E : 'E -> bool, ∀ Ter : 'E -> 'V -> bool, ∀ V : 'V -> bool, vertices (E, V, Ter) = V
  #|thm termini = |- ∀ E : 'E -> bool, ∀ V : 'V -> bool, ∀ Ter : 'E -> 'V -> bool, termini (E, V, Ter) = Ter
  #|thm graph = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), graph G <=> (∀ e : '?1, IN e (edges G) ==> (∃ a b : '?2, IN a (vertices G) ∧ IN b (vertices G) ∧ termini G e = INSERT a (INSERT b EMPTY['?2])))
  #|thm TERMINI_IN_VERTICES = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ e : '?1, ∀ v : '?2, graph G ∧ IN e (edges G) ∧ IN v (termini G e) ==> IN v (vertices G)
  #|thm connects = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ e : '?1, ∀ a b : '?2, connects G e (a, b) <=> termini G e = INSERT a (INSERT b EMPTY['?2])
  #|thm delete_edge = |- ∀ E : '?1 -> bool, ∀ e : '?1, ∀ V : '?2, ∀ Ter : '?3, delete_edge e (E, V, Ter) = (DELETE E e, V, Ter)
  #|thm DELETE_EDGE_CLAUSES = [e : '?1] |- (∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), edges (delete_edge e G) = DELETE (edges G) e) ∧ (∀ G : prod('?1 -> bool, prod('?3 -> bool, '?1 -> '?3 -> bool)), vertices (delete_edge e G) = vertices G) ∧ (∀ G : prod('?1 -> bool, prod('?4 -> bool, '?1 -> '?4 -> bool)), termini (delete_edge e G) = termini G)
  #|thm GRAPH_DELETE_EDGE = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ e : '?1, graph G ==> graph (delete_edge e G)
  #|thm locally_finite = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), locally_finite G <=> (∀ v : '?2, IN v (vertices G) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ e : '?1, SETSPEC `GEN%PVAR%1` (IN e (edges G) ∧ IN v (termini G e)) e)))
  #|thm localdegree = |- ∀ v : '?1, ∀ G : prod('?2 -> bool, prod('?1 -> bool, '?2 -> '?1 -> bool)), ∀ e : '?2, localdegree G v e = COND (termini G e = INSERT v EMPTY['?1]) 2 (COND (IN v (termini G e)) 1 0)
  #|thm degree = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ v : '?2, degree G v = nsum (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ e : '?1, SETSPEC `GEN%PVAR%1` (IN e (edges G) ∧ IN v (termini G e)) e)) (localdegree G v)
  #|thm DEGREE_DELETE_EDGE = |- ∀ G : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)), ∀ e : 'E, ∀ v : 'V, graph G ∧ locally_finite G ∧ IN e (edges G) ==> degree G v = COND (termini G e = INSERT v EMPTY['V]) (degree (delete_edge e G) v + 2) (COND (IN v (termini G e)) (degree (delete_edge e G) v + 1) (degree (delete_edge e G) v))
  #|thm eulerian_RULES = |- (∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a : '?2, IN a (vertices G) ∧ edges G = EMPTY['?1] ==> eulerian G NIL['?1] (a, a)) ∧ (∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a b c : '?2, ∀ e : '?1, ∀ es : list('?1), IN e (edges G) ∧ connects G e (a, b) ∧ eulerian (delete_edge e G) es (b, c) ==> eulerian G (CONS e es) (a, c))
  #|thm eulerian_INDUCT = |- ∀ eulerian' : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)) -> list('?1) -> prod('?2, '?2) -> bool, (∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a : '?2, IN a (vertices G) ∧ edges G = EMPTY['?1] ==> eulerian' G NIL['?1] (a, a)) ∧ (∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a b c : '?2, ∀ e : '?1, ∀ es : list('?1), IN e (edges G) ∧ connects G e (a, b) ∧ eulerian' (delete_edge e G) es (b, c) ==> eulerian' G (CONS e es) (a, c)) ==> (∀ a0 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a1 : list('?1), ∀ a2 : prod('?2, '?2), eulerian a0 a1 a2 ==> eulerian' a0 a1 a2)
  #|thm eulerian_CASES = |- ∀ a0 : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ a1 : list('?1), ∀ a2 : prod('?2, '?2), eulerian a0 a1 a2 <=> (∃ a : '?2, a1 = NIL['?1] ∧ a2 = (a, a) ∧ IN a (vertices a0) ∧ edges a0 = EMPTY['?1]) ∨ (∃ a b c : '?2, ∃ e : '?1, ∃ es : list('?1), a1 = CONS e es ∧ a2 = (a, c) ∧ IN e (edges a0) ∧ connects a0 e (a, b) ∧ eulerian (delete_edge e a0) es (b, c))
  #|thm EULERIAN_FINITE = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ es : list('?1), ∀ ab : prod('?2, '?2), eulerian G es ab ==> FINITE (edges G)
  #|thm EULERIAN_ODD_LEMMA = |- ∀ G : prod('E -> bool, prod('V -> bool, 'E -> 'V -> bool)), ∀ es : list('E), ∀ ab : prod('V, 'V), eulerian G es ab ==> graph G ==> FINITE (edges G) ∧ (∀ v : 'V, IN v (vertices G) ==> (ODD (degree G v) <=> ¬(FST ab = SND ab) ∧ (v = FST ab ∨ v = SND ab)))
  #|thm EULERIAN_ODD = |- ∀ G : prod('?1 -> bool, prod('?2 -> bool, '?1 -> '?2 -> bool)), ∀ es : list('?1), ∀ a b : '?2, graph G ∧ eulerian G es (a, b) ==> (∀ v : '?2, IN v (vertices G) ==> (ODD (degree G v) <=> ¬(a = b) ∧ (v = a ∨ v = b)))
  #|thm KOENIGSBERG = |- ∀ G : prod(num -> bool, prod(num -> bool, num -> num -> bool)), vertices G = INSERT 0 (INSERT 1 (INSERT 2 (INSERT 3 EMPTY[num]))) ∧ edges G = INSERT 10 (INSERT 20 (INSERT 30 (INSERT 40 (INSERT 50 (INSERT 60 (INSERT 70 EMPTY[num])))))) ∧ termini G 10 = INSERT 0 (INSERT 1 EMPTY[num]) ∧ termini G 20 = INSERT 0 (INSERT 2 EMPTY[num]) ∧ termini G 30 = INSERT 0 (INSERT 3 EMPTY[num]) ∧ termini G 40 = INSERT 1 (INSERT 2 EMPTY[num]) ∧ termini G 50 = INSERT 1 (INSERT 2 EMPTY[num]) ∧ termini G 60 = INSERT 2 (INSERT 3 EMPTY[num]) ∧ termini G 70 = INSERT 2 (INSERT 3 EMPTY[num]) ==> ¬(∃ es : list(num), ∃ a b : num, eulerian G es (a, b))
  #|
  #|state pair_def edges
  #|state pair_def vertices
  #|state pair_def termini
  #|state pair_def graph
  #|state pair_def connects
  #|state pair_def delete_edge
  #|state pair_def locally_finite
  #|state pair_def localdegree
  #|state pair_def degree
  #|state ind_def eulerian_RULES eulerian_INDUCT eulerian_CASES

///|
fn init {
  @theory.register_interface("100/konigsberg", theory_interface)
}
