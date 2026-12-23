// Checked-in human-readable theory interface for Logic/fol.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/fol`.

///|
pub let theory_interface : String =
  #|theory "Logic/fol"
  #|
  #|type list_g_Logic_fol_1/0
  #|type term/0
  #|type form/0
  #|
  #|const LIST_UNION : list('?1 -> bool) -> '?1 -> bool
  #|const _mk_list_g_Logic_fol_1 : recspace(num) -> list_g_Logic_fol_1
  #|const _dest_list_g_Logic_fol_1 : list_g_Logic_fol_1 -> recspace(num)
  #|const _mk_term : recspace(num) -> term
  #|const _dest_term : term -> recspace(num)
  #|const _g_Logic_fol_2 : num -> term
  #|const _g_Logic_fol_3 : num -> list_g_Logic_fol_1 -> term
  #|const _g_Logic_fol_4 : list_g_Logic_fol_1
  #|const _g_Logic_fol_5 : term -> list_g_Logic_fol_1 -> list_g_Logic_fol_1
  #|const _g_Logic_fol_6 : num -> list(term) -> term
  #|const V : num -> term
  #|const Fn : num -> list(term) -> term
  #|const _mk_form : recspace(prod(num, list(term))) -> form
  #|const _dest_form : form -> recspace(prod(num, list(term)))
  #|const _g_Logic_fol_7 : form
  #|const _g_Logic_fol_8 : num -> list(term) -> form
  #|const _g_Logic_fol_9 : form -> form -> form
  #|const _g_Logic_fol_10 : num -> form -> form
  #|const False : form
  #|const Atom : num -> list(term) -> form
  #|const `-->` : form -> form -> form
  #|const `!!` : num -> form -> form
  #|const Not : form -> form
  #|const True : form
  #|const `||` : form -> form -> form
  #|const `&&` : form -> form -> form
  #|const `<->` : form -> form -> form
  #|const `??` : num -> form -> form
  #|const functions_term : term -> prod(num, num) -> bool
  #|const functions_form : form -> prod(num, num) -> bool
  #|const predicates_form : form -> prod(num, num) -> bool
  #|const functions : (form -> bool) -> prod(num, num) -> bool
  #|const predicates : (form -> bool) -> prod(num, num) -> bool
  #|const language : (form -> bool) -> prod(prod(num, num) -> bool, prod(num, num) -> bool)
  #|const Dom : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)) -> 'A -> bool
  #|const Fun : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)) -> num -> list('A) -> 'A
  #|const Pred : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)) -> num -> list('A) -> bool
  #|const FVT : term -> num -> bool
  #|const FV : form -> num -> bool
  #|const BV : form -> num -> bool
  #|const valmod : prod('?1, '?2) -> ('?1 -> '?2) -> '?1 -> '?2
  #|const valuation : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> bool
  #|const termval : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> term -> '?1
  #|const holds : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> form -> bool
  #|const hold : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> (form -> bool) -> bool
  #|const satisfies : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (form -> bool) -> bool
  #|const satisfiable : ('A -> bool) -> (form -> bool) -> bool
  #|const valid : ('A -> bool) -> (form -> bool) -> bool
  #|const entails : ('A -> bool) -> (form -> bool) -> form -> bool
  #|const equivalent : ('A -> bool) -> form -> form -> bool
  #|const interpretation : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> bool
  #|const termsubst : (num -> term) -> term -> term
  #|const SETMAX : (num -> bool) -> num
  #|const VARIANT : (num -> bool) -> num
  #|const formsubst : (num -> term) -> form -> form
  #|
  #|def LIST_UNION['?1] = `@` (λ LIST_UNION : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> list('?1 -> bool) -> '?1 -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), LIST_UNION _v1 NIL['?1 -> bool] = EMPTY['?1] ∧ (∀ h : '?1 -> bool, ∀ t : list('?1 -> bool), LIST_UNION _v1 (CONS h t) = UNION h (LIST_UNION _v1 t))) (76, 73, 83, 84, 95, 85, 78, 73, 79, 78)
  #|def _g_Logic_fol_2 = (λ a : num, _mk_term ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a))
  #|def _g_Logic_fol_3 = (λ a0 : num, λ a1 : list_g_Logic_fol_1, _mk_term ((λ a0 : num, λ a1 : recspace(num), CONSTR (SUC 0) a0 (FCONS a1 (λ n : num, BOTTOM[num]))) a0 (_dest_list_g_Logic_fol_1 a1)))
  #|def _g_Logic_fol_4 = _mk_list_g_Logic_fol_1 (CONSTR (SUC (SUC 0)) (`@` (λ v : num, T)) (λ n : num, BOTTOM[num]))
  #|def _g_Logic_fol_5 = (λ a0 : term, λ a1 : list_g_Logic_fol_1, _mk_list_g_Logic_fol_1 ((λ a0 a1 : recspace(num), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[num])))) (_dest_term a0) (_dest_list_g_Logic_fol_1 a1)))
  #|def _g_Logic_fol_6 = (λ a0 : num, λ a1 : list(term), _g_Logic_fol_3 a0 (`@` (λ fn_ : list(term) -> list_g_Logic_fol_1, fn_ NIL[term] = _g_Logic_fol_4 ∧ (∀ a0 : term, ∀ a1 : list(term), fn_ (CONS a0 a1) = _g_Logic_fol_5 a0 (fn_ a1))) a1))
  #|def V = _g_Logic_fol_2
  #|def Fn = _g_Logic_fol_6
  #|def _g_Logic_fol_7 = _mk_form (CONSTR 0 (`@` (λ v : num, T), `@` (λ v : list(term), T)) (λ n : num, BOTTOM[prod(num, list(term))]))
  #|def _g_Logic_fol_8 = (λ a0 : num, λ a1 : list(term), _mk_form ((λ a0 : num, λ a1 : list(term), CONSTR (SUC 0) (a0, a1) (λ n : num, BOTTOM[prod(num, list(term))])) a0 a1))
  #|def _g_Logic_fol_9 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(prod(num, list(term))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(term), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(term))])))) (_dest_form a0) (_dest_form a1)))
  #|def _g_Logic_fol_10 = (λ a0 : num, λ a1 : form, _mk_form ((λ a0 : num, λ a1 : recspace(prod(num, list(term))), CONSTR (SUC (SUC (SUC 0))) (a0, `@` (λ v : list(term), T)) (FCONS a1 (λ n : num, BOTTOM[prod(num, list(term))]))) a0 (_dest_form a1)))
  #|def False = _g_Logic_fol_7
  #|def Atom = _g_Logic_fol_8
  #|def `-->` = _g_Logic_fol_9
  #|def `!!` = _g_Logic_fol_10
  #|def Not = (λ _v1 : form, `-->` _v1 False)
  #|def True = Not False
  #|def `||` = (λ _v1 _v2 : form, `-->` (`-->` _v1 _v2) _v2)
  #|def `&&` = (λ _v1 _v2 : form, Not (`||` (Not _v1) (Not _v2)))
  #|def `<->` = (λ _v1 _v2 : form, `&&` (`-->` _v1 _v2) (`-->` _v2 _v1))
  #|def `??` = (λ _v1 : num, λ _v2 : form, Not (`!!` _v1 (Not _v2)))
  #|def functions_term = `@` (λ functions_term : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> term -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), (∀ v : num, functions_term _v1 (V v) = EMPTY[prod(num, num)]) ∧ (∀ f : num, ∀ l : list(term), functions_term _v1 (Fn f l) = INSERT (f, LENGTH l) (LIST_UNION (MAP (functions_term _v1) l)))) (102, 117, 110, 99, 116, 105, 111, 110, 115, 95, 116, 101, 114, 109)
  #|def functions_form = `@` (λ functions_form : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> form -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), functions_form _v1 False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), functions_form _v1 (Atom a l) = LIST_UNION (MAP functions_term l)) ∧ (∀ p q : form, functions_form _v1 (`-->` p q) = UNION (functions_form _v1 p) (functions_form _v1 q)) ∧ (∀ x : num, ∀ p : form, functions_form _v1 (`!!` x p) = functions_form _v1 p)) (102, 117, 110, 99, 116, 105, 111, 110, 115, 95, 102, 111, 114, 109)
  #|def predicates_form = `@` (λ predicates_form : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> form -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), predicates_form _v1 False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), predicates_form _v1 (Atom a l) = INSERT (a, LENGTH l) EMPTY[prod(num, num)]) ∧ (∀ p q : form, predicates_form _v1 (`-->` p q) = UNION (predicates_form _v1 p) (predicates_form _v1 q)) ∧ (∀ x : num, ∀ p : form, predicates_form _v1 (`!!` x p) = predicates_form _v1 p)) (112, 114, 101, 100, 105, 99, 97, 116, 101, 115, 95, 102, 111, 114, 109)
  #|def functions = (λ _v1 : form -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : prod(num, num) -> bool, ∃ f : form, SETSPEC `GEN%PVAR%1` (IN f _v1) (functions_form f))))
  #|def predicates = (λ _v1 : form -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : prod(num, num) -> bool, ∃ f : form, SETSPEC `GEN%PVAR%1` (IN f _v1) (predicates_form f))))
  #|def language = (λ _v1 : form -> bool, (functions _v1, predicates _v1))
  #|def Dom['A] = (λ _v1 : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), FST _v1)
  #|def Fun['A] = (λ _v1 : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), FST (SND _v1))
  #|def Pred['A] = (λ _v1 : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), SND (SND _v1))
  #|def FVT = `@` (λ FVT : prod(num, prod(num, num)) -> term -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ x : num, FVT _v1 (V x) = INSERT x EMPTY[num]) ∧ (∀ f : num, ∀ l : list(term), FVT _v1 (Fn f l) = LIST_UNION (MAP (FVT _v1) l))) (70, 86, 84)
  #|def FV = `@` (λ FV : prod(num, num) -> form -> num -> bool, ∀ _v1 : prod(num, num), FV _v1 False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), FV _v1 (Atom a l) = LIST_UNION (MAP FVT l)) ∧ (∀ p q : form, FV _v1 (`-->` p q) = UNION (FV _v1 p) (FV _v1 q)) ∧ (∀ x : num, ∀ p : form, FV _v1 (`!!` x p) = DELETE (FV _v1 p) x)) (70, 86)
  #|def BV = `@` (λ BV : prod(num, num) -> form -> num -> bool, ∀ _v1 : prod(num, num), BV _v1 False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), BV _v1 (Atom a l) = EMPTY[num]) ∧ (∀ p q : form, BV _v1 (`-->` p q) = UNION (BV _v1 p) (BV _v1 q)) ∧ (∀ x : num, ∀ p : form, BV _v1 (`!!` x p) = INSERT x (BV _v1 p))) (66, 86)
  #|def valmod['?1, '?2] = (λ _v1 : prod('?1, '?2), λ _v2 : '?1 -> '?2, λ y : '?1, COND (y = FST _v1) (SND _v1) (_v2 y))
  #|def valuation['?1] = (λ _v1 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), λ _v2 : num -> '?1, ∀ x : num, IN (_v2 x) (Dom _v1))
  #|def termval['?1] = `@` (λ termval : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> term -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, (∀ x : num, termval _v1 M v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termval _v1 M v (Fn f l) = Fun M f (MAP (termval _v1 M v) l))) (116, 101, 114, 109, 118, 97, 108)
  #|def holds['?1] = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, holds _v1 M v False <=> F) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ a : num, ∀ l : list(term), holds _v1 M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ p q : form, holds _v1 M v (`-->` p q) <=> holds _v1 M v p ==> holds _v1 M v q) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ x : num, ∀ p : form, holds _v1 M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds _v1 M (valmod (x, a) v) p))) (104, 111, 108, 100, 115)
  #|def hold['?1] = (λ _v1 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), λ _v2 : num -> '?1, λ _v3 : form -> bool, ∀ p : form, IN p _v3 ==> holds _v1 _v2 p)
  #|def satisfies['?1] = (λ _v1 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), λ _v2 : form -> bool, ∀ v : num -> '?1, ∀ p : form, valuation _v1 v ∧ IN p _v2 ==> holds _v1 v p)
  #|def satisfiable['A] = (λ _v1 : 'A -> bool, λ _v2 : form -> bool, ∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ¬(Dom M = EMPTY['A]) ∧ satisfies M _v2)
  #|def valid['A] = (λ _v1 : 'A -> bool, λ _v2 : form -> bool, ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), satisfies M _v2)
  #|def entails['A] = (λ _v1 : 'A -> bool, λ _v2 : form -> bool, λ _v3 : form, ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, hold M v _v2 ==> holds M v _v3)
  #|def equivalent['A] = (λ _v1 : 'A -> bool, λ _v2 _v3 : form, ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, holds M v _v2 <=> holds M v _v3)
  #|def interpretation['?1] = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), λ _v2 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ f : num, ∀ l : list('?1), IN (f, LENGTH l) (FST _v1) ∧ ALL (λ x : '?1, IN x (Dom _v2)) l ==> IN (Fun _v2 f l) (Dom _v2))
  #|def termsubst = `@` (λ termsubst : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> term) -> term -> term, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ v : num -> term, (∀ x : num, termsubst _v1 v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termsubst _v1 v (Fn f l) = Fn f (MAP (termsubst _v1 v) l))) (116, 101, 114, 109, 115, 117, 98, 115, 116)
  #|def SETMAX = (λ _v1 : num -> bool, ITSET MAX _v1 0)
  #|def VARIANT = (λ _v1 : num -> bool, SETMAX _v1 + 1)
  #|def formsubst = `@` (λ formsubst : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> term) -> form -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ v : num -> term, formsubst _v1 v False = False) ∧ (∀ p : num, ∀ v : num -> term, ∀ l : list(term), formsubst _v1 v (Atom p l) = Atom p (MAP (termsubst v) l)) ∧ (∀ q : form, ∀ v : num -> term, ∀ r : form, formsubst _v1 v (`-->` q r) = `-->` (formsubst _v1 v q) (formsubst _v1 v r)) ∧ (∀ q : form, ∀ x : num, ∀ v : num -> term, formsubst _v1 v (`!!` x q) = LET (λ v' : num -> term, LET_END (LET (λ z : num, LET_END (`!!` z (formsubst _v1 (valmod (x, V z) v) q))) (COND (∃ y : num, IN y (FV (`!!` x q)) ∧ IN x (FVT (v' y))) (VARIANT (FV (formsubst _v1 v' q))) x))) (valmod (x, V x) v))) (102, 111, 114, 109, 115, 117, 98, 115, 116)
  #|
  #|thm LIST_UNION = [h : '?1 -> bool, t : list('?1 -> bool)] |- LIST_UNION NIL['?1 -> bool] = EMPTY['?1] ∧ LIST_UNION (CONS h t) = UNION h (LIST_UNION t)
  #|thm LIST_UNION_FINITE = |- ∀ l : list('?1 -> bool), ALL FINITE['?1] l ==> FINITE (LIST_UNION l)
  #|thm IN_LIST_UNION = |- ∀ x : '?1, ∀ l : list('?1 -> bool), IN x (LIST_UNION l) <=> EX (λ s : '?1 -> bool, IN x s) l
  #|thm LIST_UNION_APPEND = |- ∀ l1 l2 : list('?1 -> bool), LIST_UNION (APPEND l1 l2) = UNION (LIST_UNION l1) (LIST_UNION l2)
  #|thm term_raw_INDUCT = |- ∀ P0 : term -> bool, ∀ P1 : list(term) -> bool, (∀ a : num, P0 (V a)) ∧ (∀ a0 : num, ∀ a1 : list(term), P1 a1 ==> P0 (Fn a0 a1)) ∧ P1 NIL[term] ∧ (∀ a0 : term, ∀ a1 : list(term), P0 a0 ∧ P1 a1 ==> P1 (CONS a0 a1)) ==> (∀ x0 : term, P0 x0) ∧ (∀ x1 : list(term), P1 x1)
  #|thm term_raw_RECURSION = |- ∀ f0 : num -> 'Z1, ∀ f1 : num -> list(term) -> 'Z0 -> 'Z1, ∀ f2 : 'Z0, ∀ f3 : term -> list(term) -> 'Z1 -> 'Z0 -> 'Z0, ∃ fn0 : list(term) -> 'Z0, ∃ fn1 : term -> 'Z1, (∀ a : num, fn1 (V a) = f0 a) ∧ (∀ a0 : num, ∀ a1 : list(term), fn1 (Fn a0 a1) = f1 a0 a1 (fn0 a1)) ∧ fn0 NIL[term] = f2 ∧ (∀ a0 : term, ∀ a1 : list(term), fn0 (CONS a0 a1) = f3 a0 a1 (fn1 a0) (fn0 a1))
  #|thm term_INDUCT = |- ∀ P : term -> bool, (∀ v : num, P (V v)) ∧ (∀ s : num, ∀ l : list(term), ALL P l ==> P (Fn s l)) ==> (∀ t : term, P t)
  #|thm term_RECURSION = |- ∀ f : num -> 'Z, ∀ h : num -> list(term) -> list('Z) -> 'Z, ∃ fn_ : term -> 'Z, (∀ v : num, fn_ (V v) = f v) ∧ (∀ s : num, ∀ l : list(term), fn_ (Fn s l) = h s l (MAP fn_ l))
  #|thm term_INJ = |- (∀ v v' : num, V v = V v' <=> v = v') ∧ (∀ s : num, ∀ l : list(term), ∀ s' : num, ∀ l' : list(term), Fn s l = Fn s' l' <=> s = s' ∧ l = l')
  #|thm term_DISTINCT = |- ∀ v s' : num, ∀ l' : list(term), ¬(V v = Fn s' l')
  #|thm term_CASES = |- ∀ t : term, (∃ v : num, t = V v) ∨ (∃ s : num, ∃ l : list(term), t = Fn s l)
  #|thm form_INDUCTION = |- ∀ P : form -> bool, P False ∧ (∀ a0 : num, ∀ a1 : list(term), P (Atom a0 a1)) ∧ (∀ a0 a1 : form, P a0 ∧ P a1 ==> P (`-->` a0 a1)) ∧ (∀ a0 : num, ∀ a1 : form, P a1 ==> P (`!!` a0 a1)) ==> (∀ x : form, P x)
  #|thm form_RECURSION = |- ∀ f0 : 'Z, ∀ f1 : num -> list(term) -> 'Z, ∀ f2 : form -> form -> 'Z -> 'Z -> 'Z, ∀ f3 : num -> form -> 'Z -> 'Z, ∃ fn_ : form -> 'Z, fn_ False = f0 ∧ (∀ a0 : num, ∀ a1 : list(term), fn_ (Atom a0 a1) = f1 a0 a1) ∧ (∀ a0 a1 : form, fn_ (`-->` a0 a1) = f2 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 : num, ∀ a1 : form, fn_ (`!!` a0 a1) = f3 a0 a1 (fn_ a1))
  #|thm form_INJ = |- (∀ a0 : num, ∀ a1 : list(term), ∀ a0' : num, ∀ a1' : list(term), Atom a0 a1 = Atom a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : form, `-->` a0 a1 = `-->` a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 : num, ∀ a1 : form, ∀ a0' : num, ∀ a1' : form, `!!` a0 a1 = `!!` a0' a1' <=> a0 = a0' ∧ a1 = a1')
  #|thm form_DISTINCT = |- (∀ a0' : num, ∀ a1' : list(term), ¬(False = Atom a0' a1')) ∧ (∀ a0' a1' : form, ¬(False = `-->` a0' a1')) ∧ (∀ a0' : num, ∀ a1' : form, ¬(False = `!!` a0' a1')) ∧ (∀ a0 : num, ∀ a1 : list(term), ∀ a0' a1' : form, ¬(Atom a0 a1 = `-->` a0' a1')) ∧ (∀ a0 : num, ∀ a1 : list(term), ∀ a0' : num, ∀ a1' : form, ¬(Atom a0 a1 = `!!` a0' a1')) ∧ (∀ a0 a1 : form, ∀ a0' : num, ∀ a1' : form, ¬(`-->` a0 a1 = `!!` a0' a1'))
  #|thm form_CASES = |- ∀ x : form, x = False ∨ (∃ a0 : num, ∃ a1 : list(term), x = Atom a0 a1) ∨ (∃ a0 a1 : form, x = `-->` a0 a1) ∨ (∃ a0 : num, ∃ a1 : form, x = `!!` a0 a1)
  #|thm Not_DEF = |- ∀ p : form, Not p = `-->` p False
  #|thm True_DEF = |- True = Not False
  #|thm Or_DEF = |- ∀ p q : form, `||` p q = `-->` (`-->` p q) q
  #|thm And_DEF = |- ∀ p q : form, `&&` p q = Not (`||` (Not p) (Not q))
  #|thm Iff_DEF = |- ∀ q p : form, `<->` p q = `&&` (`-->` p q) (`-->` q p)
  #|thm Exists_DEF = |- ∀ x : num, ∀ p : form, `??` x p = Not (`!!` x (Not p))
  #|thm functions_term = |- (∀ v : num, functions_term (V v) = EMPTY[prod(num, num)]) ∧ (∀ f : num, ∀ l : list(term), functions_term (Fn f l) = INSERT (f, LENGTH l) (LIST_UNION (MAP functions_term l)))
  #|thm functions_form = [a : num, l : list(term), q : form, x : num, p : form] |- functions_form False = EMPTY[prod(num, num)] ∧ functions_form (Atom a l) = LIST_UNION (MAP functions_term l) ∧ functions_form (`-->` p q) = UNION (functions_form p) (functions_form q) ∧ functions_form (`!!` x p) = functions_form p
  #|thm predicates_form = [a : num, l : list(term), q : form, x : num, p : form] |- predicates_form False = EMPTY[prod(num, num)] ∧ predicates_form (Atom a l) = INSERT (a, LENGTH l) EMPTY[prod(num, num)] ∧ predicates_form (`-->` p q) = UNION (predicates_form p) (predicates_form q) ∧ predicates_form (`!!` x p) = predicates_form p
  #|thm functions = |- ∀ fms : form -> bool, functions fms = UNIONS (GSPEC (λ `GEN%PVAR%1` : prod(num, num) -> bool, ∃ f : form, SETSPEC `GEN%PVAR%1` (IN f fms) (functions_form f)))
  #|thm predicates = |- ∀ fms : form -> bool, predicates fms = UNIONS (GSPEC (λ `GEN%PVAR%1` : prod(num, num) -> bool, ∃ f : form, SETSPEC `GEN%PVAR%1` (IN f fms) (predicates_form f)))
  #|thm language = |- ∀ fms : form -> bool, language fms = (functions fms, predicates fms)
  #|thm FUNCTIONS_SING = [p : form] |- functions (INSERT p EMPTY[form]) = functions_form p
  #|thm LANGUAGE_1 = [p : form] |- language (INSERT p EMPTY[form]) = (functions_form p, predicates_form p)
  #|thm Dom_DEF = |- ∀ Funs : num -> list('A) -> 'A, ∀ Preds : num -> list('A) -> bool, ∀ D : 'A -> bool, Dom (D, Funs, Preds) = D
  #|thm Fun_DEF = |- ∀ D : 'A -> bool, ∀ Preds : num -> list('A) -> bool, ∀ Funs : num -> list('A) -> 'A, Fun (D, Funs, Preds) = Funs
  #|thm Pred_DEF = |- ∀ D : 'A -> bool, ∀ Funs : num -> list('A) -> 'A, ∀ Preds : num -> list('A) -> bool, Pred (D, Funs, Preds) = Preds
  #|thm MODEL_EQ = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), M' : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool))] |- M = M' <=> Dom M = Dom M' ∧ Fun M = Fun M' ∧ Pred M = Pred M'
  #|thm MODEL_DECOMP = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool))] |- M = (Dom M, Fun M, Pred M)
  #|thm FVT = |- (∀ x : num, FVT (V x) = INSERT x EMPTY[num]) ∧ (∀ f : num, ∀ l : list(term), FVT (Fn f l) = LIST_UNION (MAP FVT l))
  #|thm FV = |- FV False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), FV (Atom a l) = LIST_UNION (MAP FVT l)) ∧ (∀ p q : form, FV (`-->` p q) = UNION (FV p) (FV q)) ∧ (∀ x : num, ∀ p : form, FV (`!!` x p) = DELETE (FV p) x)
  #|thm BV = |- BV False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), BV (Atom a l) = EMPTY[num]) ∧ (∀ p q : form, BV (`-->` p q) = UNION (BV p) (BV q)) ∧ (∀ x : num, ∀ p : form, BV (`!!` x p) = INSERT x (BV p))
  #|thm FVT_FINITE = |- ∀ t : term, FINITE (FVT t)
  #|thm FV_FINITE = |- ∀ p : form, FINITE (FV p)
  #|thm BV_FINITE = |- ∀ p : form, FINITE (BV p)
  #|thm FV_EXISTS = [p : form, x : num] |- FV (`??` x p) = DELETE (FV p) x
  #|thm valmod = |- ∀ x : '?1, ∀ a : '?2, ∀ v : '?1 -> '?2, valmod (x, a) v = (λ y : '?1, COND (y = x) a (v y))
  #|thm VALMOD_CLAUSES = |- (∀ v : '?1 -> '?2, ∀ a : '?2, ∀ k : '?1, valmod (k, a) v k = a) ∧ (∀ v : '?3 -> '?4, ∀ a : '?4, ∀ k x : '?3, ¬(x = k) ==> valmod (k, a) v x = v x)
  #|thm VALMOD_TRIV = |- ∀ v : '?1 -> '?2, ∀ x : '?1, valmod (x, v x) v = v
  #|thm VALMOD_VALMOD = |- ∀ v : '?1 -> '?2, ∀ a : '?2, ∀ x : '?1, ∀ b : '?2, valmod (x, a) (valmod (x, b) v) = valmod (x, a) v
  #|thm valuation = |- ∀ v : num -> '?1, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), valuation M v <=> (∀ x : num, IN (v x) (Dom M))
  #|thm VALUATION_VALMOD = [x : num] |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ a : '?1, ∀ v : num -> '?1, valuation M v ∧ IN a (Dom M) ==> valuation M (valmod (x, a) v)
  #|thm VALUATION_IS_VALMOD = |- ∀ v : '?1 -> '?2, ∀ x : '?1, valmod (x, v x) v = v
  #|thm termval = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- (∀ x : num, termval M v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termval M v (Fn f l) = Fun M f (MAP (termval M v) l))
  #|thm holds = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- (holds M v False <=> F) ∧ (∀ a : num, ∀ l : list(term), holds M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ p q : form, holds M v (`-->` p q) <=> holds M v p ==> holds M v q) ∧ (∀ x : num, ∀ p : form, holds M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds M (valmod (x, a) v) p))
  #|thm hold = |- ∀ fms : form -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, hold M v fms <=> (∀ p : form, IN p fms ==> holds M v p)
  #|thm satisfies = |- ∀ fms : form -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), satisfies M fms <=> (∀ v : num -> '?1, ∀ p : form, valuation M v ∧ IN p fms ==> holds M v p)
  #|thm SATISFIES_1 = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), p : form] |- satisfies M (INSERT p EMPTY[form]) <=> (∀ v : num -> '?1, valuation M v ==> holds M v p)
  #|thm HOLDS = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- (holds M v False <=> F) ∧ (holds M v True <=> T) ∧ (∀ a : num, ∀ l : list(term), holds M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ p : form, holds M v (Not p) <=> ¬holds M v p) ∧ (∀ p q : form, holds M v (`||` p q) <=> holds M v p ∨ holds M v q) ∧ (∀ p q : form, holds M v (`&&` p q) <=> holds M v p ∧ holds M v q) ∧ (∀ p q : form, holds M v (`-->` p q) <=> holds M v p ==> holds M v q) ∧ (∀ p q : form, holds M v (`<->` p q) <=> holds M v p <=> holds M v q) ∧ (∀ x : num, ∀ p : form, holds M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds M (valmod (x, a) v) p)) ∧ (∀ x : num, ∀ p : form, holds M v (`??` x p) <=> (∃ a : '?1, IN a (Dom M) ∧ holds M (valmod (x, a) v) p))
  #|thm TERMVAL_VALUATION = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ t : term, ∀ v v' : num -> 'A, (∀ x : num, IN x (FVT t) ==> v' x = v x) ==> termval M v' t = termval M v t
  #|thm HOLDS_VALUATION = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ p : form, ∀ v v' : num -> 'A, (∀ x : num, IN x (FV p) ==> v' x = v x) ==> (holds M v' p <=> holds M v p)
  #|thm satisfiable = |- ∀ U : 'A -> bool, ∀ fms : form -> bool, satisfiable U fms <=> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ¬(Dom M = EMPTY['A]) ∧ satisfies M fms)
  #|thm valid = |- ∀ U : 'A -> bool, ∀ fms : form -> bool, valid U fms <=> (∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), satisfies M fms)
  #|thm entails = |- ∀ U : 'A -> bool, ∀ A : form -> bool, ∀ p : form, entails U A p <=> (∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, hold M v A ==> holds M v p)
  #|thm equivalent = |- ∀ U : 'A -> bool, ∀ p q : form, equivalent U p q <=> (∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ v : num -> 'A, holds M v p <=> holds M v q)
  #|thm interpretation = |- ∀ preds fns : prod(num, num) -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), interpretation (fns, preds) M <=> (∀ f : num, ∀ l : list('?1), IN (f, LENGTH l) fns ∧ ALL (λ x : '?1, IN x (Dom M)) l ==> IN (Fun M f l) (Dom M))
  #|thm INTERPRETATION_TERMVAL = |- ∀ any : prod(num, num) -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ t : term, interpretation (functions_term t, any) M ∧ valuation M v ==> IN (termval M v t) (Dom M)
  #|thm INTERPRETATION_SUBLANGUAGE = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ funs1 funs2 preds1 preds2 : prod(num, num) -> bool, SUBSET funs2 funs1 ==> interpretation (funs1, preds1) M ==> interpretation (funs2, preds2) M
  #|thm termsubst = [v : num -> term] |- (∀ x : num, termsubst v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termsubst v (Fn f l) = Fn f (MAP (termsubst v) l))
  #|thm TERMSUBST_TERMVAL = |- ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Fun M = Fn ==> (∀ v : num -> term, ∀ t : term, termsubst v t = termval M v t)
  #|thm TERMVAL_TRIV = |- ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Fun M = Fn ==> (∀ t : term, termval M V t = t)
  #|thm TERMVAL_TERMSUBST = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ i : num -> term, ∀ t : term, termval M v (termsubst i t) = termval M (o (termval M v) i) t
  #|thm TERMSUBST_TERMSUBST = |- ∀ i j : num -> term, ∀ t : term, termsubst j (termsubst i t) = termsubst (o (termsubst j) i) t
  #|thm TERMSUBST_TRIV = |- ∀ t : term, termsubst V t = t
  #|thm TERMSUBST_VALUATION = |- ∀ t : term, ∀ v v' : num -> term, (∀ x : num, IN x (FVT t) ==> v' x = v x) ==> termsubst v' t = termsubst v t
  #|thm TERMSUBST_FVT = |- ∀ t : term, ∀ i : num -> term, FVT (termsubst i t) = GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (∃ y : num, IN y (FVT t) ∧ IN x (FVT (i y))) x)
  #|thm MAX_SYM = |- ∀ x y : num, MAX x y = MAX y x
  #|thm MAX_ASSOC = |- ∀ x y z : num, MAX x (MAX y z) = MAX (MAX x y) z
  #|thm SETMAX = |- ∀ s : num -> bool, SETMAX s = ITSET MAX s 0
  #|thm VARIANT = |- ∀ s : num -> bool, VARIANT s = SETMAX s + 1
  #|thm SETMAX_LEMMA = |- SETMAX EMPTY[num] = 0 ∧ (∀ x : num, ∀ s : num -> bool, FINITE s ==> SETMAX (INSERT x s) = COND (IN x s) (SETMAX s) (MAX x (SETMAX s)))
  #|thm SETMAX_MEMBER = |- ∀ s : num -> bool, FINITE s ==> (∀ x : num, IN x s ==> x <= SETMAX s)
  #|thm SETMAX_THM = |- SETMAX EMPTY[num] = 0 ∧ (∀ x : num, ∀ s : num -> bool, FINITE s ==> SETMAX (INSERT x s) = MAX x (SETMAX s))
  #|thm SETMAX_UNION = |- ∀ s t : num -> bool, FINITE (UNION s t) ==> SETMAX (UNION s t) = MAX (SETMAX s) (SETMAX t)
  #|thm VARIANT_FINITE = |- ∀ s : num -> bool, FINITE s ==> ¬IN (VARIANT s) s
  #|thm VARIANT_THM = |- ∀ p : form, ¬IN (VARIANT (FV p)) (FV p)
  #|thm formsubst = [p : num, l : list(term), r : form, q : form, x : num, v : num -> term] |- formsubst v False = False ∧ formsubst v (Atom p l) = Atom p (MAP (termsubst v) l) ∧ formsubst v (`-->` q r) = `-->` (formsubst v q) (formsubst v r) ∧ formsubst v (`!!` x q) = LET (λ v' : num -> term, LET_END (LET (λ z : num, LET_END (`!!` z (formsubst (valmod (x, V z) v) q))) (COND (∃ y : num, IN y (FV (`!!` x q)) ∧ IN x (FVT (v' y))) (VARIANT (FV (formsubst v' q))) x))) (valmod (x, V x) v)
  #|thm FORMSUBST_TRIV = |- ∀ p : form, formsubst V p = p
  #|thm FORMSUBST_VALUATION = |- ∀ p : form, ∀ v v' : num -> term, (∀ x : num, IN x (FV p) ==> v' x = v x) ==> formsubst v' p = formsubst v p
  #|thm FORMSUBST_FV = |- ∀ p : form, ∀ i : num -> term, FV (formsubst i p) = GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (∃ y : num, IN y (FV p) ∧ IN x (FVT (i y))) x)
  #|thm HOLDS_FORMSUBST = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ p : form, ∀ i : num -> term, ∀ v : num -> 'A, holds M v (formsubst i p) <=> holds M (o (termval M v) i) p
  #|thm HOLDS_FORMSUBST1 = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ x : num, ∀ t : term, ∀ p : form, ∀ v : num -> 'A, holds M v (formsubst (valmod (x, t) V) p) <=> holds M (valmod (x, termval M v t) v) p
  #|thm HOLDS_RENAME = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ x y : num, ∀ p : form, ∀ v : num -> 'A, holds M v (formsubst (valmod (x, V y) V) p) <=> holds M (valmod (x, v y) v) p
  #|thm HOLDS_ALPHA_FORALL = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ x y : num, ∀ p : form, ∀ v : num -> 'A, ¬IN y (FV (`!!` x p)) ==> (holds M v (`!!` y (formsubst (valmod (x, V y) V) p)) <=> holds M v (`!!` x p))
  #|thm HOLDS_ALPHA_EXISTS = [M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ x y : num, ∀ p : form, ∀ v : num -> 'A, ¬IN y (FV (`??` x p)) ==> (holds M v (`??` y (formsubst (valmod (x, V y) V) p)) <=> holds M v (`??` x p))
  #|thm FORMSUBST_RENAME = |- ∀ p : form, ∀ x y : num, DELETE (FV (formsubst (valmod (x, V y) V) p)) y = DELETE (DELETE (FV p) x) y
  #|thm TERMSUBST_FUNCTIONS_TERM = |- ∀ t : term, ∀ i : num -> term, functions_term (termsubst i t) = UNION (functions_term t) (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ x : prod(num, num), SETSPEC `GEN%PVAR%1` (∃ y : num, IN y (FVT t) ∧ IN x (functions_term (i y))) x))
  #|thm FORMSUBST_FUNCTIONS_FORM = |- ∀ p : form, ∀ i : num -> term, functions_form (formsubst i p) = UNION (functions_form p) (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ x : prod(num, num), SETSPEC `GEN%PVAR%1` (∃ y : num, IN y (FV p) ∧ IN x (functions_term (i y))) x))
  #|thm FORMSUBST_FUNCTIONS_FORM_1 = |- ∀ x : num, ∀ t : term, ∀ p : form, IN x (FV p) ==> functions_form (formsubst (valmod (x, t) V) p) = UNION (functions_form p) (functions_term t)
  #|thm FORMSUBST_PREDICATES = |- ∀ p : form, ∀ i : num -> term, predicates_form (formsubst i p) = predicates_form p
  #|thm FORMSUBST_LANGUAGE_RENAME = [x : num, y : num, p : form] |- language (INSERT (formsubst (valmod (x, V y) V) p) EMPTY[form]) = language (INSERT p EMPTY[form])
  #|thm TERMVAL_FUNCTIONS = [M' : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool))] |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ t : term, (∀ f : num, ∀ zs : list('A), IN (f, LENGTH zs) (functions_term t) ==> Fun M f zs = Fun M' f zs) ==> (∀ v : num -> 'A, termval M v t = termval M' v t)
  #|thm HOLDS_FUNCTIONS = |- ∀ M M' : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ p : form, Dom M = Dom M' ∧ (∀ P : num, ∀ zs : list('A), Pred M P zs <=> Pred M' P zs) ∧ (∀ f : num, ∀ zs : list('A), IN (f, LENGTH zs) (functions_form p) ==> Fun M f zs = Fun M' f zs) ==> (∀ v : num -> 'A, holds M v p <=> holds M' v p)
  #|thm HOLDS_PREDICATES = |- ∀ M M' : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ p : form, Dom M = Dom M' ∧ (∀ f : num, ∀ zs : list('A), Fun M f zs = Fun M' f zs) ∧ (∀ P : num, ∀ zs : list('A), IN (P, LENGTH zs) (predicates_form p) ==> (Pred M P zs <=> Pred M' P zs)) ==> (∀ v : num -> 'A, holds M v p <=> holds M' v p)
  #|thm HOLDS_UCLOSE = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ x : num, ∀ p : form, (∀ v : num -> 'A, valuation M v ==> holds M v (`!!` x p)) <=> Dom M = EMPTY['A] ∨ (∀ v : num -> 'A, valuation M v ==> holds M v p)
  #|thm MODEL_DUPLICATE = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ fns preds : prod(num, num) -> bool, ∀ D : 'A -> bool, interpretation (fns, preds) M ∧ SUBSET (Dom M) D ∧ ¬(Dom M = EMPTY['A]) ==> (∃ M' : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (fns, preds) M' ∧ Dom M' = D ∧ (∀ s : form -> bool, SUBSET (functions s) fns ∧ SUBSET (predicates s) preds ==> (satisfies M' s <=> satisfies M s)))
  #|
  #|state pair_def (|- LIST_UNION['?1] = `@` (λ LIST_UNION : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> list('?1 -> bool) -> '?1 -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), LIST_UNION _v1 NIL['?1 -> bool] = EMPTY['?1] ∧ (∀ h : '?1 -> bool, ∀ t : list('?1 -> bool), LIST_UNION _v1 (CONS h t) = UNION h (LIST_UNION _v1 t))) (76, 73, 83, 84, 95, 85, 78, 73, 79, 78))
  #|state pair_def (|- _g_Logic_fol_2 = (λ a : num, _mk_term ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- _g_Logic_fol_3 = (λ a0 : num, λ a1 : list_g_Logic_fol_1, _mk_term ((λ a0 : num, λ a1 : recspace(num), CONSTR (SUC 0) a0 (FCONS a1 (λ n : num, BOTTOM[num]))) a0 (_dest_list_g_Logic_fol_1 a1))))
  #|state pair_def (|- _g_Logic_fol_4 = _mk_list_g_Logic_fol_1 (CONSTR (SUC (SUC 0)) (`@` (λ v : num, T)) (λ n : num, BOTTOM[num])))
  #|state pair_def (|- _g_Logic_fol_5 = (λ a0 : term, λ a1 : list_g_Logic_fol_1, _mk_list_g_Logic_fol_1 ((λ a0 a1 : recspace(num), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[num])))) (_dest_term a0) (_dest_list_g_Logic_fol_1 a1))))
  #|state pair_def (|- _g_Logic_fol_6 = (λ a0 : num, λ a1 : list(term), _g_Logic_fol_3 a0 (`@` (λ fn_ : list(term) -> list_g_Logic_fol_1, fn_ NIL[term] = _g_Logic_fol_4 ∧ (∀ a0 : term, ∀ a1 : list(term), fn_ (CONS a0 a1) = _g_Logic_fol_5 a0 (fn_ a1))) a1)))
  #|state pair_def (|- V = _g_Logic_fol_2)
  #|state pair_def (|- Fn = _g_Logic_fol_6)
  #|state pair_def (|- _g_Logic_fol_7 = _mk_form (CONSTR 0 (`@` (λ v : num, T), `@` (λ v : list(term), T)) (λ n : num, BOTTOM[prod(num, list(term))])))
  #|state pair_def (|- _g_Logic_fol_8 = (λ a0 : num, λ a1 : list(term), _mk_form ((λ a0 : num, λ a1 : list(term), CONSTR (SUC 0) (a0, a1) (λ n : num, BOTTOM[prod(num, list(term))])) a0 a1)))
  #|state pair_def (|- _g_Logic_fol_9 = (λ a0 a1 : form, _mk_form ((λ a0 a1 : recspace(prod(num, list(term))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(term), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(term))])))) (_dest_form a0) (_dest_form a1))))
  #|state pair_def (|- _g_Logic_fol_10 = (λ a0 : num, λ a1 : form, _mk_form ((λ a0 : num, λ a1 : recspace(prod(num, list(term))), CONSTR (SUC (SUC (SUC 0))) (a0, `@` (λ v : list(term), T)) (FCONS a1 (λ n : num, BOTTOM[prod(num, list(term))]))) a0 (_dest_form a1))))
  #|state pair_def (|- False = _g_Logic_fol_7)
  #|state pair_def (|- Atom = _g_Logic_fol_8)
  #|state pair_def (|- `-->` = _g_Logic_fol_9)
  #|state pair_def (|- `!!` = _g_Logic_fol_10)
  #|state pair_def Not_DEF
  #|state pair_def True_DEF
  #|state pair_def Or_DEF
  #|state pair_def And_DEF
  #|state pair_def Iff_DEF
  #|state pair_def Exists_DEF
  #|state pair_def (|- functions_term = `@` (λ functions_term : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> term -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), (∀ v : num, functions_term _v1 (V v) = EMPTY[prod(num, num)]) ∧ (∀ f : num, ∀ l : list(term), functions_term _v1 (Fn f l) = INSERT (f, LENGTH l) (LIST_UNION (MAP (functions_term _v1) l)))) (102, 117, 110, 99, 116, 105, 111, 110, 115, 95, 116, 101, 114, 109))
  #|state pair_def (|- functions_form = `@` (λ functions_form : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> form -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), functions_form _v1 False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), functions_form _v1 (Atom a l) = LIST_UNION (MAP functions_term l)) ∧ (∀ p q : form, functions_form _v1 (`-->` p q) = UNION (functions_form _v1 p) (functions_form _v1 q)) ∧ (∀ x : num, ∀ p : form, functions_form _v1 (`!!` x p) = functions_form _v1 p)) (102, 117, 110, 99, 116, 105, 111, 110, 115, 95, 102, 111, 114, 109))
  #|state pair_def (|- predicates_form = `@` (λ predicates_form : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))) -> form -> prod(num, num) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))), predicates_form _v1 False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), predicates_form _v1 (Atom a l) = INSERT (a, LENGTH l) EMPTY[prod(num, num)]) ∧ (∀ p q : form, predicates_form _v1 (`-->` p q) = UNION (predicates_form _v1 p) (predicates_form _v1 q)) ∧ (∀ x : num, ∀ p : form, predicates_form _v1 (`!!` x p) = predicates_form _v1 p)) (112, 114, 101, 100, 105, 99, 97, 116, 101, 115, 95, 102, 111, 114, 109))
  #|state pair_def functions
  #|state pair_def predicates
  #|state pair_def language
  #|state pair_def Dom_DEF
  #|state pair_def Fun_DEF
  #|state pair_def Pred_DEF
  #|state pair_def (|- FVT = `@` (λ FVT : prod(num, prod(num, num)) -> term -> num -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ x : num, FVT _v1 (V x) = INSERT x EMPTY[num]) ∧ (∀ f : num, ∀ l : list(term), FVT _v1 (Fn f l) = LIST_UNION (MAP (FVT _v1) l))) (70, 86, 84))
  #|state pair_def (|- FV = `@` (λ FV : prod(num, num) -> form -> num -> bool, ∀ _v1 : prod(num, num), FV _v1 False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), FV _v1 (Atom a l) = LIST_UNION (MAP FVT l)) ∧ (∀ p q : form, FV _v1 (`-->` p q) = UNION (FV _v1 p) (FV _v1 q)) ∧ (∀ x : num, ∀ p : form, FV _v1 (`!!` x p) = DELETE (FV _v1 p) x)) (70, 86))
  #|state pair_def (|- BV = `@` (λ BV : prod(num, num) -> form -> num -> bool, ∀ _v1 : prod(num, num), BV _v1 False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), BV _v1 (Atom a l) = EMPTY[num]) ∧ (∀ p q : form, BV _v1 (`-->` p q) = UNION (BV _v1 p) (BV _v1 q)) ∧ (∀ x : num, ∀ p : form, BV _v1 (`!!` x p) = INSERT x (BV _v1 p))) (66, 86))
  #|state pair_def valmod
  #|state pair_def valuation
  #|state pair_def (|- termval['?1] = `@` (λ termval : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> term -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, (∀ x : num, termval _v1 M v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termval _v1 M v (Fn f l) = Fun M f (MAP (termval _v1 M v) l))) (116, 101, 114, 109, 118, 97, 108))
  #|state pair_def (|- holds['?1] = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, holds _v1 M v False <=> F) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ a : num, ∀ l : list(term), holds _v1 M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ p q : form, holds _v1 M v (`-->` p q) <=> holds _v1 M v p ==> holds _v1 M v q) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ x : num, ∀ p : form, holds _v1 M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds _v1 M (valmod (x, a) v) p))) (104, 111, 108, 100, 115))
  #|state pair_def hold
  #|state pair_def satisfies
  #|state pair_def satisfiable
  #|state pair_def valid
  #|state pair_def entails
  #|state pair_def equivalent
  #|state pair_def interpretation
  #|state pair_def (|- termsubst = `@` (λ termsubst : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> term) -> term -> term, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ v : num -> term, (∀ x : num, termsubst _v1 v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termsubst _v1 v (Fn f l) = Fn f (MAP (termsubst _v1 v) l))) (116, 101, 114, 109, 115, 117, 98, 115, 116))
  #|state pair_def SETMAX
  #|state pair_def VARIANT
  #|state pair_def (|- formsubst = `@` (λ formsubst : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> term) -> form -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ v : num -> term, formsubst _v1 v False = False) ∧ (∀ p : num, ∀ v : num -> term, ∀ l : list(term), formsubst _v1 v (Atom p l) = Atom p (MAP (termsubst v) l)) ∧ (∀ q : form, ∀ v : num -> term, ∀ r : form, formsubst _v1 v (`-->` q r) = `-->` (formsubst _v1 v q) (formsubst _v1 v r)) ∧ (∀ q : form, ∀ x : num, ∀ v : num -> term, formsubst _v1 v (`!!` x q) = LET (λ v' : num -> term, LET_END (LET (λ z : num, LET_END (`!!` z (formsubst _v1 (valmod (x, V z) v) q))) (COND (∃ y : num, IN y (FV (`!!` x q)) ∧ IN x (FVT (v' y))) (VARIANT (FV (formsubst _v1 v' q))) x))) (valmod (x, V x) v))) (102, 111, 114, 109, 115, 117, 98, 115, 116))
  #|state spec ["LIST_UNION"] (|- ∃ LIST_UNION : list('?1 -> bool) -> '?1 -> bool, LIST_UNION NIL['?1 -> bool] = EMPTY['?1] ∧ (∀ h : '?1 -> bool, ∀ t : list('?1 -> bool), LIST_UNION (CONS h t) = UNION h (LIST_UNION t))) => (|- LIST_UNION NIL['?1 -> bool] = EMPTY['?1] ∧ (∀ h : '?1 -> bool, ∀ t : list('?1 -> bool), LIST_UNION (CONS h t) = UNION h (LIST_UNION t)))
  #|state spec ["functions_term"] (|- ∃ functions_term : term -> prod(num, num) -> bool, (∀ v : num, functions_term (V v) = EMPTY[prod(num, num)]) ∧ (∀ f : num, ∀ l : list(term), functions_term (Fn f l) = INSERT (f, LENGTH l) (LIST_UNION (MAP functions_term l)))) => functions_term
  #|state spec ["functions_form"] (|- ∃ functions_form : form -> prod(num, num) -> bool, functions_form False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), functions_form (Atom a l) = LIST_UNION (MAP functions_term l)) ∧ (∀ p q : form, functions_form (`-->` p q) = UNION (functions_form p) (functions_form q)) ∧ (∀ x : num, ∀ p : form, functions_form (`!!` x p) = functions_form p)) => (|- functions_form False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), functions_form (Atom a l) = LIST_UNION (MAP functions_term l)) ∧ (∀ p q : form, functions_form (`-->` p q) = UNION (functions_form p) (functions_form q)) ∧ (∀ x : num, ∀ p : form, functions_form (`!!` x p) = functions_form p))
  #|state spec ["predicates_form"] (|- ∃ predicates_form : form -> prod(num, num) -> bool, predicates_form False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), predicates_form (Atom a l) = INSERT (a, LENGTH l) EMPTY[prod(num, num)]) ∧ (∀ p q : form, predicates_form (`-->` p q) = UNION (predicates_form p) (predicates_form q)) ∧ (∀ x : num, ∀ p : form, predicates_form (`!!` x p) = predicates_form p)) => (|- predicates_form False = EMPTY[prod(num, num)] ∧ (∀ a : num, ∀ l : list(term), predicates_form (Atom a l) = INSERT (a, LENGTH l) EMPTY[prod(num, num)]) ∧ (∀ p q : form, predicates_form (`-->` p q) = UNION (predicates_form p) (predicates_form q)) ∧ (∀ x : num, ∀ p : form, predicates_form (`!!` x p) = predicates_form p))
  #|state spec ["FVT"] (|- ∃ FVT : term -> num -> bool, (∀ x : num, FVT (V x) = INSERT x EMPTY[num]) ∧ (∀ f : num, ∀ l : list(term), FVT (Fn f l) = LIST_UNION (MAP FVT l))) => FVT
  #|state spec ["FV"] (|- ∃ FV : form -> num -> bool, FV False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), FV (Atom a l) = LIST_UNION (MAP FVT l)) ∧ (∀ p q : form, FV (`-->` p q) = UNION (FV p) (FV q)) ∧ (∀ x : num, ∀ p : form, FV (`!!` x p) = DELETE (FV p) x)) => FV
  #|state spec ["BV"] (|- ∃ BV : form -> num -> bool, BV False = EMPTY[num] ∧ (∀ a : num, ∀ l : list(term), BV (Atom a l) = EMPTY[num]) ∧ (∀ p q : form, BV (`-->` p q) = UNION (BV p) (BV q)) ∧ (∀ x : num, ∀ p : form, BV (`!!` x p) = INSERT x (BV p))) => BV
  #|state spec ["termval"] (|- ∃ termval : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> term -> '?1, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, (∀ x : num, termval M v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termval M v (Fn f l) = Fun M f (MAP (termval M v) l))) => (|- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, (∀ x : num, termval M v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termval M v (Fn f l) = Fun M f (MAP (termval M v) l)))
  #|state spec ["holds"] (|- ∃ holds : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> form -> bool, (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, holds M v False <=> F) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ a : num, ∀ l : list(term), holds M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ p q : form, holds M v (`-->` p q) <=> holds M v p ==> holds M v q) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ x : num, ∀ p : form, holds M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds M (valmod (x, a) v) p))) => (|- (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, holds M v False <=> F) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ a : num, ∀ l : list(term), holds M v (Atom a l) <=> Pred M a (MAP (termval M v) l)) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ p q : form, holds M v (`-->` p q) <=> holds M v p ==> holds M v q) ∧ (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ x : num, ∀ p : form, holds M v (`!!` x p) <=> (∀ a : '?1, IN a (Dom M) ==> holds M (valmod (x, a) v) p)))
  #|state spec ["termsubst"] (|- ∃ termsubst : (num -> term) -> term -> term, ∀ v : num -> term, (∀ x : num, termsubst v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termsubst v (Fn f l) = Fn f (MAP (termsubst v) l))) => (|- ∀ v : num -> term, (∀ x : num, termsubst v (V x) = v x) ∧ (∀ f : num, ∀ l : list(term), termsubst v (Fn f l) = Fn f (MAP (termsubst v) l)))
  #|state spec ["formsubst"] (|- ∃ formsubst : (num -> term) -> form -> form, (∀ v : num -> term, formsubst v False = False) ∧ (∀ p : num, ∀ v : num -> term, ∀ l : list(term), formsubst v (Atom p l) = Atom p (MAP (termsubst v) l)) ∧ (∀ q : form, ∀ v : num -> term, ∀ r : form, formsubst v (`-->` q r) = `-->` (formsubst v q) (formsubst v r)) ∧ (∀ q : form, ∀ x : num, ∀ v : num -> term, formsubst v (`!!` x q) = LET (λ v' : num -> term, LET_END (LET (λ z : num, LET_END (`!!` z (formsubst (valmod (x, V z) v) q))) (COND (∃ y : num, IN y (FV (`!!` x q)) ∧ IN x (FVT (v' y))) (VARIANT (FV (formsubst v' q))) x))) (valmod (x, V x) v))) => (|- (∀ v : num -> term, formsubst v False = False) ∧ (∀ p : num, ∀ v : num -> term, ∀ l : list(term), formsubst v (Atom p l) = Atom p (MAP (termsubst v) l)) ∧ (∀ q : form, ∀ v : num -> term, ∀ r : form, formsubst v (`-->` q r) = `-->` (formsubst v q) (formsubst v r)) ∧ (∀ q : form, ∀ x : num, ∀ v : num -> term, formsubst v (`!!` x q) = LET (λ v' : num -> term, LET_END (LET (λ z : num, LET_END (`!!` z (formsubst (valmod (x, V z) v) q))) (COND (∃ y : num, IN y (FV (`!!` x q)) ∧ IN x (FVT (v' y))) (VARIANT (FV (formsubst v' q))) x))) (valmod (x, V x) v)))
  #|state ind_store ("term", 2) term_raw_INDUCT term_raw_RECURSION
  #|state ind_store ("form", 4) form_INDUCTION form_RECURSION
  #|state ind_type "enum Term { V(Num); Fn(Num, List[Term]) }" term_raw_INDUCT term_raw_RECURSION
  #|state ind_type "enum Form { False; Atom(Num, List[Term]); `-->`(Form, Form); `!!`(Num, Form) }" form_INDUCTION form_RECURSION
  #|state distinct "term" (|- (∀ a a0' : num, ∀ a1' : list(term), ¬(V a = Fn a0' a1')) ∧ (∀ a0' : term, ∀ a1' : list(term), ¬(NIL[term] = CONS a0' a1')))
  #|state distinct "form" form_DISTINCT
  #|state injective "term" (|- (∀ a a' : num, V a = V a' <=> a = a') ∧ (∀ a0 : num, ∀ a1 : list(term), ∀ a0' : num, ∀ a1' : list(term), Fn a0 a1 = Fn a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 : term, ∀ a1 : list(term), ∀ a0' : term, ∀ a1' : list(term), CONS a0 a1 = CONS a0' a1' <=> a0 = a0' ∧ a1 = a1'))
  #|state injective "form" form_INJ

///|
fn init {
  @theory.register_interface("Logic/fol", theory_interface)
}
