// Checked-in human-readable theory interface for Logic/prolog.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/prolog`.

///|
pub let theory_interface : String =
  #|theory "Logic/prolog"
  #|
  #|const definite : (form -> bool) -> bool
  #|const horn : (form -> bool) -> bool
  #|const falsify : form -> (form -> bool) -> form -> bool
  #|const minmodel : (form -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))
  #|const breakhorn : (form -> bool) -> prod(list(form), form)
  #|const hypotheses : (form -> bool) -> list(form)
  #|const conclusion : (form -> bool) -> form
  #|const gbackchain : ((form -> bool) -> bool) -> num -> form -> bool
  #|const iminmodel : (form -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))
  #|const ibackchain : ((form -> bool) -> bool) -> num -> form -> bool
  #|
  #|def definite = (λ _v1 : form -> bool, clause _v1 ∧ CARD (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p _v1 ∧ positive p) p)) = 1)
  #|def horn = (λ _v1 : form -> bool, clause _v1 ∧ CARD (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p _v1 ∧ positive p) p)) <= 1)
  #|def falsify = (λ _v1 : form, λ _v2 : form -> bool, COND (definite _v2) _v2 (INSERT _v1 _v2))
  #|def minmodel = (λ _v1 : form -> bool, (herbase (functions _v1), Fn, λ p : num, λ zs : list(term), ∀ H : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom H = herbase (functions _v1) ∧ Fun H = Fn ∧ satisfies H _v1 ==> Pred H p zs))
  #|def breakhorn = (λ _v1 : form -> bool, COND (definite _v1) (LET (λ p : form, LET_END (MAP `~~` (list_of_set (DELETE _v1 p)), p)) (`@` (λ p : form, IN p _v1 ∧ positive p))) (MAP `~~` (list_of_set _v1), False))
  #|def hypotheses = (λ _v1 : form -> bool, FST (breakhorn _v1))
  #|def conclusion = (λ _v1 : form -> bool, SND (breakhorn _v1))
  #|def gbackchain = (λ s : (form -> bool) -> bool, λ a0 : num, λ a1 : form, ∀ gbackchain' : num -> form -> bool, (∀ a0 : num, ∀ a1 : form, (∃ cl : form -> bool, ∃ i : num -> term, ∃ ns : list(num), a0 = ITLIST `+` ns 1 ∧ a1 = formsubst i (conclusion cl) ∧ IN cl s ∧ (∀ x : num, IN (i x) (herbase (functions (IMAGE interp s)))) ∧ ALL2 gbackchain' ns (MAP (formsubst i) (hypotheses cl))) ==> gbackchain' a0 a1) ==> gbackchain' a0 a1)
  #|def iminmodel = (λ _v1 : form -> bool, (terms (functions _v1), Fn, λ p : num, λ zs : list(term), ∀ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom C = terms (functions _v1) ∧ Fun C = Fn ∧ (∀ v : num -> term, ∀ p : form, IN p _v1 ∧ valuation C v ==> holds C v p) ==> Pred C p zs))
  #|def ibackchain = (λ s : (form -> bool) -> bool, λ a0 : num, λ a1 : form, ∀ ibackchain' : num -> form -> bool, (∀ a0 : num, ∀ a1 : form, (∃ cl : form -> bool, ∃ i : num -> term, ∃ ns : list(num), a0 = ITLIST `+` ns 1 ∧ a1 = formsubst i (conclusion cl) ∧ IN cl s ∧ (∀ x : num, IN (i x) (terms (functions (IMAGE interp s)))) ∧ ALL2 ibackchain' ns (MAP (formsubst i) (hypotheses cl))) ==> ibackchain' a0 a1) ==> ibackchain' a0 a1)
  #|
  #|thm SATISFIES_IMAGE = [s : '?2 -> bool, M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), f : '?2 -> form] |- satisfies M (IMAGE f s) <=> (∀ x : '?2, ∀ v : num -> '?1, valuation M v ∧ IN x s ==> holds M v (f x))
  #|thm definite = |- ∀ cl : form -> bool, definite cl <=> clause cl ∧ CARD (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p cl ∧ positive p) p)) = 1
  #|thm horn = |- ∀ cl : form -> bool, horn cl <=> clause cl ∧ CARD (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p cl ∧ positive p) p)) <= 1
  #|thm DEFINITE_IMP_HORN = |- ∀ cl : form -> bool, definite cl ==> horn cl
  #|thm falsify = |- ∀ ff : form, ∀ cl : form -> bool, falsify ff cl = COND (definite cl) cl (INSERT ff cl)
  #|thm FALSIFY_FINITE = [ff : form, cl : form -> bool] |- FINITE cl ==> FINITE (falsify ff cl)
  #|thm FALSIFY_DEFINITE = [P : num, args : list(term), cl : form -> bool] |- horn cl ==> definite (falsify (Atom P args) cl)
  #|thm HOLDS_FALSIFY = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1, ff : form, cl : form -> bool] |- FINITE cl ∧ holds M v (interp cl) ==> holds M v (interp (falsify ff cl))
  #|thm REDUCE_HORN_DEFINITE = [U : 'A -> bool, s : (form -> bool) -> bool, ff : num] |- (∀ c : form -> bool, IN c s ==> clause c) ∧ ¬IN (Atom ff NIL[term]) (UNIONS s) ∧ ¬IN (Not (Atom ff NIL[term])) (UNIONS s) ==> (¬satisfiable U (IMAGE interp s) <=> (∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ¬(Dom M = EMPTY['A]) ∧ satisfies M (IMAGE interp (IMAGE (falsify (Atom ff NIL[term])) s)) ==> (∀ v : num -> 'A, valuation M v ==> holds M v (Atom ff NIL[term]))))
  #|thm minmodel = |- ∀ s : form -> bool, minmodel s = (herbase (functions s), Fn, λ p : num, λ zs : list(term), ∀ H : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom H = herbase (functions s) ∧ Fun H = Fn ∧ satisfies H s ==> Pred H p zs)
  #|thm MINMODEL_MINIMAL = |- ∀ p : form, ∀ v : num -> term, ∀ s : form -> bool, atom p ==> (holds (minmodel s) v p <=> (∀ H : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom H = herbase (functions s) ∧ Fun H = Fn ∧ satisfies H s ==> holds H v p))
  #|thm HOLDS_ITLIST_IMP = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ asm : list(form), ∀ c : form, holds M v (ITLIST `-->` asm c) <=> (∃ p : form, MEM p asm ∧ ¬holds M v p) ∨ holds M v c
  #|thm breakhorn = |- ∀ cl : form -> bool, breakhorn cl = COND (definite cl) (LET (λ p : form, LET_END (MAP `~~` (list_of_set (DELETE cl p)), p)) (`@` (λ p : form, IN p cl ∧ positive p))) (MAP `~~` (list_of_set cl), False)
  #|thm hypotheses = |- ∀ cl : form -> bool, hypotheses cl = FST (breakhorn cl)
  #|thm conclusion = |- ∀ cl : form -> bool, conclusion cl = SND (breakhorn cl)
  #|thm HOLDS_HORN = |- ∀ cl : form -> bool, horn cl ==> ALL atom (hypotheses cl) ∧ COND (definite cl) (atom (conclusion cl)) (conclusion cl = False) ∧ (∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, holds M v (interp cl) <=> holds M v (ITLIST `-->` (hypotheses cl) (conclusion cl)))
  #|thm MINMODEL_MODEL = [s : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ==> satisfies (minmodel (IMAGE interp s)) (IMAGE interp s)
  #|thm CONCLUSION_DEFINITE = |- ∀ cl : form -> bool, ∀ p : form, definite cl ∧ IN p cl ∧ positive p ==> conclusion cl = p
  #|thm CONCLUSION_DEFINITE_ALT = |- ∀ cl : form -> bool, ∀ p : form, clause cl ∧ IN p cl ∧ positive p ∧ (∀ q : form, IN q cl ∧ ¬(q = p) ==> negative q) ==> conclusion cl = p
  #|thm HYPOTHESES_CONCLUSION = |- ∀ cl : form -> bool, definite cl ==> set_of_list (hypotheses cl) = IMAGE `~~` (DELETE cl (conclusion cl))
  #|thm gbackchain_RULES = |- ∀ s : (form -> bool) -> bool, ∀ cl : form -> bool, ∀ i : num -> term, ∀ ns : list(num), IN cl s ∧ (∀ x : num, IN (i x) (herbase (functions (IMAGE interp s)))) ∧ ALL2 (gbackchain s) ns (MAP (formsubst i) (hypotheses cl)) ==> gbackchain s (ITLIST `+` ns 1) (formsubst i (conclusion cl))
  #|thm gbackchain_INDUCT = |- ∀ s : (form -> bool) -> bool, ∀ gbackchain' : num -> form -> bool, (∀ cl : form -> bool, ∀ i : num -> term, ∀ ns : list(num), IN cl s ∧ (∀ x : num, IN (i x) (herbase (functions (IMAGE interp s)))) ∧ ALL2 gbackchain' ns (MAP (formsubst i) (hypotheses cl)) ==> gbackchain' (ITLIST `+` ns 1) (formsubst i (conclusion cl))) ==> (∀ a0 : num, ∀ a1 : form, gbackchain s a0 a1 ==> gbackchain' a0 a1)
  #|thm gbackchain_CASES = |- ∀ s : (form -> bool) -> bool, ∀ a0 : num, ∀ a1 : form, gbackchain s a0 a1 <=> (∃ cl : form -> bool, ∃ i : num -> term, ∃ ns : list(num), a0 = ITLIST `+` ns 1 ∧ a1 = formsubst i (conclusion cl) ∧ IN cl s ∧ (∀ x : num, IN (i x) (herbase (functions (IMAGE interp s)))) ∧ ALL2 (gbackchain s) ns (MAP (formsubst i) (hypotheses cl)))
  #|thm ALL2_TRIV = [P : '?2 -> bool] |- ∀ l1 : list('?1), ∀ l2 : list('?2), ALL2 (λ n : '?1, P) l1 l2 <=> LENGTH l1 = LENGTH l2 ∧ ALL P l2
  #|thm GBACKCHAIN_SOUND = [s : (form -> bool) -> bool, v : num -> term] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ∧ valuation (minmodel (IMAGE interp s)) v ==> (∀ n : num, ∀ p : form, gbackchain s n p ==> holds (minmodel (IMAGE interp s)) v p)
  #|thm GBACKCHAIN_COMPLETE = [s : (form -> bool) -> bool, p : form] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ∧ atom p ∧ FV p = EMPTY[num] ∧ (∀ v : num -> term, holds (minmodel (IMAGE interp s)) v p) ==> (∃ n : num, gbackchain s n p)
  #|thm GBACKCHAIN_MINIMAL = |- ∀ s : (form -> bool) -> bool, ∀ p : form, (∀ cl : form -> bool, IN cl s ==> definite cl) ∧ atom p ∧ FV p = EMPTY[num] ==> (∀ v : num -> term, holds (minmodel (IMAGE interp s)) v p <=> (∃ n : num, gbackchain s n p))
  #|thm iminmodel = |- ∀ s : form -> bool, iminmodel s = (terms (functions s), Fn, λ p : num, λ zs : list(term), ∀ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom C = terms (functions s) ∧ Fun C = Fn ∧ (∀ v : num -> term, ∀ p : form, IN p s ∧ valuation C v ==> holds C v p) ==> Pred C p zs)
  #|thm IMINMODEL_MINIMAL = |- ∀ p : form, ∀ v : num -> term, ∀ s : form -> bool, atom p ==> (holds (iminmodel s) v p <=> (∀ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom C = terms (functions s) ∧ Fun C = Fn ∧ (∀ v : num -> term, ∀ q : form, IN q s ∧ valuation C v ==> holds C v q) ==> holds C v p))
  #|thm IMINMODEL_MODEL = [s : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ==> (∀ v : num -> term, ∀ p : form -> bool, IN p s ∧ (∀ x : num, IN (v x) (terms (functions (IMAGE interp s)))) ==> holds (iminmodel (IMAGE interp s)) v (interp p))
  #|thm IMINMODEL_INTERPRETATION = |- ∀ s : form -> bool, interpretation (language s) (iminmodel s)
  #|thm ibackchain_RULES = |- ∀ s : (form -> bool) -> bool, ∀ cl : form -> bool, ∀ i : num -> term, ∀ ns : list(num), IN cl s ∧ (∀ x : num, IN (i x) (terms (functions (IMAGE interp s)))) ∧ ALL2 (ibackchain s) ns (MAP (formsubst i) (hypotheses cl)) ==> ibackchain s (ITLIST `+` ns 1) (formsubst i (conclusion cl))
  #|thm ibackchain_INDUCT = |- ∀ s : (form -> bool) -> bool, ∀ ibackchain' : num -> form -> bool, (∀ cl : form -> bool, ∀ i : num -> term, ∀ ns : list(num), IN cl s ∧ (∀ x : num, IN (i x) (terms (functions (IMAGE interp s)))) ∧ ALL2 ibackchain' ns (MAP (formsubst i) (hypotheses cl)) ==> ibackchain' (ITLIST `+` ns 1) (formsubst i (conclusion cl))) ==> (∀ a0 : num, ∀ a1 : form, ibackchain s a0 a1 ==> ibackchain' a0 a1)
  #|thm ibackchain_CASES = |- ∀ s : (form -> bool) -> bool, ∀ a0 : num, ∀ a1 : form, ibackchain s a0 a1 <=> (∃ cl : form -> bool, ∃ i : num -> term, ∃ ns : list(num), a0 = ITLIST `+` ns 1 ∧ a1 = formsubst i (conclusion cl) ∧ IN cl s ∧ (∀ x : num, IN (i x) (terms (functions (IMAGE interp s)))) ∧ ALL2 (ibackchain s) ns (MAP (formsubst i) (hypotheses cl)))
  #|thm IBACKCHAIN_SOUND = [s : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ==> (∀ v : num -> term, ∀ n : num, ∀ p : form, ibackchain s n p ∧ (∀ x : num, IN (v x) (terms (functions (IMAGE interp s)))) ==> holds (iminmodel (IMAGE interp s)) v p)
  #|thm IBACKCHAIN_COMPLETE = [s : (form -> bool) -> bool, p : form] |- (∀ cl : form -> bool, IN cl s ==> definite cl) ∧ atom p ∧ (∀ v : num -> term, (∀ x : num, IN (v x) (terms (functions (IMAGE interp s)))) ==> holds (iminmodel (IMAGE interp s)) v p) ==> (∃ n : num, ibackchain s n p)
  #|thm IBACKCHAIN_MINIMAL = |- ∀ s : (form -> bool) -> bool, ∀ p : form, (∀ cl : form -> bool, IN cl s ==> definite cl) ∧ atom p ==> ((∀ v : num -> term, (∀ x : num, IN (v x) (terms (functions (IMAGE interp s)))) ==> holds (iminmodel (IMAGE interp s)) v p) <=> (∃ n : num, ibackchain s n p))
  #|
  #|state pair_def definite
  #|state pair_def horn
  #|state pair_def falsify
  #|state pair_def minmodel
  #|state pair_def breakhorn
  #|state pair_def hypotheses
  #|state pair_def conclusion
  #|state pair_def iminmodel
  #|state ind_def gbackchain_RULES gbackchain_INDUCT gbackchain_CASES
  #|state ind_def ibackchain_RULES ibackchain_INDUCT ibackchain_CASES

///|
fn init {
  @theory.register_interface("Logic/prolog", theory_interface)
}
