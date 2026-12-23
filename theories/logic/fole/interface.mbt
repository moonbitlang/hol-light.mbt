// Checked-in human-readable theory interface for Logic/fole.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/fole`.

///|
pub let theory_interface : String =
  #|theory "Logic/fole"
  #|
  #|const `===` : term -> term -> form
  #|const uclose : form -> form
  #|const normal : (prod(num, num) -> bool) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> bool
  #|const Varpairs : num -> list(prod(term, term))
  #|const Eqaxiom_Func : prod(num, num) -> form
  #|const Eqaxiom_Pred : prod(num, num) -> form
  #|const Eqaxioms : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> form -> bool
  #|const DOWNFROM : num -> list(num)
  #|
  #|def `===` = (λ _v1 _v2 : term, Atom 0 (CONS _v1 (CONS _v2 NIL[term])))
  #|def uclose = (λ _v1 : form, ITLIST `!!` (list_of_set (FV _v1)) _v1)
  #|def normal['?1] = (λ _v1 : prod(num, num) -> bool, λ _v2 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ s t : term, ∀ v : num -> '?1, valuation _v2 v ∧ IN s (terms _v1) ∧ IN t (terms _v1) ==> (holds _v2 v (`===` s t) <=> termval _v2 v s = termval _v2 v t))
  #|def Varpairs = `@` (λ Varpairs : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(prod(term, term)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), Varpairs _v1 0 = NIL[prod(term, term)] ∧ (∀ n : num, Varpairs _v1 (SUC n) = CONS (V (2 * n), V (2 * n + 1)) (Varpairs _v1 n))) (86, 97, 114, 112, 97, 105, 114, 115)
  #|def Eqaxiom_Func = (λ _v1 : prod(num, num), uclose (`-->` (ITLIST `&&` (MAP (GABS (λ f : prod(term, term) -> form, ∀ s t : term, GEQ (f (s, t)) (`===` s t))) (Varpairs (SND _v1))) True) (`===` (Fn (FST _v1) (MAP FST[term, term] (Varpairs (SND _v1)))) (Fn (FST _v1) (MAP SND[term, term] (Varpairs (SND _v1)))))))
  #|def Eqaxiom_Pred = (λ _v1 : prod(num, num), uclose (`-->` (ITLIST `&&` (MAP (GABS (λ f : prod(term, term) -> form, ∀ s t : term, GEQ (f (s, t)) (`===` s t))) (Varpairs (SND _v1))) True) (`<->` (Atom (FST _v1) (MAP FST[term, term] (Varpairs (SND _v1)))) (Atom (FST _v1) (MAP SND[term, term] (Varpairs (SND _v1)))))))
  #|def Eqaxioms = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), UNION (INSERT (`!!` 0 (`===` (V 0) (V 0))) EMPTY[form]) (UNION (INSERT (`!!` 0 (`!!` 1 (`!!` 2 (`-->` (`===` (V 0) (V 1)) (`-->` (`===` (V 2) (V 1)) (`===` (V 0) (V 2))))))) EMPTY[form]) (UNION (GSPEC (λ `GEN%PVAR%1` : form, ∃ fa : prod(num, num), SETSPEC `GEN%PVAR%1` (IN fa (FST _v1)) (Eqaxiom_Func fa))) (GSPEC (λ `GEN%PVAR%2` : form, ∃ pa : prod(num, num), SETSPEC `GEN%PVAR%2` (IN pa (SND _v1)) (Eqaxiom_Pred pa))))))
  #|def DOWNFROM = `@` (λ DOWNFROM : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(num), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), DOWNFROM _v1 0 = NIL[num] ∧ (∀ n : num, DOWNFROM _v1 (SUC n) = CONS n (DOWNFROM _v1 n))) (68, 79, 87, 78, 70, 82, 79, 77)
  #|
  #|thm Equal_DEF = |- ∀ s t : term, `===` s t = Atom 0 (CONS s (CONS t NIL[term]))
  #|thm uclose = |- ∀ p : form, uclose p = ITLIST `!!` (list_of_set (FV p)) p
  #|thm normal = |- ∀ fns : prod(num, num) -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), normal fns M <=> (∀ s t : term, ∀ v : num -> '?1, valuation M v ∧ IN s (terms fns) ∧ IN t (terms fns) ==> (holds M v (`===` s t) <=> termval M v s = termval M v t))
  #|thm Varpairs_DEF = [n : num] |- Varpairs 0 = NIL[prod(term, term)] ∧ Varpairs (SUC n) = CONS (V (2 * n), V (2 * n + 1)) (Varpairs n)
  #|thm Eqaxiom_Func = |- ∀ f n : num, Eqaxiom_Func (f, n) = uclose (`-->` (ITLIST `&&` (MAP (GABS (λ f : prod(term, term) -> form, ∀ s t : term, GEQ (f (s, t)) (`===` s t))) (Varpairs n)) True) (`===` (Fn f (MAP FST[term, term] (Varpairs n))) (Fn f (MAP SND[term, term] (Varpairs n)))))
  #|thm Eqaxiom_Pred = |- ∀ p n : num, Eqaxiom_Pred (p, n) = uclose (`-->` (ITLIST `&&` (MAP (GABS (λ f : prod(term, term) -> form, ∀ s t : term, GEQ (f (s, t)) (`===` s t))) (Varpairs n)) True) (`<->` (Atom p (MAP FST[term, term] (Varpairs n))) (Atom p (MAP SND[term, term] (Varpairs n)))))
  #|thm Eqaxioms_DEF = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), Eqaxioms L = UNION (INSERT (`!!` 0 (`===` (V 0) (V 0))) EMPTY[form]) (UNION (INSERT (`!!` 0 (`!!` 1 (`!!` 2 (`-->` (`===` (V 0) (V 1)) (`-->` (`===` (V 2) (V 1)) (`===` (V 0) (V 2))))))) EMPTY[form]) (UNION (GSPEC (λ `GEN%PVAR%1` : form, ∃ fa : prod(num, num), SETSPEC `GEN%PVAR%1` (IN fa (FST L)) (Eqaxiom_Func fa))) (GSPEC (λ `GEN%PVAR%2` : form, ∃ pa : prod(num, num), SETSPEC `GEN%PVAR%2` (IN pa (SND L)) (Eqaxiom_Pred pa)))))
  #|thm DOWNFROM = [n : num] |- DOWNFROM 0 = NIL[num] ∧ DOWNFROM (SUC n) = CONS n (DOWNFROM n)
  #|thm SATISFIES_UNION = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ s t : form -> bool, satisfies M (UNION s t) <=> satisfies M s ∧ satisfies M t
  #|thm HOLDS_UCLOSE_ALL = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ x : '?1, ∀ p : form, (∀ v : num -> 'A, valuation M v ==> holds M v p) ==> (∀ v : num -> 'A, valuation M v ==> holds M v (uclose p))
  #|thm HOLDS_UCLOSE_ALL_EQ = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ¬(Dom M = EMPTY['A]) ==> (∀ p : form, (∀ v : num -> 'A, valuation M v ==> holds M v (uclose p)) <=> (∀ v : num -> 'A, valuation M v ==> holds M v p))
  #|thm UCLOSE_FV_LEMMA = |- ∀ l : list(num), ∀ p : form, FV (ITLIST `!!` l p) = DIFF (FV p) (set_of_list l)
  #|thm UCLOSE_CLOSED = |- ∀ p : form, FV (uclose p) = EMPTY[num]
  #|thm HOLDS_UCLOSE_ANY = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, ∀ p : form, holds M v (uclose p) ==> ¬(Dom M = EMPTY['A]) ==> (∀ w : num -> 'A, valuation M w ==> holds M w p)
  #|thm SATISFIES_NOT = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), p : form, E : form -> bool] |- ¬(Dom M = EMPTY['A]) ==> (satisfies M E ∧ ¬satisfies M (INSERT p EMPTY[form]) <=> satisfies M (INSERT (Not (uclose p)) E))
  #|thm `FUNCTIONS_FORM_UCLOSE#v1` = [p : form] |- functions_form (uclose p) = functions_form p
  #|thm PREDICATES_FORM_UCLOSE = [p : form] |- predicates_form (uclose p) = predicates_form p
  #|thm HOLDS_ANDS = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- ∀ l : list(form), holds M v (ITLIST `&&` l True) <=> ALL (holds M v) l
  #|thm LENGTH_VARPAIRS = |- ∀ n : num, LENGTH (Varpairs n) = n
  #|thm MAP_FST_VARPAIRS = |- ∀ n : num, MAP FST[term, term] (Varpairs n) = MAP (λ n : num, V (2 * n)) (DOWNFROM n)
  #|thm MAP_SND_VARPAIRS = |- ∀ n : num, MAP SND[term, term] (Varpairs n) = MAP (λ n : num, V (2 * n + 1)) (DOWNFROM n)
  #|thm MULT_DIV_LEMMA = |- (∀ n : num, DIV (2 * n) 2 = n) ∧ (∀ n : num, DIV (2 * n + 1) 2 = n)
  #|thm PAIR_LEMMA = [P : '?1 -> '?2 -> '?3] |- ∀ z : prod('?1, '?2), GABS (λ f : prod('?1, '?2) -> '?3, ∀ x : '?1, ∀ y : '?2, GEQ (f (x, y)) (P x y)) z = P (FST z) (SND z)
  #|thm FORALL_VARPAIRS = [P : prod(term, term) -> bool] |- ∀ n : num, ALL P (Varpairs n) <=> ALL (λ n : num, P (V (2 * n), V (2 * n + 1))) (DOWNFROM n)
  #|thm FORALL2_VARPAIRS = [a : num, M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- ∀ n : num, ALL (λ p : prod(term, term), Pred M a (CONS (termval M v (FST p)) (CONS (termval M v (SND p)) NIL['?1]))) (Varpairs n) <=> ALL2 (λ x y : '?1, Pred M a (CONS x (CONS y NIL['?1]))) (MAP (termval M v) (MAP FST[term, term] (Varpairs n))) (MAP (termval M v) (MAP SND[term, term] (Varpairs n)))
  #|thm FORALL2_FORALL = [P : '?2 -> '?3 -> bool, f : '?1 -> '?2, g : '?1 -> '?3] |- ∀ l : list('?1), ALL2 (λ x : '?2, λ y : '?3, P x y) (MAP f l) (MAP g l) <=> ALL (λ x : '?1, P (f x) (g x)) l
  #|thm FORALL_DOWNFROM = [P : num -> bool] |- ∀ n : num, ALL P (DOWNFROM n) <=> (∀ k : num, k < n ==> P k)
  #|thm MAP_INDEXED = |- ∀ l : list('A), MAP (λ n : num, EL (LENGTH l - 1 - n) l) (DOWNFROM (LENGTH l)) = l
  #|thm RECONSTRUCT_TERMVAL = [l : list('?2)] |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ a : '?1, ∀ f1 f2 : '?2 -> '?1, MAP (termval M (λ n : num, COND (2 * LENGTH l <= n) a (COND (EVEN n) (f1 (EL (LENGTH l - 1 - DIV n 2) l)) (f2 (EL (LENGTH l - 1 - DIV n 2) l))))) (MAP FST[term, term] (Varpairs (LENGTH l))) = MAP f1 l ∧ MAP (termval M (λ n : num, COND (2 * LENGTH l <= n) a (COND (EVEN n) (f1 (EL (LENGTH l - 1 - DIV n 2) l)) (f2 (EL (LENGTH l - 1 - DIV n 2) l))))) (MAP SND[term, term] (Varpairs (LENGTH l))) = MAP f2 l
  #|thm FORALL_TERMS_STRONG = |- ∀ s : form -> bool, ∀ t : term, terms (functions s) t <=> SUBSET (functions_term t) (functions s)
  #|thm FORALL_TERMS_RAW = |- ∀ s : form -> bool, ∀ t : term, terms (functions s) t ==> SUBSET (functions_term t) (functions s)
  #|thm FORALL_TERMS_INDEXED = [s : form -> bool] |- ∀ l : list(term), ∀ n : num, ALL (terms (functions s)) l ∧ n < LENGTH l ==> SUBSET (functions_term (EL n l)) (functions s)
  #|thm NORMAL_THM = [s : form -> bool] |- (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ normal (functions s) M ∧ satisfies M s) <=> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M (UNION s (Eqaxioms (language s))))
  #|thm FUNCTIONS_SUBSET = |- ∀ s t : form -> bool, SUBSET t s ==> SUBSET (functions t) (functions s)
  #|thm INTERPRETATION_MODIFY_LANGUAGE = |- ∀ s s' t : form -> bool, SUBSET t s ∧ (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t) ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s') M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t)
  #|thm INTERPRETATION_RESTRICT_LANGUAGE = |- ∀ s s' t : form -> bool, SUBSET s' s ∧ (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t) ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s') M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t)
  #|thm FUNCTIONS_INSERT = [p : form, s : form -> bool] |- functions (INSERT p s) = UNION (functions_form p) (functions s)
  #|thm FUNCTIONS_UNION = [s : form -> bool, t : form -> bool] |- functions (UNION s t) = UNION (functions s) (functions t)
  #|thm PREDICATES_UNION = [s : form -> bool, t : form -> bool] |- predicates (UNION s t) = UNION (predicates s) (predicates t)
  #|thm FUNCTIONS_FORM_UCLOSE = [p : form] |- functions_form (uclose p) = functions_form p
  #|thm FUNCTIONS_TERM_FNV1 = [p : num, n : num] |- functions_term (Fn p (MAP FST[term, term] (Varpairs n))) = INSERT (p, n) EMPTY[prod(num, num)]
  #|thm FUNCTIONS_FORM_FNV1 = |- ∀ n : num, LIST_UNION (MAP functions_term (MAP FST[term, term] (Varpairs n))) = EMPTY[prod(num, num)]
  #|thm FUNCTIONS_FORM_FNV2 = |- ∀ n : num, LIST_UNION (MAP functions_term (MAP SND[term, term] (Varpairs n))) = EMPTY[prod(num, num)]
  #|thm FUNCTIONS_TERM_FNV2 = [p : num, n : num] |- functions_term (Fn p (MAP SND[term, term] (Varpairs n))) = INSERT (p, n) EMPTY[prod(num, num)]
  #|thm FUNCTIONS_EQCONJ = |- ∀ n : num, functions_form (ITLIST `&&` (MAP (GABS (λ f : prod(term, term) -> form, ∀ s t : term, GEQ (f (s, t)) (Atom 0 (CONS s (CONS t NIL[term]))))) (Varpairs n)) True) = EMPTY[prod(num, num)]
  #|thm FUNCTIONS_EQAXIOM_FUNC = |- ∀ fa : prod(num, num), functions_form (Eqaxiom_Func fa) = INSERT fa EMPTY[prod(num, num)]
  #|thm FUNCTIONS_EQAXIOM_PRED = |- ∀ pa : prod(num, num), functions_form (Eqaxiom_Pred pa) = EMPTY[prod(num, num)]
  #|thm FUNCTIONS_EQAXIOM = [s : form -> bool] |- functions (Eqaxioms (language s)) = functions s
  #|thm INTERPRETATION_EQAXIOMS = [s : form -> bool, M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool))] |- interpretation (language s) M <=> interpretation (language (UNION s (Eqaxioms (language s)))) M
  #|thm TERMS_SUBSET = |- ∀ f1 f2 : prod(num, num) -> bool, SUBSET f1 f2 ==> SUBSET (terms f1) (terms f2)
  #|thm EQAXIOMS_UNION = [s : form -> bool, t : form -> bool] |- Eqaxioms (language (UNION s t)) = UNION (Eqaxioms (language s)) (Eqaxioms (language t))
  #|thm EQAXIOMS_SUBSET = [s : form -> bool, t : form -> bool] |- SUBSET s t ==> SUBSET (Eqaxioms (language s)) (Eqaxioms (language t))
  #|thm IN_EQAXIOMS = [s : form -> bool, p : form] |- IN p (Eqaxioms (language s)) ==> s = EMPTY[form] ∨ (∃ q : form, IN q s ∧ IN p (Eqaxioms (language (INSERT q EMPTY[form]))))
  #|thm COMPACT_LS_NORM_LEMMA1 = [s : form -> bool] |- (∀ t : form -> bool, FINITE t ∧ SUBSET t s ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ normal (functions s) M ∧ satisfies M t)) ==> (∀ t : form -> bool, FINITE t ∧ SUBSET t s ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language t) M ∧ ¬(Dom M = EMPTY['A]) ∧ normal (functions t) M ∧ satisfies M t))
  #|thm COMPACT_LS_NORM_LEMMA2a = [s : form -> bool, t : form -> bool] |- FINITE t ∧ SUBSET t (Eqaxioms (language s)) ==> (∃ s0 : form -> bool, FINITE s0 ∧ SUBSET s0 s ∧ SUBSET t (Eqaxioms (language s0)))
  #|thm COMPACT_LS_NORM_LEMMA2 = [s : form -> bool] |- ∀ t : form -> bool, FINITE t ∧ SUBSET t (UNION s (Eqaxioms (language s))) ==> (∃ u : form -> bool, SUBSET t (UNION u (Eqaxioms (language u))) ∧ FINITE u ∧ SUBSET u s)
  #|thm COMPACT_LS_NORM = [s : form -> bool] |- (∀ t : form -> bool, FINITE t ∧ SUBSET t s ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ normal (functions s) M ∧ satisfies M t)) ==> (∃ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language s) C ∧ ¬(Dom C = EMPTY[term]) ∧ normal (functions s) C ∧ satisfies C s)
  #|
  #|state pair_def Equal_DEF
  #|state pair_def uclose
  #|state pair_def normal
  #|state pair_def (|- Varpairs = `@` (λ Varpairs : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(prod(term, term)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), Varpairs _v1 0 = NIL[prod(term, term)] ∧ (∀ n : num, Varpairs _v1 (SUC n) = CONS (V (2 * n), V (2 * n + 1)) (Varpairs _v1 n))) (86, 97, 114, 112, 97, 105, 114, 115))
  #|state pair_def Eqaxiom_Func
  #|state pair_def Eqaxiom_Pred
  #|state pair_def Eqaxioms_DEF
  #|state pair_def (|- DOWNFROM = `@` (λ DOWNFROM : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(num), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), DOWNFROM _v1 0 = NIL[num] ∧ (∀ n : num, DOWNFROM _v1 (SUC n) = CONS n (DOWNFROM _v1 n))) (68, 79, 87, 78, 70, 82, 79, 77))
  #|state spec ["Varpairs"] (|- ∃ Varpairs : num -> list(prod(term, term)), Varpairs 0 = NIL[prod(term, term)] ∧ (∀ n : num, Varpairs (SUC n) = CONS (V (2 * n), V (2 * n + 1)) (Varpairs n))) => (|- Varpairs 0 = NIL[prod(term, term)] ∧ (∀ n : num, Varpairs (SUC n) = CONS (V (2 * n), V (2 * n + 1)) (Varpairs n)))
  #|state spec ["DOWNFROM"] (|- ∃ DOWNFROM : num -> list(num), DOWNFROM 0 = NIL[num] ∧ (∀ n : num, DOWNFROM (SUC n) = CONS n (DOWNFROM n))) => (|- DOWNFROM 0 = NIL[num] ∧ (∀ n : num, DOWNFROM (SUC n) = CONS n (DOWNFROM n)))

///|
fn init {
  @theory.register_interface("Logic/fole", theory_interface)
}
