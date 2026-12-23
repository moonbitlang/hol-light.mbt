// Checked-in human-readable theory interface for Logic/unif.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/unif`.

///|
pub let theory_interface : String =
  #|theory "Logic/unif"
  #|
  #|type retval/0
  #|
  #|const OCC : list(prod(num, term)) -> num -> num -> bool
  #|const LOOPFREE : list(prod(num, term)) -> bool
  #|const loopcheck : list(prod(num, term)) -> num -> term -> bool
  #|const rightsubst : prod(num, term) -> prod(num, term) -> prod(num, term)
  #|const SOLVEC : prod(list(prod(num, term)), list(prod(num, term))) -> list(prod(num, term))
  #|const SOLVE : list(prod(num, term)) -> list(prod(num, term)) -> list(prod(num, term))
  #|const CONFLICTFREE : list(prod(num, term)) -> bool
  #|const _mk_retval : recspace(bool) -> retval
  #|const _dest_retval : retval -> recspace(bool)
  #|const _g_Logic_unif_1 : retval
  #|const _g_Logic_unif_2 : retval
  #|const _g_Logic_unif_3 : retval
  #|const TT : retval
  #|const FF : retval
  #|const Exception : retval
  #|const istriv : list(prod(num, term)) -> num -> term -> retval
  #|const EQV : list(prod('?1, term)) -> '?1 -> num -> bool
  #|const SUB1 : term -> term -> bool
  #|const termcases : (num -> '?1) -> (num -> list(term) -> '?1) -> term -> '?1
  #|const tpcases : (num -> list(term) -> num -> list(term) -> '?1) -> (num -> term -> '?1) -> (num -> list(term) -> num -> '?1) -> prod(term, term) -> '?1
  #|const MLEFT : prod(list(prod(num, term)), list(prod(term, term))) -> num
  #|const CRIGHT : prod(list(prod(num, term)), list(prod(term, term))) -> prod(list(prod(num, term)), list(prod(term, term))) -> bool
  #|const CALLORDER : prod(list(prod(num, term)), list(prod(term, term))) -> prod(list(prod(num, term)), list(prod(term, term))) -> bool
  #|const unify : prod(list(prod(num, term)), list(prod(term, term))) -> option(list(prod(num, term)))
  #|const unifies : (num -> term) -> list(prod(term, term)) -> bool
  #|const THE : option('?1) -> '?1
  #|const unifier : list(prod(num, term)) -> num -> term
  #|const Unifies : (num -> term) -> (form -> bool) -> bool
  #|const mgu : (form -> bool) -> num -> term
  #|const ismgu : (form -> bool) -> (num -> term) -> bool
  #|const renaming : (num -> term) -> bool
  #|
  #|def OCC = (λ _v1 : list(prod(num, term)), λ _v2 _v3 : num, ∃ t : term, MEM (_v2, t) _v1 ∧ IN _v3 (FVT t))
  #|def LOOPFREE = (λ _v1 : list(prod(num, term)), ∀ z : num, ¬TC (OCC _v1) z z)
  #|def loopcheck = `@` (λ loopcheck : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(prod(num, term)) -> num -> term -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∀ t : term, loopcheck _v1 env x t <=> (∃ y : num, IN y (FVT t) ∧ (y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck _v1 env x s))))) (108, 111, 111, 112, 99, 104, 101, 99, 107)
  #|def rightsubst = (λ _v1 _v2 : prod(num, term), (FST _v2, termsubst (λ z : num, COND (z = FST _v1) (SND _v1) (V z)) (SND _v2)))
  #|def SOLVEC = `@` (λ SOLVE : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(list(prod(num, term)), list(prod(num, term))) -> list(prod(num, term)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ pr : prod(list(prod(num, term)), list(prod(num, term))), SOLVE _v1 pr = COND (SND pr = NIL[prod(num, term)]) (FST pr) (SOLVE _v1 (CONS (HD (SND pr)) (MAP (rightsubst (HD (SND pr))) (FST pr)), MAP (rightsubst (HD (SND pr))) (TL (SND pr))))) (83, 79, 76, 86, 69, 67)
  #|def SOLVE = (λ _v1 _v2 : list(prod(num, term)), SOLVEC (_v1, _v2))
  #|def CONFLICTFREE = (λ _v1 : list(prod(num, term)), ∀ x : num, LENGTH (FILTER (GABS (λ f : prod(num, term) -> bool, ∀ y : num, ∀ s : term, GEQ (f (y, s)) (y = x))) _v1) <= 1)
  #|def _g_Logic_unif_1 = _mk_retval (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Logic_unif_2 = _mk_retval (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Logic_unif_3 = _mk_retval (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def TT = _g_Logic_unif_1
  #|def FF = _g_Logic_unif_2
  #|def Exception = _g_Logic_unif_3
  #|def istriv = `@` (λ istriv : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> list(prod(num, term)) -> num -> term -> retval, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∀ t : term, istriv _v1 env x t = COND (t = V x) TT (COND (∃ y : num, t = V y ∧ MEM y (MAP FST[num, term] env)) (istriv _v1 env x (ASSOC (`@` (λ y : num, t = V y ∧ MEM y (MAP FST[num, term] env))) env)) (COND (IN x (FVT t)) Exception (COND (∃ y : num, ∃ s : term, IN y (FVT t) ∧ MEM (y, s) env ∧ ¬(istriv _v1 env x s = FF)) Exception FF))))) (105, 115, 116, 114, 105, 118)
  #|def EQV['?1] = (λ _v1 : list(prod('?1, term)), λ _v2 : '?1, λ _v3 : num, MEM (_v2, V _v3) _v1)
  #|def SUB1 = (λ _v1 _v2 : term, ∃ f : num, ∃ args : list(term), _v2 = Fn f args ∧ MEM _v1 args)
  #|def termcases['?1] = `@` (λ termcases : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> '?1) -> (num -> list(term) -> '?1) -> term -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ cf : num -> list(term) -> '?1, ∀ cv : num -> '?1, ∀ v : num, termcases _v1 cv cf (V v) = cv v) ∧ (∀ cv : num -> '?1, ∀ cf : num -> list(term) -> '?1, ∀ f : num, ∀ args : list(term), termcases _v1 cv cf (Fn f args) = cf f args)) (116, 101, 114, 109, 99, 97, 115, 101, 115)
  #|def tpcases['?1] = (λ _v1 : num -> list(term) -> num -> list(term) -> '?1, λ _v2 : num -> term -> '?1, λ _v3 : num -> list(term) -> num -> '?1, λ _v4 : prod(term, term), termcases (λ v1 : num, termcases (λ v2 : num, _v2 v1 (V v2)) (λ f2 : num, λ args2 : list(term), _v2 v1 (Fn f2 args2)) (SND _v4)) (λ f1 : num, λ args1 : list(term), termcases (λ v2 : num, _v3 f1 args1 v2) (λ f2 : num, λ args2 : list(term), _v1 f1 args1 f2 args2) (SND _v4)) (FST _v4))
  #|def MLEFT = (λ _v1 : prod(list(prod(num, term)), list(prod(term, term))), CARD (UNION (FVT (Fn 0 (MAP FST[term, term] (SND _v1)))) (UNION (FVT (Fn 0 (MAP SND[term, term] (SND _v1)))) (UNION (FVT (Fn 0 (MAP SND[num, term] (FST _v1)))) (FVT (Fn 0 (MAP (o V FST[num, term]) (FST _v1))))))) - CARD (FVT (Fn 0 (MAP (o V FST[num, term]) (FST _v1)))))
  #|def CRIGHT = (λ _v1 _v2 : prod(list(prod(num, term)), list(prod(term, term))), LOOPFREE (FST _v2) ∧ FST _v1 = FST _v2 ∧ ((∃ f : num, ∃ args1 args2 : list(term), ∃ oth : list(prod(term, term)), LENGTH args1 = LENGTH args2 ∧ SND _v2 = CONS (Fn f args1, Fn f args2) oth ∧ SND _v1 = APPEND (ZIP args1 args2) oth) ∨ (∃ x : num, ∃ t : term, ∃ oth : list(prod(term, term)), SND _v2 = CONS (V x, t) oth ∧ (MEM x (MAP FST[num, term] (FST _v2)) ∧ SND _v1 = CONS (ASSOC x (FST _v2), t) oth ∨ ¬MEM x (MAP FST[num, term] (FST _v2)) ∧ istriv (FST _v2) x t = TT ∧ SND _v1 = oth)) ∨ (∃ x f : num, ∃ args : list(term), ∃ oth : list(prod(term, term)), SND _v2 = CONS (Fn f args, V x) oth ∧ SND _v1 = CONS (V x, Fn f args) oth)))
  #|def CALLORDER = (λ _v1 _v2 : prod(list(prod(num, term)), list(prod(term, term))), MEASURE MLEFT (FST _v1, SND _v1) (FST _v2, SND _v2) ∨ CRIGHT (FST _v1, SND _v1) (FST _v2, SND _v2))
  #|def unify = `@` (λ unify : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(list(prod(num, term)), list(prod(term, term))) -> option(list(prod(num, term))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ pr : prod(list(prod(num, term)), list(prod(term, term))), unify _v1 pr = COND (¬LOOPFREE (FST pr)) NONE[list(prod(num, term))] (COND (SND pr = NIL[prod(term, term)]) (SOME (FST pr)) (tpcases (λ f : num, λ fargs : list(term), λ g : num, λ gargs : list(term), COND (f = g ∧ LENGTH fargs = LENGTH gargs) (unify _v1 (FST pr, APPEND (ZIP fargs gargs) (TL (SND pr)))) NONE[list(prod(num, term))]) (λ x : num, λ t : term, COND (MEM x (MAP FST[num, term] (FST pr))) (unify _v1 (FST pr, CONS (ASSOC x (FST pr), t) (TL (SND pr)))) (COND (istriv (FST pr) x t = Exception) NONE[list(prod(num, term))] (COND (istriv (FST pr) x t = TT) (unify _v1 (FST pr, TL (SND pr))) (unify _v1 (CONS (x, t) (FST pr), TL (SND pr)))))) (λ f : num, λ args : list(term), λ x : num, unify _v1 (FST pr, CONS (V x, Fn f args) (TL (SND pr)))) (HD (SND pr))))) (117, 110, 105, 102, 121)
  #|def unifies = (λ _v1 : num -> term, λ _v2 : list(prod(term, term)), ALL (GABS (λ f : prod(term, term) -> bool, ∀ s t : term, GEQ (f (s, t)) (termsubst _v1 s = termsubst _v1 t))) _v2)
  #|def THE['?1] = `@` (λ THE : prod(num, prod(num, num)) -> option('?1) -> '?1, ∀ _v1 : prod(num, prod(num, num)), ∀ x : '?1, THE _v1 (SOME x) = x) (84, 72, 69)
  #|def unifier = (λ _v1 : list(prod(num, term)), LET (λ sol : list(prod(num, term)), LET_END (ITLIST valmod[num, term] sol V)) (SOLVE NIL[prod(num, term)] _v1))
  #|def Unifies = (λ _v1 : num -> term, λ _v2 : form -> bool, ∀ p q : form, IN p _v2 ∧ IN q _v2 ==> formsubst _v1 p = formsubst _v1 q)
  #|def mgu = (λ _v1 : form -> bool, `@` (λ i : num -> term, Unifies i _v1 ∧ (∀ j : num -> term, Unifies j _v1 ==> (∀ p : form, qfree p ==> formsubst j p = formsubst j (formsubst i p)))))
  #|def ismgu = (λ _v1 : form -> bool, λ _v2 : num -> term, Unifies _v2 _v1 ∧ (∀ j : num -> term, Unifies j _v1 ==> (∃ k : num -> term, termsubst j = o (termsubst k) (termsubst _v2))))
  #|def renaming = (λ _v1 : num -> term, ∃ j : num -> term, o (termsubst j) (termsubst _v1) = I[term] ∧ o (termsubst _v1) (termsubst j) = I[term])
  #|
  #|thm LEFT_AND_EX_THM = |- ∀ P : '?1 -> bool, ∀ Q : bool, ∀ l : list('?1), EX P l ∧ Q <=> EX (λ x : '?1, P x ∧ Q) l
  #|thm EX_ADHOC = [P : '?1 -> bool, Q : '?1 -> bool, R : '?1 -> bool] |- ∀ l : list('?1), (∀ x : '?1, ¬P x ==> (Q x <=> R x)) ==> ¬EX P l ==> (EX Q l <=> EX R l)
  #|thm ALL_ADHOC = [f : '?1 -> bool, g : '?1 -> bool] |- ∀ l : list('?1), ALL (λ x : '?1, f x <=> g x) l ==> (EX f l <=> EX g l)
  #|thm WF_FINITE_LEMMA = |- ∀ `<<` : 'A -> 'A -> bool, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, ¬TC `<<` x x) ∧ (∀ x y : 'A, `<<` x y ==> IN y s) ==> WF `<<`
  #|thm TC_REV = [R : 'A -> 'A -> bool] |- ∀ x y : 'A, TC (λ u v : 'A, R v u) x y <=> TC R y x
  #|thm WF_DISJ = [R : 'A -> 'A -> bool, S : 'A -> 'A -> bool] |- WF R ∧ WF (λ x y : 'A, ∃ z : 'A, S x z ∧ RTC R z y) ==> WF (λ x y : 'A, R x y ∨ S x y)
  #|thm WF_ALTERNATION = [S : 'A -> 'A -> bool, R : 'A -> 'A -> bool, P : 'A -> 'A -> bool] |- WF (λ x y : 'A, R x y ∨ S x y) ∧ (∀ x y z : 'A, ¬(P x y ∧ P y z)) ==> WF (GABS (λ f : prod('A, 'A) -> prod('A, 'A) -> bool, ∀ x1 y1 : 'A, GEQ (f (x1, y1)) (GABS (λ f : prod('A, 'A) -> bool, ∀ x2 y2 : 'A, GEQ (f (x2, y2)) (S x1 x2 ∧ S y1 y2 ∨ R x1 x2 ∧ y1 = y2 ∨ P x2 y2 ∧ x1 = y2 ∧ x2 = y1)))))
  #|thm MULTISET_FILTEREQ = [a : 'A, l : list('A)] |- multiplicity (multiset (λ x : 'A, LENGTH (FILTER (`=` x) l))) a = LENGTH (FILTER (`=` a) l)
  #|thm WF_MULTIZIP = [R : 'A -> 'A -> bool] |- WF R ==> WF (λ l1 l2 : list('A), ∃ h : 'A, ∃ t l0 : list('A), l2 = CONS h t ∧ l1 = APPEND l0 t ∧ (∀ k : 'A, MEM k l0 ==> R k h))
  #|thm WF_MEASURE_OR_NONINC = |- ∀ R : 'A -> 'A -> bool, ∀ m : 'A -> num, WF R ∧ (∀ x y : 'A, R x y ==> m x <= m y) ==> WF (λ x y : 'A, MEASURE m x y ∨ R x y)
  #|thm WF_PROJ_EQ = [P : 'A -> bool, R : 'A -> 'B -> 'B -> bool] |- (∀ x : 'A, P x ==> WF (R x)) ==> WF (GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> bool, ∀ x' : 'A, ∀ y' : 'B, GEQ (f (x', y')) (GABS (λ f : prod('A, 'B) -> bool, ∀ x : 'A, ∀ y : 'B, GEQ (f (x, y)) (P x ∧ x' = x ∧ R x y' y)))))
  #|thm OCC = |- ∀ x : num, ∀ env : list(prod(num, term)), ∀ y : num, OCC env x y <=> (∃ t : term, MEM (x, t) env ∧ IN y (FVT t))
  #|thm LOOPFREE = |- ∀ env : list(prod(num, term)), LOOPFREE env <=> (∀ z : num, ¬TC (OCC env) z z)
  #|thm LOOP_BREAK = |- ∀ env : list(prod(num, term)), ∀ x : num, ∀ t : term, ∀ u v : num, TC (OCC (CONS (x, t) env)) u v ∧ ¬TC (OCC env) u v ==> (∃ y : num, RTC (OCC env) u x ∧ IN y (FVT t) ∧ RTC (OCC env) y v)
  #|thm LOOPFREE_PRESERVE = [x : num, t : term, env : list(prod(num, term))] |- LOOPFREE env ∧ ¬(∃ y : num, IN y (FVT t) ∧ RTC (OCC env) y x) ==> LOOPFREE (CONS (x, t) env)
  #|thm LOOPFREE_PRESERVE_EQ = [t : term, env : list(prod(num, term)), x : num] |- LOOPFREE env ==> (LOOPFREE (CONS (x, t) env) <=> ¬(∃ y : num, IN y (FVT t) ∧ RTC (OCC env) y x))
  #|thm LOOPFREE_WF = |- ∀ env : list(prod(num, term)), LOOPFREE env ==> WF (λ x y : num, OCC env y x)
  #|thm LOOPFREE_WF_TERM = |- ∀ env : list(prod(num, term)), LOOPFREE env ==> WF (λ s t : term, ∃ y : num, IN y (FVT t) ∧ MEM (y, s) env)
  #|thm LOOPCHECK_EXISTS = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∃ loopcheck : term -> bool, ∀ t : term, loopcheck t <=> (∃ y : num, IN y (FVT t) ∧ (y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck s))))
  #|thm loopcheck_raw = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∀ t : term, loopcheck env x t <=> (∃ y : num, IN y (FVT t) ∧ (y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck env x s))))
  #|thm loopcheck = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∀ x y : num, loopcheck env x (V y) <=> y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck env x s)) ∧ (∀ f : num, ∀ args : list(term), loopcheck env x (Fn f args) <=> EX (loopcheck env x) args)
  #|thm LOOPCHECK = |- ∀ env : list(prod(num, term)), ∀ x : num, ∀ t : term, LOOPFREE env ==> (loopcheck env x t <=> ¬LOOPFREE (CONS (x, t) env))
  #|thm rightsubst = |- ∀ y x : num, ∀ t s : term, rightsubst (x, t) (y, s) = (y, termsubst (λ z : num, COND (z = x) t (V z)) s)
  #|thm SOLVE_EXISTS = |- ∃ SOLVE : prod(list(prod(num, term)), list(prod(num, term))) -> list(prod(num, term)), ∀ pr : prod(list(prod(num, term)), list(prod(num, term))), SOLVE pr = COND (SND pr = NIL[prod(num, term)]) (FST pr) (SOLVE (CONS (HD (SND pr)) (MAP (rightsubst (HD (SND pr))) (FST pr)), MAP (rightsubst (HD (SND pr))) (TL (SND pr))))
  #|thm SOLVEC_RAW = |- ∀ pr : prod(list(prod(num, term)), list(prod(num, term))), SOLVEC pr = COND (SND pr = NIL[prod(num, term)]) (FST pr) (SOLVEC (CONS (HD (SND pr)) (MAP (rightsubst (HD (SND pr))) (FST pr)), MAP (rightsubst (HD (SND pr))) (TL (SND pr))))
  #|thm `SOLVE#v1` = |- ∀ sol uns : list(prod(num, term)), SOLVE sol uns = SOLVEC (sol, uns)
  #|thm SOLVE = |- (∀ sol : list(prod(num, term)), SOLVE sol NIL[prod(num, term)] = sol) ∧ (∀ sol : list(prod(num, term)), ∀ p : prod(num, term), ∀ oth : list(prod(num, term)), SOLVE sol (CONS p oth) = SOLVE (CONS p (MAP (rightsubst p) sol)) (MAP (rightsubst p) oth))
  #|thm CONFLICTFREE = |- ∀ l : list(prod(num, term)), CONFLICTFREE l <=> (∀ x : num, LENGTH (FILTER (GABS (λ f : prod(num, term) -> bool, ∀ y : num, ∀ s : term, GEQ (f (y, s)) (y = x))) l) <= 1)
  #|thm SOLVE_PRESERVES_LOOPFREE_LEMMA = |- ∀ p : prod(num, term), ∀ oth : list(prod(num, term)), ∀ x y : num, TC (OCC (MAP (rightsubst p) oth)) x y ==> TC (OCC (CONS p oth)) x y
  #|thm SOLVE_PRESERVES_LOOPFREE = |- ∀ p : prod(num, term), ∀ oth : list(prod(num, term)), LOOPFREE (CONS p oth) ==> LOOPFREE (MAP (rightsubst p) oth)
  #|thm SOLVE_PRESERVES_CONFLICTFREE_LEMMA = |- ∀ p : prod(num, term), ∀ x : num, o (GABS (λ f : prod(num, term) -> bool, ∀ y : num, ∀ s : term, GEQ (f (y, s)) (y = x))) (rightsubst p) = GABS (λ f : prod(num, term) -> bool, ∀ y : num, ∀ s : term, GEQ (f (y, s)) (y = x))
  #|thm SOLVE_PRESERVES_CONFLICTFREE = [sol : list(prod(num, term)), p : prod(num, term), oth : list(prod(num, term))] |- CONFLICTFREE (APPEND sol (CONS p oth)) ==> CONFLICTFREE (APPEND (CONS p (MAP (rightsubst p) sol)) (MAP (rightsubst p) oth))
  #|thm SOLVE_PRESERVES_DEFREE = [sol : list(prod(num, term)), p : prod(num, term), oth : list(prod(num, term))] |- LOOPFREE (CONS p oth) ∧ (∀ x y : num, ∀ s t : term, MEM (x, t) sol ∧ MEM (y, s) (APPEND sol (CONS p oth)) ==> ¬IN x (FVT s)) ==> (∀ x y : num, ∀ s t : term, MEM (x, t) (CONS p (MAP (rightsubst p) sol)) ∧ MEM (y, s) (APPEND (CONS p (MAP (rightsubst p) sol)) (MAP (rightsubst p) oth)) ==> ¬IN x (FVT s))
  #|thm SOLVE_PRESERVES_UNIFIERS = [sol : list(prod(num, term)), p : prod(num, term), oth : list(prod(num, term)), i : num -> term] |- (∀ x : num, ∀ t : term, MEM (x, t) (APPEND sol (CONS p oth)) ==> i x = termsubst i t) <=> (∀ x : num, ∀ t : term, MEM (x, t) (APPEND (CONS p (MAP (rightsubst p) sol)) (MAP (rightsubst p) oth)) ==> i x = termsubst i t)
  #|thm SOLVE_WORKS_GENERAL = |- ∀ n : num, ∀ env sol : list(prod(num, term)), LENGTH env = n ∧ LOOPFREE env ∧ CONFLICTFREE (APPEND sol env) ∧ (∀ x y : num, ∀ s t : term, MEM (x, t) sol ∧ MEM (y, s) (APPEND sol env) ==> ¬IN x (FVT s)) ==> CONFLICTFREE (SOLVE sol env) ∧ (∀ i : num -> term, (∀ x : num, ∀ t : term, MEM (x, t) (APPEND sol env) ==> i x = termsubst i t) <=> (∀ x : num, ∀ t : term, MEM (x, t) (SOLVE sol env) ==> i x = termsubst i t)) ∧ (∀ x y : num, ∀ s t : term, MEM (x, t) (SOLVE sol env) ∧ MEM (y, s) (SOLVE sol env) ==> ¬IN x (FVT s))
  #|thm SOLVE_WORKS = |- ∀ env : list(prod(num, term)), LOOPFREE env ∧ CONFLICTFREE env ==> CONFLICTFREE (SOLVE NIL[prod(num, term)] env) ∧ (∀ i : num -> term, (∀ x : num, ∀ t : term, MEM (x, t) env ==> i x = termsubst i t) <=> (∀ x : num, ∀ t : term, MEM (x, t) (SOLVE NIL[prod(num, term)] env) ==> i x = termsubst i t)) ∧ (∀ x y : num, ∀ s t : term, MEM (x, t) (SOLVE NIL[prod(num, term)] env) ∧ MEM (y, s) (SOLVE NIL[prod(num, term)] env) ==> ¬IN x (FVT s))
  #|thm retval_INDUCT = |- ∀ P : retval -> bool, P TT ∧ P FF ∧ P Exception ==> (∀ x : retval, P x)
  #|thm retval_RECURSION = |- ∀ f0 f1 f2 : 'Z, ∃ fn_ : retval -> 'Z, fn_ TT = f0 ∧ fn_ FF = f1 ∧ fn_ Exception = f2
  #|thm retval_DISTINCT = |- ¬(TT = FF) ∧ ¬(TT = Exception) ∧ ¬(FF = Exception)
  #|thm ISTRIV_EXISTS = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∃ istriv : term -> retval, ∀ t : term, istriv t = COND (t = V x) TT (COND (∃ y : num, t = V y ∧ MEM y (MAP FST[num, term] env)) (istriv (ASSOC (`@` (λ y : num, t = V y ∧ MEM y (MAP FST[num, term] env))) env)) (COND (IN x (FVT t)) Exception (COND (∃ y : num, ∃ s : term, IN y (FVT t) ∧ MEM (y, s) env ∧ ¬(istriv s = FF)) Exception FF))))
  #|thm istriv_raw = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∀ t : term, istriv env x t = COND (t = V x) TT (COND (∃ y : num, t = V y ∧ MEM y (MAP FST[num, term] env)) (istriv env x (ASSOC (`@` (λ y : num, t = V y ∧ MEM y (MAP FST[num, term] env))) env)) (COND (IN x (FVT t)) Exception (COND (∃ y : num, ∃ s : term, IN y (FVT t) ∧ MEM (y, s) env ∧ ¬(istriv env x s = FF)) Exception FF))))
  #|thm istriv = |- ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∀ x y : num, istriv env x (V y) = COND (y = x) TT (COND (MEM y (MAP FST[num, term] env)) (istriv env x (ASSOC y env)) FF)) ∧ (∀ f : num, ∀ args : list(term), istriv env x (Fn f args) = COND (EX (λ a : term, ¬(istriv env x a = FF)) args) Exception FF)
  #|thm EQV = |- ∀ x : '?1, ∀ y : num, ∀ env : list(prod('?1, term)), EQV env x y <=> MEM (x, V y) env
  #|thm EQV_IMP_OCC = |- ∀ env : list(prod(num, term)), ∀ x y : num, EQV env x y ==> OCC env x y
  #|thm ISTRIV_WORKS = |- ∀ env : list(prod(num, term)), ∀ x : num, ∀ t : term, LOOPFREE env ∧ CONFLICTFREE env ==> istriv env x t = COND (∃ y : num, t = V y ∧ RTC (EQV env) y x) TT (COND (∃ y : num, IN y (FVT t) ∧ RTC (OCC env) y x) Exception FF)
  #|thm SUB1 = |- ∀ t s : term, SUB1 s t <=> (∃ f : num, ∃ args : list(term), t = Fn f args ∧ MEM s args)
  #|thm WF_SUB1 = |- WF SUB1
  #|thm RTC_SUB1 = |- ∀ x : num, ∀ t : term, RTC SUB1 (V x) t <=> IN x (FVT t)
  #|thm WF_SUBCOMPONENT = [env : list(prod(num, term))] |- LOOPFREE env ==> WF (λ s t : term, ∃ x : num, MEM (x, s) env ∧ RTC SUB1 (V x) t)
  #|thm WF_DESCENT = [env : list(prod(num, term))] |- LOOPFREE env ==> WF (λ s t : term, (∃ x : num, t = V x ∧ MEM (x, s) env) ∨ (∃ f : num, ∃ args : list(term), t = Fn f args ∧ MEM s args))
  #|thm termcases = [v : num, cv : num -> '?1, cf : num -> list(term) -> '?1, f : num, args : list(term)] |- termcases cv cf (V v) = cv v ∧ termcases cv cf (Fn f args) = cf f args
  #|thm tpcases_def = |- ∀ c2 : num -> term -> '?1, ∀ c3 : num -> list(term) -> num -> '?1, ∀ c1 : num -> list(term) -> num -> list(term) -> '?1, ∀ t2 t1 : term, tpcases c1 c2 c3 (t1, t2) = termcases (λ v1 : num, termcases (λ v2 : num, c2 v1 (V v2)) (λ f2 : num, λ args2 : list(term), c2 v1 (Fn f2 args2)) t2) (λ f1 : num, λ args1 : list(term), termcases (λ v2 : num, c3 f1 args1 v2) (λ f2 : num, λ args2 : list(term), c1 f1 args1 f2 args2) t2) t1
  #|thm tpcases = [f2 : num, args2 : list(term), v1 : num, t2 : term, c1 : num -> list(term) -> num -> list(term) -> '?1, c2 : num -> term -> '?1, c3 : num -> list(term) -> num -> '?1, f1 : num, args1 : list(term), v2 : num] |- tpcases c1 c2 c3 (Fn f1 args1, Fn f2 args2) = c1 f1 args1 f2 args2 ∧ tpcases c1 c2 c3 (V v1, t2) = c2 v1 t2 ∧ tpcases c1 c2 c3 (Fn f1 args1, V v2) = c3 f1 args1 v2
  #|thm MLEFT = |- ∀ eqs : list(prod(term, term)), ∀ env : list(prod(num, term)), MLEFT (env, eqs) = CARD (UNION (FVT (Fn 0 (MAP FST[term, term] eqs))) (UNION (FVT (Fn 0 (MAP SND[term, term] eqs))) (UNION (FVT (Fn 0 (MAP SND[num, term] env))) (FVT (Fn 0 (MAP (o V FST[num, term]) env)))))) - CARD (FVT (Fn 0 (MAP (o V FST[num, term]) env)))
  #|thm CRIGHT = |- ∀ env' env : list(prod(num, term)), ∀ eqs eqs' : list(prod(term, term)), CRIGHT (env', eqs') (env, eqs) <=> LOOPFREE env ∧ env' = env ∧ ((∃ f : num, ∃ args1 args2 : list(term), ∃ oth : list(prod(term, term)), LENGTH args1 = LENGTH args2 ∧ eqs = CONS (Fn f args1, Fn f args2) oth ∧ eqs' = APPEND (ZIP args1 args2) oth) ∨ (∃ x : num, ∃ t : term, ∃ oth : list(prod(term, term)), eqs = CONS (V x, t) oth ∧ (MEM x (MAP FST[num, term] env) ∧ eqs' = CONS (ASSOC x env, t) oth ∨ ¬MEM x (MAP FST[num, term] env) ∧ istriv env x t = TT ∧ eqs' = oth)) ∨ (∃ x f : num, ∃ args : list(term), ∃ oth : list(prod(term, term)), eqs = CONS (Fn f args, V x) oth ∧ eqs' = CONS (V x, Fn f args) oth))
  #|thm CALLORDER = |- ∀ env' : list(prod(num, term)), ∀ eqs' : list(prod(term, term)), ∀ env : list(prod(num, term)), ∀ eqs : list(prod(term, term)), CALLORDER (env', eqs') (env, eqs) <=> MEASURE MLEFT (env', eqs') (env, eqs) ∨ CRIGHT (env', eqs') (env, eqs)
  #|thm PAIRED_ETA_THM = |- ∀ g : prod('A, 'B) -> 'C, GABS (λ f : prod('A, 'B) -> 'C, ∀ p1 : 'A, ∀ p2 : 'B, GEQ (f (p1, p2)) (g (p1, p2))) = g
  #|thm WF_CRIGHT = |- WF CRIGHT
  #|thm WF_CALLORDER = |- WF CALLORDER
  #|thm UNIFY_EXISTS_RAW = |- ∃ unify : prod(list(prod(num, term)), list(prod(term, term))) -> option(list(prod(num, term))), ∀ pr : prod(list(prod(num, term)), list(prod(term, term))), unify pr = COND (¬LOOPFREE (FST pr)) NONE[list(prod(num, term))] (COND (SND pr = NIL[prod(term, term)]) (SOME (FST pr)) (tpcases (λ f : num, λ fargs : list(term), λ g : num, λ gargs : list(term), COND (f = g ∧ LENGTH fargs = LENGTH gargs) (unify (FST pr, APPEND (ZIP fargs gargs) (TL (SND pr)))) NONE[list(prod(num, term))]) (λ x : num, λ t : term, COND (MEM x (MAP FST[num, term] (FST pr))) (unify (FST pr, CONS (ASSOC x (FST pr), t) (TL (SND pr)))) (COND (istriv (FST pr) x t = Exception) NONE[list(prod(num, term))] (COND (istriv (FST pr) x t = TT) (unify (FST pr, TL (SND pr))) (unify (CONS (x, t) (FST pr), TL (SND pr)))))) (λ f : num, λ args : list(term), λ x : num, unify (FST pr, CONS (V x, Fn f args) (TL (SND pr)))) (HD (SND pr))))
  #|thm unify_raw = |- ∀ pr : prod(list(prod(num, term)), list(prod(term, term))), unify pr = COND (¬LOOPFREE (FST pr)) NONE[list(prod(num, term))] (COND (SND pr = NIL[prod(term, term)]) (SOME (FST pr)) (tpcases (λ f : num, λ fargs : list(term), λ g : num, λ gargs : list(term), COND (f = g ∧ LENGTH fargs = LENGTH gargs) (unify (FST pr, APPEND (ZIP fargs gargs) (TL (SND pr)))) NONE[list(prod(num, term))]) (λ x : num, λ t : term, COND (MEM x (MAP FST[num, term] (FST pr))) (unify (FST pr, CONS (ASSOC x (FST pr), t) (TL (SND pr)))) (COND (istriv (FST pr) x t = Exception) NONE[list(prod(num, term))] (COND (istriv (FST pr) x t = TT) (unify (FST pr, TL (SND pr))) (unify (CONS (x, t) (FST pr), TL (SND pr)))))) (λ f : num, λ args : list(term), λ x : num, unify (FST pr, CONS (V x, Fn f args) (TL (SND pr)))) (HD (SND pr))))
  #|thm unify = [g : num, gargs : list(term), t : term, env : list(prod(num, term)), x : num, f : num, fargs : list(term), oth : list(prod(term, term))] |- LOOPFREE env ==> unify (env, CONS (Fn f fargs, Fn g gargs) oth) = COND (f = g ∧ LENGTH fargs = LENGTH gargs) (unify (env, APPEND (ZIP fargs gargs) oth)) NONE[list(prod(num, term))] ∧ unify (env, CONS (V x, t) oth) = COND (MEM x (MAP FST[num, term] env)) (unify (env, CONS (ASSOC x env, t) oth)) (COND (istriv env x t = Exception) NONE[list(prod(num, term))] (COND (istriv env x t = TT) (unify (env, oth)) (unify (CONS (x, t) env, oth)))) ∧ unify (env, CONS (Fn f fargs, V x) oth) = unify (env, CONS (V x, Fn f fargs) oth)
  #|thm unifies = |- ∀ i : num -> term, ∀ l : list(prod(term, term)), unifies i l <=> ALL (GABS (λ f : prod(term, term) -> bool, ∀ s t : term, GEQ (f (s, t)) (termsubst i s = termsubst i t))) l
  #|thm OPTION_DISTINCT = |- ∀ a' : 'A, ¬(NONE['A] = SOME a')
  #|thm OPTION_INJ = |- ∀ a a' : 'A, SOME a = SOME a' <=> a = a'
  #|thm TC_SUB1_IRREFL = |- ∀ s t : term, TC SUB1 s t ==> ¬(s = t)
  #|thm UNIFY_OCCURS = |- ∀ env : list(prod(num, term)), ∀ i : num -> term, ALL (GABS (λ f : prod(num, term) -> bool, ∀ x : num, ∀ t : term, GEQ (f (x, t)) (i x = termsubst i t))) env ==> (∀ x y : num, RTC (OCC env) x y ==> RTC SUB1 (i y) (i x))
  #|thm UNIFY_OCCURS_PROPER = |- ∀ env : list(prod(num, term)), ∀ i : num -> term, ALL (GABS (λ f : prod(num, term) -> bool, ∀ x : num, ∀ t : term, GEQ (f (x, t)) (i x = termsubst i t))) env ==> (∀ x y : num, RTC (OCC env) x y ==> RTC (EQV env) x y ∨ TC SUB1 (i y) (i x))
  #|thm GOODLOOP_UNIFIABLE = |- ∀ env : list(prod(num, term)), ∀ x : num, ∀ t : term, LOOPFREE env ∧ CONFLICTFREE env ∧ istriv env x t = TT ==> (∀ i : num -> term, unifies i (CONS (V x, t) (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env)) <=> unifies i (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env))
  #|thm BADLOOP_UNUNIFIABLE = |- ∀ env : list(prod(num, term)), ∀ x : num, ∀ t : term, LOOPFREE env ∧ CONFLICTFREE env ∧ istriv env x t = Exception ==> (∀ i : num -> term, ¬unifies i (CONS (V x, t) (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env)))
  #|thm UNIFY_WORKS_RAW = |- ∀ pr : prod(list(prod(num, term)), list(prod(term, term))), LOOPFREE (FST pr) ∧ CONFLICTFREE (FST pr) ==> (unify pr = NONE[list(prod(num, term))] ==> (∀ i : num -> term, ¬unifies i (APPEND (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) (FST pr)) (SND pr)))) ∧ (∀ ans : list(prod(num, term)), unify pr = SOME ans ==> LOOPFREE ans ∧ CONFLICTFREE ans ∧ (∀ i : num -> term, unifies i (APPEND (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) (FST pr)) (SND pr)) <=> unifies i (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) ans)))
  #|thm THE = [x : '?1] |- THE (SOME x) = x
  #|thm unifier = |- ∀ env : list(prod(num, term)), unifier env = LET (λ sol : list(prod(num, term)), LET_END (ITLIST valmod[num, term] sol V)) (SOLVE NIL[prod(num, term)] env)
  #|thm ITLIST_VALMOD_LEMMA = |- ∀ env : list(prod(num, term)), ∀ x : num, CONFLICTFREE env ==> (∀ t : term, ITLIST valmod[num, term] env V x = t <=> MEM (x, t) env ∨ t = V x ∧ ¬MEM x (MAP FST[num, term] env))
  #|thm UNIFIER_WORKS = |- ∀ env : list(prod(num, term)), LOOPFREE env ∧ CONFLICTFREE env ==> unifies (unifier env) (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env)
  #|thm UNIFIER_MGU = |- ∀ env : list(prod(num, term)), LOOPFREE env ∧ CONFLICTFREE env ==> (∀ i : num -> term, unifies i (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env) ==> termsubst i = o (termsubst i) (termsubst (ITLIST valmod[num, term] env V)))
  #|thm UNIFY_WORKS = [ans : list(prod(num, term))] |- ∀ env : list(prod(num, term)), ∀ eqs : list(prod(term, term)), LOOPFREE env ∧ CONFLICTFREE env ==> (unify (env, eqs) = NONE[list(prod(num, term))] ==> (∀ i : num -> term, ¬unifies i (APPEND (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env) eqs))) ∧ (unify (env, eqs) = SOME ans ==> LOOPFREE ans ∧ CONFLICTFREE ans ∧ unifies (unifier ans) (APPEND (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env) eqs) ∧ (∀ i : num -> term, unifies i (APPEND (MAP (GABS (λ f : prod(num, term) -> prod(term, term), ∀ x : num, ∀ t : term, GEQ (f (x, t)) (V x, t))) env) eqs) ==> termsubst i = o (termsubst i) (termsubst (unifier ans))))
  #|thm UNIFY_WORKS_SIMPLE = [ans : list(prod(num, term))] |- ∀ eqs : list(prod(term, term)), (unify (NIL[prod(num, term)], eqs) = NONE[list(prod(num, term))] ==> (∀ i : num -> term, ¬unifies i eqs)) ∧ (unify (NIL[prod(num, term)], eqs) = SOME ans ==> LOOPFREE ans ∧ CONFLICTFREE ans ∧ unifies (unifier ans) eqs ∧ (∀ i : num -> term, unifies i eqs ==> termsubst i = o (termsubst i) (termsubst (unifier ans))))
  #|thm Unifies_DEF = |- ∀ s : form -> bool, ∀ i : num -> term, Unifies i s <=> (∀ p q : form, IN p s ∧ IN q s ==> formsubst i p = formsubst i q)
  #|thm UNIFIES = [s : form -> bool, i : num -> term] |- Unifies i s <=> (∃ q : form, ∀ p : form, IN p s ==> formsubst i p = q)
  #|thm UNIFIER_FORMPAIR_TERMLIST = |- ∀ p q : form, qfree p ∧ qfree q ==> (∃ l : list(prod(term, term)), ∀ i : num -> term, formsubst i p = formsubst i q <=> unifies i l)
  #|thm UNIFIER_SUBTERMS = |- ∀ A : form -> bool, FINITE A ∧ (∀ p : form, IN p A ==> qfree p) ==> (∃ l : list(prod(term, term)), ∀ i : num -> term, Unifies i A <=> unifies i l)
  #|thm MGU_EXISTS = [s : form -> bool] |- FINITE s ∧ (∀ p : form, IN p s ==> qfree p) ==> ((∃ i : num -> term, Unifies i s) <=> (∃ i : num -> term, Unifies i s ∧ (∀ j : num -> term, Unifies j s ==> (∀ p : form, qfree p ==> formsubst j p = formsubst j (formsubst i p)))))
  #|thm mgu = |- ∀ s : form -> bool, mgu s = `@` (λ i : num -> term, Unifies i s ∧ (∀ j : num -> term, Unifies j s ==> (∀ p : form, qfree p ==> formsubst j p = formsubst j (formsubst i p))))
  #|thm MGU = |- ∀ s : form -> bool, FINITE s ∧ (∀ p : form, IN p s ==> qfree p) ∧ (∃ i : num -> term, Unifies i s) ==> Unifies (mgu s) s ∧ (∀ i : num -> term, Unifies i s ==> (∀ p : form, qfree p ==> formsubst i p = formsubst i (formsubst (mgu s) p)))
  #|thm FORMSUBST_TERMSUBST_LEMMA = [i : num -> term, j : num -> term, k : num -> term] |- (∀ p : form, qfree p ==> formsubst i p = formsubst j (formsubst k p)) <=> termsubst i = o (termsubst j) (termsubst k)
  #|thm ismgu = |- ∀ s : form -> bool, ∀ i : num -> term, ismgu s i <=> Unifies i s ∧ (∀ j : num -> term, Unifies j s ==> (∃ k : num -> term, termsubst j = o (termsubst k) (termsubst i)))
  #|thm ISMGU = [s : form -> bool, i : num -> term] |- ismgu s i <=> Unifies i s ∧ (∀ j : num -> term, Unifies j s ==> (∃ k : num -> term, ∀ p : form, qfree p ==> formsubst j p = formsubst k (formsubst i p)))
  #|thm ISMGU_MGU = |- ∀ s : form -> bool, FINITE s ∧ (∀ p : form, IN p s ==> qfree p) ∧ (∃ i : num -> term, Unifies i s) ==> ismgu s (mgu s)
  #|thm renaming = |- ∀ i : num -> term, renaming i <=> (∃ j : num -> term, o (termsubst j) (termsubst i) = I[term] ∧ o (termsubst i) (termsubst j) = I[term])
  #|thm RENAMING = [i : num -> term] |- renaming i ==> (∀ x : num, ∃ y : num, i x = V y) ∧ (∀ x x' : num, i x' = i x ==> x' = x)
  #|
  #|state pair_def OCC
  #|state pair_def LOOPFREE
  #|state pair_def (|- loopcheck = `@` (λ loopcheck : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(prod(num, term)) -> num -> term -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∀ t : term, loopcheck _v1 env x t <=> (∃ y : num, IN y (FVT t) ∧ (y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck _v1 env x s))))) (108, 111, 111, 112, 99, 104, 101, 99, 107))
  #|state pair_def rightsubst
  #|state pair_def (|- SOLVEC = `@` (λ SOLVE : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(list(prod(num, term)), list(prod(num, term))) -> list(prod(num, term)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ pr : prod(list(prod(num, term)), list(prod(num, term))), SOLVE _v1 pr = COND (SND pr = NIL[prod(num, term)]) (FST pr) (SOLVE _v1 (CONS (HD (SND pr)) (MAP (rightsubst (HD (SND pr))) (FST pr)), MAP (rightsubst (HD (SND pr))) (TL (SND pr))))) (83, 79, 76, 86, 69, 67))
  #|state pair_def `SOLVE#v1`
  #|state pair_def CONFLICTFREE
  #|state pair_def (|- _g_Logic_unif_1 = _mk_retval (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Logic_unif_2 = _mk_retval (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Logic_unif_3 = _mk_retval (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- TT = _g_Logic_unif_1)
  #|state pair_def (|- FF = _g_Logic_unif_2)
  #|state pair_def (|- Exception = _g_Logic_unif_3)
  #|state pair_def (|- istriv = `@` (λ istriv : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> list(prod(num, term)) -> num -> term -> retval, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∀ t : term, istriv _v1 env x t = COND (t = V x) TT (COND (∃ y : num, t = V y ∧ MEM y (MAP FST[num, term] env)) (istriv _v1 env x (ASSOC (`@` (λ y : num, t = V y ∧ MEM y (MAP FST[num, term] env))) env)) (COND (IN x (FVT t)) Exception (COND (∃ y : num, ∃ s : term, IN y (FVT t) ∧ MEM (y, s) env ∧ ¬(istriv _v1 env x s = FF)) Exception FF))))) (105, 115, 116, 114, 105, 118))
  #|state pair_def EQV
  #|state pair_def SUB1
  #|state pair_def (|- termcases['?1] = `@` (λ termcases : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> (num -> '?1) -> (num -> list(term) -> '?1) -> term -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ cf : num -> list(term) -> '?1, ∀ cv : num -> '?1, ∀ v : num, termcases _v1 cv cf (V v) = cv v) ∧ (∀ cv : num -> '?1, ∀ cf : num -> list(term) -> '?1, ∀ f : num, ∀ args : list(term), termcases _v1 cv cf (Fn f args) = cf f args)) (116, 101, 114, 109, 99, 97, 115, 101, 115))
  #|state pair_def tpcases_def
  #|state pair_def MLEFT
  #|state pair_def CRIGHT
  #|state pair_def CALLORDER
  #|state pair_def (|- unify = `@` (λ unify : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(list(prod(num, term)), list(prod(term, term))) -> option(list(prod(num, term))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ pr : prod(list(prod(num, term)), list(prod(term, term))), unify _v1 pr = COND (¬LOOPFREE (FST pr)) NONE[list(prod(num, term))] (COND (SND pr = NIL[prod(term, term)]) (SOME (FST pr)) (tpcases (λ f : num, λ fargs : list(term), λ g : num, λ gargs : list(term), COND (f = g ∧ LENGTH fargs = LENGTH gargs) (unify _v1 (FST pr, APPEND (ZIP fargs gargs) (TL (SND pr)))) NONE[list(prod(num, term))]) (λ x : num, λ t : term, COND (MEM x (MAP FST[num, term] (FST pr))) (unify _v1 (FST pr, CONS (ASSOC x (FST pr), t) (TL (SND pr)))) (COND (istriv (FST pr) x t = Exception) NONE[list(prod(num, term))] (COND (istriv (FST pr) x t = TT) (unify _v1 (FST pr, TL (SND pr))) (unify _v1 (CONS (x, t) (FST pr), TL (SND pr)))))) (λ f : num, λ args : list(term), λ x : num, unify _v1 (FST pr, CONS (V x, Fn f args) (TL (SND pr)))) (HD (SND pr))))) (117, 110, 105, 102, 121))
  #|state pair_def unifies
  #|state pair_def (|- THE['?1] = `@` (λ THE : prod(num, prod(num, num)) -> option('?1) -> '?1, ∀ _v1 : prod(num, prod(num, num)), ∀ x : '?1, THE _v1 (SOME x) = x) (84, 72, 69))
  #|state pair_def unifier
  #|state pair_def Unifies_DEF
  #|state pair_def mgu
  #|state pair_def ismgu
  #|state pair_def renaming
  #|state spec ["loopcheck"] (|- ∃ loopcheck : list(prod(num, term)) -> num -> term -> bool, ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ==> (∀ t : term, loopcheck env x t <=> (∃ y : num, IN y (FVT t) ∧ (y = x ∨ (∃ s : term, MEM (y, s) env ∧ loopcheck env x s))))) => loopcheck_raw
  #|state spec ["SOLVEC"] SOLVE_EXISTS => SOLVEC_RAW
  #|state spec ["istriv"] (|- ∃ istriv : list(prod(num, term)) -> num -> term -> retval, ∀ env : list(prod(num, term)), ∀ x : num, LOOPFREE env ∧ CONFLICTFREE env ==> (∀ t : term, istriv env x t = COND (t = V x) TT (COND (∃ y : num, t = V y ∧ MEM y (MAP FST[num, term] env)) (istriv env x (ASSOC (`@` (λ y : num, t = V y ∧ MEM y (MAP FST[num, term] env))) env)) (COND (IN x (FVT t)) Exception (COND (∃ y : num, ∃ s : term, IN y (FVT t) ∧ MEM (y, s) env ∧ ¬(istriv env x s = FF)) Exception FF))))) => istriv_raw
  #|state spec ["termcases"] (|- ∃ termcases : (num -> '?1) -> (num -> list(term) -> '?1) -> term -> '?1, (∀ cf : num -> list(term) -> '?1, ∀ cv : num -> '?1, ∀ v : num, termcases cv cf (V v) = cv v) ∧ (∀ cv : num -> '?1, ∀ cf : num -> list(term) -> '?1, ∀ f : num, ∀ args : list(term), termcases cv cf (Fn f args) = cf f args)) => (|- (∀ cf : num -> list(term) -> '?1, ∀ cv : num -> '?1, ∀ v : num, termcases cv cf (V v) = cv v) ∧ (∀ cv : num -> '?1, ∀ cf : num -> list(term) -> '?1, ∀ f : num, ∀ args : list(term), termcases cv cf (Fn f args) = cf f args))
  #|state spec ["unify"] UNIFY_EXISTS_RAW => unify_raw
  #|state spec ["THE"] (|- ∃ THE : option('?1) -> '?1, ∀ x : '?1, THE (SOME x) = x) => (|- ∀ x : '?1, THE (SOME x) = x)
  #|state ind_store ("retval", 3) retval_INDUCT retval_RECURSION
  #|state ind_type "enum Retval { TT; FF; Exception }" retval_INDUCT retval_RECURSION
  #|state distinct "retval" retval_DISTINCT

///|
fn init {
  @theory.register_interface("Logic/unif", theory_interface)
}
