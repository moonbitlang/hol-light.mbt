// Checked-in human-readable theory interface for Logic/given.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/given`.

///|
pub let theory_interface : String =
  #|theory "Logic/given"
  #|
  #|const FIRSTN : num -> list('?1) -> list('?1)
  #|const tautologous : (form -> bool) -> bool
  #|const subsumes : (form -> bool) -> (form -> bool) -> bool
  #|const SUBSUMES : ((form -> bool) -> bool) -> ((form -> bool) -> bool) -> bool
  #|const allresolvents : ((form -> bool) -> bool) -> ((form -> bool) -> bool) -> (form -> bool) -> bool
  #|const allntresolvents : ((form -> bool) -> bool) -> ((form -> bool) -> bool) -> (form -> bool) -> bool
  #|const resolvents : (form -> bool) -> list(form -> bool) -> list(form -> bool)
  #|const replace : (form -> bool) -> list(form -> bool) -> list(form -> bool)
  #|const incorporate : (form -> bool) -> (form -> bool) -> list(form -> bool) -> list(form -> bool)
  #|const insert : '?1 -> list('?1) -> list('?1)
  #|const step : prod(list(form -> bool), list(form -> bool)) -> prod(list(form -> bool), list(form -> bool))
  #|const given : num -> prod(list(form -> bool), list(form -> bool)) -> prod(list(form -> bool), list(form -> bool))
  #|const Used : prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool
  #|const Unused : prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool
  #|const Sub : prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool
  #|const break_ : prod(list(form -> bool), list(form -> bool)) -> num -> num
  #|const level : prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool
  #|
  #|def FIRSTN['?1] = `@` (λ FIRSTN : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> list('?1) -> list('?1), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ l : list('?1), FIRSTN _v1 0 l = NIL['?1]) ∧ (∀ n : num, ∀ l : list('?1), FIRSTN _v1 (SUC n) l = COND (l = NIL['?1]) NIL['?1] (CONS (HD l) (FIRSTN _v1 n (TL l))))) (70, 73, 82, 83, 84, 78)
  #|def tautologous = (λ _v1 : form -> bool, ∃ p : form, IN p _v1 ∧ IN (`~~` p) _v1)
  #|def subsumes = (λ _v1 _v2 : form -> bool, ∃ i : num -> term, SUBSET (IMAGE (formsubst i) _v1) _v2)
  #|def SUBSUMES = (λ _v1 _v2 : (form -> bool) -> bool, ∀ cl' : form -> bool, IN cl' _v2 ==> (∃ cl : form -> bool, IN cl _v1 ∧ subsumes cl cl'))
  #|def allresolvents = (λ _v1 _v2 : (form -> bool) -> bool, GSPEC (λ `GEN%PVAR%1` : form -> bool, ∃ c : form -> bool, SETSPEC `GEN%PVAR%1` (∃ c1 c2 : form -> bool, IN c1 _v1 ∧ IN c2 _v2 ∧ isaresolvent c (c1, c2)) c))
  #|def allntresolvents = (λ _v1 _v2 : (form -> bool) -> bool, GSPEC (λ `GEN%PVAR%1` : form -> bool, ∃ r : form -> bool, SETSPEC `GEN%PVAR%1` (IN r (allresolvents _v1 _v2) ∧ ¬tautologous r) r))
  #|def resolvents = (λ _v1 : form -> bool, λ _v2 : list(form -> bool), list_of_set (allresolvents (INSERT _v1 EMPTY[form -> bool]) (set_of_list _v2)))
  #|def replace = `@` (λ replace : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (form -> bool) -> list(form -> bool) -> list(form -> bool), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ cl : form -> bool, replace _v1 cl NIL[form -> bool] = CONS cl NIL[form -> bool]) ∧ (∀ c cl : form -> bool, ∀ cls : list(form -> bool), replace _v1 cl (CONS c cls) = COND (subsumes cl c) (CONS cl cls) (CONS c (replace _v1 cl cls)))) (114, 101, 112, 108, 97, 99, 101)
  #|def incorporate = (λ _v1 _v2 : form -> bool, λ _v3 : list(form -> bool), COND (tautologous _v2 ∨ EX (λ c : form -> bool, subsumes c _v2) (CONS _v1 _v3)) _v3 (replace _v2 _v3))
  #|def insert['?1] = (λ _v1 : '?1, λ _v2 : list('?1), COND (MEM _v1 _v2) _v2 (CONS _v1 _v2))
  #|def step = (λ _v1 : prod(list(form -> bool), list(form -> bool)), COND (SND _v1 = NIL[form -> bool]) (FST _v1, SND _v1) (LET (λ new : list(form -> bool), LET_END (insert (HD (SND _v1)) (FST _v1), ITLIST (incorporate (HD (SND _v1))) new (TL (SND _v1)))) (resolvents (HD (SND _v1)) (CONS (HD (SND _v1)) (FST _v1)))))
  #|def given = `@` (λ given : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> prod(list(form -> bool), list(form -> bool)) -> prod(list(form -> bool), list(form -> bool)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p : prod(list(form -> bool), list(form -> bool)), given _v1 0 p = p) ∧ (∀ n : num, ∀ p : prod(list(form -> bool), list(form -> bool)), given _v1 (SUC n) p = step (given _v1 n p))) (103, 105, 118, 101, 110)
  #|def Used = (λ _v1 : prod(list(form -> bool), list(form -> bool)), λ _v2 : num, set_of_list (FST (given _v2 _v1)))
  #|def Unused = (λ _v1 : prod(list(form -> bool), list(form -> bool)), λ _v2 : num, set_of_list (SND (given _v2 _v1)))
  #|def Sub = `@` (λ Sub : prod(num, prod(num, num)) -> prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ init : prod(list(form -> bool), list(form -> bool)), Sub _v1 init 0 = EMPTY[form -> bool]) ∧ (∀ init : prod(list(form -> bool), list(form -> bool)), ∀ n : num, Sub _v1 init (SUC n) = COND (SND (given n init) = NIL[form -> bool]) (Sub _v1 init n) (INSERT (HD (SND (given n init))) (Sub _v1 init n)))) (83, 117, 98)
  #|def break_ = `@` (λ break_ : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(list(form -> bool), list(form -> bool)) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ init : prod(list(form -> bool), list(form -> bool)), break_ _v1 init 0 = LENGTH (SND (given 0 init))) ∧ (∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), break_ _v1 init (SUC n) = break_ _v1 init n + LENGTH (SND (given (break_ _v1 init n) init)))) (98, 114, 101, 97, 107, 95)
  #|def level = (λ _v1 : prod(list(form -> bool), list(form -> bool)), λ _v2 : num, Sub _v1 (break_ _v1 _v2))
  #|
  #|thm FIRSTN = [n : num, l : list('?1)] |- FIRSTN 0 l = NIL['?1] ∧ FIRSTN (SUC n) l = COND (l = NIL['?1]) NIL['?1] (CONS (HD l) (FIRSTN n (TL l)))
  #|thm FIRSTN_TRIVIAL = |- ∀ n : num, ∀ l : list('?1), LENGTH l <= n ==> FIRSTN n l = l
  #|thm FIRSTN_EMPTY = |- ∀ n : num, FIRSTN n NIL['?1] = NIL['?1]
  #|thm FIRSTN_SUBLIST = |- ∀ x : '?1, ∀ n : num, ∀ l : list('?1), MEM x (FIRSTN n l) ==> MEM x l
  #|thm FIRSTN_SUC = |- ∀ x : '?1, ∀ n : num, ∀ l : list('?1), MEM x (FIRSTN (SUC n) l) ==> MEM x (APPEND (FIRSTN n l) (CONS (EL n l) NIL['?1]))
  #|thm FIRSTN_SHORT = |- ∀ n : num, ∀ l : list('?1), LENGTH l <= n ==> FIRSTN (SUC n) l = FIRSTN n l
  #|thm tautologous = |- ∀ cl : form -> bool, tautologous cl <=> (∃ p : form, IN p cl ∧ IN (`~~` p) cl)
  #|thm subsumes = |- ∀ cl cl' : form -> bool, subsumes cl cl' <=> (∃ i : num -> term, SUBSET (IMAGE (formsubst i) cl) cl')
  #|thm subsumes_REFL = |- ∀ cl : form -> bool, subsumes cl cl
  #|thm subsumes_TRANS = |- ∀ cl1 cl2 cl3 : form -> bool, clause cl1 ∧ subsumes cl1 cl2 ∧ subsumes cl2 cl3 ==> subsumes cl1 cl3
  #|thm SUBSUMES = |- ∀ s' s : (form -> bool) -> bool, SUBSUMES s s' <=> (∀ cl' : form -> bool, IN cl' s' ==> (∃ cl : form -> bool, IN cl s ∧ subsumes cl cl'))
  #|thm SUBSUMES_REFL = |- ∀ s : (form -> bool) -> bool, SUBSUMES s s
  #|thm SUBSUMES_UNION = [s : (form -> bool) -> bool, t : (form -> bool) -> bool, s' : (form -> bool) -> bool, t' : (form -> bool) -> bool] |- SUBSUMES s s' ∧ SUBSUMES t t' ==> SUBSUMES (UNION s t) (UNION s' t')
  #|thm SUBSUMES_TRANS = |- ∀ s t u : (form -> bool) -> bool, (∀ c : form -> bool, IN c s ==> clause c) ∧ SUBSUMES s t ∧ SUBSUMES t u ==> SUBSUMES s u
  #|thm SUBSUMES_SUBSET = |- ∀ s t u : (form -> bool) -> bool, SUBSUMES s t ∧ SUBSET s u ==> SUBSUMES u t
  #|thm SUBSUMES_CLAUSES = [x : form -> bool, t : (form -> bool) -> bool] |- (∀ s : (form -> bool) -> bool, SUBSUMES s EMPTY[form -> bool]) ∧ (∀ s : (form -> bool) -> bool, SUBSUMES s (INSERT x t) <=> SUBSUMES s (INSERT x EMPTY[form -> bool]) ∧ SUBSUMES s t)
  #|thm SUBSUMES_SUBSET_REFL = |- ∀ s t : (form -> bool) -> bool, SUBSET s t ==> SUBSUMES t s
  #|thm allresolvents = |- ∀ s1 s2 : (form -> bool) -> bool, allresolvents s1 s2 = GSPEC (λ `GEN%PVAR%1` : form -> bool, ∃ c : form -> bool, SETSPEC `GEN%PVAR%1` (∃ c1 c2 : form -> bool, IN c1 s1 ∧ IN c2 s2 ∧ isaresolvent c (c1, c2)) c)
  #|thm allntresolvents = |- ∀ s1 s2 : (form -> bool) -> bool, allntresolvents s1 s2 = GSPEC (λ `GEN%PVAR%1` : form -> bool, ∃ r : form -> bool, SETSPEC `GEN%PVAR%1` (IN r (allresolvents s1 s2) ∧ ¬tautologous r) r)
  #|thm TERMSUBST_TERMSUBST_o = [j : num -> term, i : num -> term] |- termsubst (o (termsubst j) i) = o (termsubst j) (termsubst i)
  #|thm FORMSUBST_FORMSUBST = |- ∀ p : form, ∀ i j : num -> term, qfree p ==> formsubst j (formsubst i p) = formsubst (o (termsubst j) i) p
  #|thm ISARESOLVENT_SYM = |- ∀ c1 c2 cl : form -> bool, clause c1 ∧ clause c2 ∧ isaresolvent cl (c2, c1) ==> (∃ cl' : form -> bool, isaresolvent cl' (c1, c2) ∧ subsumes cl' cl)
  #|thm ALLRESOLVENTS_SYM = [B : (form -> bool) -> bool, A : (form -> bool) -> bool] |- (∀ c : form -> bool, IN c A ==> clause c) ∧ (∀ c : form -> bool, IN c B ==> clause c) ==> SUBSUMES (allresolvents A B) (allresolvents B A)
  #|thm ALLRESOLVENTS_UNION = [B : (form -> bool) -> bool, A : (form -> bool) -> bool, C : (form -> bool) -> bool] |- allresolvents (UNION A B) C = UNION (allresolvents A C) (allresolvents B C) ∧ allresolvents A (UNION B C) = UNION (allresolvents A B) (allresolvents A C)
  #|thm ALLRESOLVENTS_STEP = [A : (form -> bool) -> bool, B : (form -> bool) -> bool, C : (form -> bool) -> bool] |- (∀ c : form -> bool, IN c B ==> clause c) ∧ (∀ c : form -> bool, IN c C ==> clause c) ==> SUBSUMES (UNION (allresolvents B (UNION A B)) (allresolvents C (UNION A (UNION B C)))) (allresolvents (UNION B C) (UNION A (UNION B C)))
  #|thm resolvents = |- ∀ cl : form -> bool, ∀ cls : list(form -> bool), resolvents cl cls = list_of_set (allresolvents (INSERT cl EMPTY[form -> bool]) (set_of_list cls))
  #|thm CLAUSE_UNION = |- ∀ c1 c2 : form -> bool, clause (UNION c1 c2) <=> clause c1 ∧ clause c2
  #|thm CLAUSE_SUBSET = |- ∀ c1 c2 : form -> bool, clause c2 ∧ SUBSET c1 c2 ==> clause c1
  #|thm CLAUSE_DIFF = |- ∀ c1 c2 : form -> bool, clause c1 ==> clause (DIFF c1 c2)
  #|thm ISARESOLVENT_CLAUSE = |- ∀ p q r : form -> bool, clause p ∧ clause q ∧ isaresolvent r (p, q) ==> clause r
  #|thm ALLRESOLVENTS_CLAUSE = [s : (form -> bool) -> bool, t : (form -> bool) -> bool] |- (∀ c : form -> bool, IN c s ==> clause c) ∧ (∀ c : form -> bool, IN c t ==> clause c) ==> (∀ c : form -> bool, IN c (allresolvents s t) ==> clause c)
  #|thm ISARESOLVENT_FINITE = |- ∀ c1 c2 : form -> bool, clause c1 ∧ clause c2 ==> FINITE (GSPEC (λ `GEN%PVAR%1` : form -> bool, ∃ c : form -> bool, SETSPEC `GEN%PVAR%1` (isaresolvent c (c1, c2)) c))
  #|thm ALLRESOLVENTS_FINITE = |- ∀ s t : (form -> bool) -> bool, FINITE s ∧ FINITE t ∧ (∀ c : form -> bool, IN c s ==> clause c) ∧ (∀ c : form -> bool, IN c t ==> clause c) ==> FINITE (allresolvents s t)
  #|thm replace = [c : form -> bool, cl : form -> bool, cls : list(form -> bool)] |- replace cl NIL[form -> bool] = CONS cl NIL[form -> bool] ∧ replace cl (CONS c cls) = COND (subsumes cl c) (CONS cl cls) (CONS c (replace cl cls))
  #|thm REPLACE = |- ∀ cl : form -> bool, ∀ lis : list(form -> bool), (∀ c : form -> bool, MEM c lis ==> clause c) ∧ clause cl ==> (∀ c : form -> bool, MEM c (replace cl lis) ==> clause c) ∧ SUBSUMES (set_of_list (replace cl lis)) (set_of_list (CONS cl lis))
  #|thm incorporate = |- ∀ gcl cl : form -> bool, ∀ current : list(form -> bool), incorporate gcl cl current = COND (tautologous cl ∨ EX (λ c : form -> bool, subsumes c cl) (CONS gcl current)) current (replace cl current)
  #|thm INCORPORATE = |- ∀ gcl cl : form -> bool, ∀ current : list(form -> bool), (∀ c : form -> bool, MEM c current ==> clause c) ∧ clause gcl ∧ clause cl ==> (∀ c : form -> bool, MEM c (incorporate gcl cl current) ==> clause c) ∧ SUBSUMES (set_of_list (incorporate gcl cl current)) (set_of_list current) ∧ (tautologous cl ∨ SUBSUMES (INSERT gcl (set_of_list (incorporate gcl cl current))) (set_of_list (CONS cl current)))
  #|thm insert_def = |- ∀ x : '?1, ∀ l : list('?1), insert x l = COND (MEM x l) l (CONS x l)
  #|thm step = |- ∀ unused used : list(form -> bool), step (used, unused) = COND (unused = NIL[form -> bool]) (used, unused) (LET (λ new : list(form -> bool), LET_END (insert (HD unused) used, ITLIST (incorporate (HD unused)) new (TL unused))) (resolvents (HD unused) (CONS (HD unused) used)))
  #|thm STEP = [cls : list(form -> bool), cl : form -> bool, used : list(form -> bool)] |- step (used, NIL[form -> bool]) = (used, NIL[form -> bool]) ∧ step (used, CONS cl cls) = LET (λ new : list(form -> bool), LET_END (insert cl used, ITLIST (incorporate cl) new cls)) (resolvents cl (CONS cl used))
  #|thm given = [n : num, p : prod(list(form -> bool), list(form -> bool))] |- given 0 p = p ∧ given (SUC n) p = step (given n p)
  #|thm Used_DEF = |- ∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), Used init n = set_of_list (FST (given n init))
  #|thm Unused_DEF = |- ∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), Unused init n = set_of_list (SND (given n init))
  #|thm Sub_DEF = [init : prod(list(form -> bool), list(form -> bool)), n : num] |- Sub init 0 = EMPTY[form -> bool] ∧ Sub init (SUC n) = COND (SND (given n init) = NIL[form -> bool]) (Sub init n) (INSERT (HD (SND (given n init))) (Sub init n))
  #|thm TAUTOLOGOUS_INSTANCE = |- ∀ i : num -> term, ∀ cl : form -> bool, tautologous cl ==> tautologous (IMAGE (formsubst i) cl)
  #|thm NONTAUTOLOGOUS_SUBSUMES = [cl' : form -> bool, cl : form -> bool] |- subsumes cl cl' ∧ ¬tautologous cl' ==> ¬tautologous cl
  #|thm ALLNTRESOLVENTS_STEP = [A : (form -> bool) -> bool, B : (form -> bool) -> bool, C : (form -> bool) -> bool] |- (∀ c : form -> bool, IN c B ==> clause c) ∧ (∀ c : form -> bool, IN c C ==> clause c) ==> SUBSUMES (UNION (allntresolvents B (UNION A B)) (allntresolvents C (UNION A (UNION B C)))) (allntresolvents (UNION B C) (UNION A (UNION B C)))
  #|thm ALLNTRESOLVENTS_UNION = [B : (form -> bool) -> bool, A : (form -> bool) -> bool, C : (form -> bool) -> bool] |- allntresolvents (UNION A B) C = UNION (allntresolvents A C) (allntresolvents B C) ∧ allntresolvents A (UNION B C) = UNION (allntresolvents A B) (allntresolvents A C)
  #|thm SET_OF_LIST_INSERT = |- ∀ x : '?1, ∀ s : list('?1), set_of_list (insert x s) = INSERT x (set_of_list s)
  #|thm SET_OF_LIST_FILTER = |- ∀ P : '?1 -> bool, ∀ l : list('?1), set_of_list (FILTER P l) = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x (set_of_list l) ∧ P x) x)
  #|thm USED_SUB = |- ∀ used unused : list(form -> bool), ∀ n : num, Used (used, unused) n = UNION (set_of_list used) (Sub (used, unused) n)
  #|thm GIVEN_INVARIANT = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ n : num, (∀ c : form -> bool, IN c (Used (used, unused) n) ==> clause c) ∧ (∀ c : form -> bool, IN c (Unused (used, unused) n) ==> clause c) ∧ (∀ c : form -> bool, IN c (Sub (used, unused) n) ==> clause c) ∧ SUBSUMES (UNION (Sub (used, unused) n) (Unused (used, unused) n)) (allntresolvents (Sub (used, unused) n) (UNION (set_of_list used) (Sub (used, unused) n))))
  #|thm SUB_MONO_SUBSET = |- ∀ init : prod(list(form -> bool), list(form -> bool)), ∀ m n : num, m <= n ==> SUBSET (Sub init m) (Sub init n)
  #|thm SUB_MONO = |- ∀ init : prod(list(form -> bool), list(form -> bool)), ∀ m n : num, m <= n ==> SUBSUMES (Sub init n) (Sub init m)
  #|thm LENGTH_REPLACE = |- ∀ cl : form -> bool, ∀ current : list(form -> bool), LENGTH current <= LENGTH (replace cl current)
  #|thm LENGTH_INCORPORATE = |- ∀ gcl cl : form -> bool, ∀ current : list(form -> bool), LENGTH current <= LENGTH (incorporate gcl cl current)
  #|thm LENGTH_UNUSED_CHANGE = |- ∀ init : prod(list(form -> bool), list(form -> bool)), ∀ m n : num, LENGTH (SND (given m init)) <= LENGTH (SND (given (m + n) init)) + n
  #|thm LENGTH_UNUSED_ZERO = |- ∀ used unused : list(form -> bool), ∀ m n : num, SND (given m (used, unused)) = NIL[form -> bool] ==> SND (given (m + n) (used, unused)) = NIL[form -> bool]
  #|thm REPLACE_SUBSUMES_SELF = |- ∀ cl : form -> bool, ∀ current : list(form -> bool), ∀ n : num, n < LENGTH current ==> subsumes (EL n (replace cl current)) (EL n current)
  #|thm INCORPORATE_SUBSUMES_SELF = |- ∀ gcl cl : form -> bool, ∀ current : list(form -> bool), ∀ n : num, n < LENGTH current ==> subsumes (EL n (incorporate gcl cl current)) (EL n current)
  #|thm REPLACE_CLAUSE = |- ∀ cl : form -> bool, ∀ current : list(form -> bool), (∀ c : form -> bool, MEM c current ==> clause c) ∧ clause cl ==> (∀ c : form -> bool, MEM c (replace cl current) ==> clause c)
  #|thm INCORPORATE_CLAUSE = [gcl : form -> bool, cl : form -> bool, current : list(form -> bool)] |- (∀ c : form -> bool, MEM c current ==> clause c) ∧ clause cl ==> (∀ c : form -> bool, MEM c (incorporate gcl cl current) ==> clause c)
  #|thm INCORPORATE_CLAUSE_EL = [p : num, gcl : form -> bool, cl : form -> bool, current : list(form -> bool)] |- (∀ c : form -> bool, MEM c current ==> clause c) ∧ clause cl ∧ p < LENGTH current ==> clause (EL p (incorporate gcl cl current))
  #|thm UNUSED_SUBSUMES_SELF = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ k m n : num, n + k < LENGTH (SND (given m (used, unused))) ==> subsumes (EL n (SND (given (m + k) (used, unused)))) (EL (n + k) (SND (given m (used, unused)))))
  #|thm SUB_SUBSUMES_UNUSED = [used : list(form -> bool), unused : list(form -> bool)] |- (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ n : num, SUBSUMES (Sub (used, unused) (n + LENGTH (SND (given n (used, unused))))) (UNION (Sub (used, unused) n) (Unused (used, unused) n)))
  #|thm break = [n : num, init : prod(list(form -> bool), list(form -> bool))] |- break_ init 0 = LENGTH (SND (given 0 init)) ∧ break_ init (SUC n) = break_ init n + LENGTH (SND (given (break_ init n) init))
  #|thm level = |- ∀ init : prod(list(form -> bool), list(form -> bool)), ∀ n : num, level init n = Sub init (break_ init n)
  #|thm LEVEL_0 = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> SUBSUMES (level (used, unused) 0) (set_of_list unused)
  #|thm LEVEL_STEP = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ n : num, SUBSUMES (level (used, unused) (SUC n)) (allntresolvents (level (used, unused) n) (UNION (set_of_list used) (level (used, unused) n))))
  #|thm level_CLAUSE = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ n : num, ∀ c : form -> bool, IN c (level (used, unused) n) ==> clause c)
  #|thm BREAK_MONO = |- ∀ init : prod(list(form -> bool), list(form -> bool)), ∀ m n : num, m <= n ==> break_ init m <= break_ init n
  #|thm level_MONO_SUBSET = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ m n : num, m <= n ==> SUBSET (level (used, unused) m) (level (used, unused) n))
  #|thm level_MONO = |- ∀ used unused : list(form -> bool), (∀ c : form -> bool, MEM c used ==> clause c) ∧ (∀ c : form -> bool, MEM c unused ==> clause c) ==> (∀ m n : num, m <= n ==> SUBSUMES (level (used, unused) n) (level (used, unused) m))
  #|thm IMAGE_CLAUSE_EQ = [f : form -> '?1, g : form -> '?1, p : form -> bool] |- clause p ∧ (∀ q : form, qfree q ==> f q = g q) ==> IMAGE f p = IMAGE g p
  #|thm FORMSUBST_TERMSUBST_EQ = [i : num -> term, j : num -> term] |- (∀ p : form, qfree p ==> formsubst i p = formsubst j p) <=> termsubst i = termsubst j
  #|thm ISARESOLVENT_SUBSUME_L = |- ∀ p p' q r : form -> bool, clause p ∧ clause p' ∧ clause q ∧ subsumes p' p ∧ isaresolvent r (p, q) ==> subsumes p' r ∨ (∃ r' : form -> bool, isaresolvent r' (p', q) ∧ subsumes r' r)
  #|thm ISARESOLVENT_SUBSUME_R = |- ∀ p q q' r : form -> bool, clause p ∧ clause q ∧ clause q' ∧ subsumes q' q ∧ isaresolvent r (p, q) ==> subsumes q' r ∨ (∃ r' : form -> bool, isaresolvent r' (p, q') ∧ subsumes r' r)
  #|thm ISARESOLVENT_SUBSUME = |- ∀ p p' q q' r : form -> bool, clause p ∧ clause p' ∧ clause q ∧ clause q' ∧ subsumes p' p ∧ subsumes q' q ∧ isaresolvent r (p, q) ==> subsumes p' r ∨ subsumes q' r ∨ (∃ r' : form -> bool, isaresolvent r' (p', q') ∧ subsumes r' r)
  #|thm ALLRESOLVENTS_SUBSUME_L = |- ∀ s t u : (form -> bool) -> bool, (∀ c : form -> bool, IN c s ==> clause c) ∧ (∀ c : form -> bool, IN c t ==> clause c) ∧ (∀ c : form -> bool, IN c u ==> clause c) ∧ SUBSUMES s t ==> SUBSUMES (UNION s (allresolvents s u)) (allresolvents t u)
  #|thm ALLRESOLVENTS_SUBSUME_R = |- ∀ s t u : (form -> bool) -> bool, (∀ c : form -> bool, IN c s ==> clause c) ∧ (∀ c : form -> bool, IN c t ==> clause c) ∧ (∀ c : form -> bool, IN c u ==> clause c) ∧ SUBSUMES t u ==> SUBSUMES (UNION t (allresolvents s t)) (allresolvents s u)
  #|thm ALLRESOLVENTS_SUBSUME = |- ∀ s t s' t' : (form -> bool) -> bool, (∀ c : form -> bool, IN c s ==> clause c) ∧ (∀ c : form -> bool, IN c s' ==> clause c) ∧ (∀ c : form -> bool, IN c t ==> clause c) ∧ (∀ c : form -> bool, IN c t' ==> clause c) ∧ SUBSUMES s s' ∧ SUBSUMES t t' ==> SUBSUMES (UNION s (UNION t (allresolvents s t))) (allresolvents s' t')
  #|thm ISARESOLVENT_TAUTOLOGY_L = |- ∀ p q r : form -> bool, clause p ∧ clause q ∧ tautologous p ∧ isaresolvent r (p, q) ==> tautologous r ∨ subsumes q r
  #|thm TAUTOLOGOUS_SUBSUMES = |- ∀ p q : form -> bool, subsumes p q ∧ tautologous p ==> tautologous q
  #|thm ISARESOLVENT_TAUTOLOGY_R = |- ∀ p q r : form -> bool, clause p ∧ clause q ∧ tautologous p ∧ isaresolvent r (q, p) ==> tautologous r ∨ subsumes q r
  #|thm REPLACE_FROMNEW = |- ∀ cl : form -> bool, ∀ lis : list(form -> bool), ∀ c : form -> bool, MEM c (replace cl lis) ==> MEM c lis ∨ c = cl
  #|thm INCORPORATE_FROMNEW = |- ∀ gcl cl : form -> bool, ∀ lis : list(form -> bool), ∀ c : form -> bool, MEM c (incorporate gcl cl lis) ==> MEM c lis ∨ c = cl
  #|thm ITLIST_INCORPORATE_FROMNEW = |- ∀ gcl : form -> bool, ∀ lis new : list(form -> bool), ∀ c : form -> bool, MEM c (ITLIST (incorporate gcl) new lis) ==> MEM c new ∨ MEM c lis
  #|thm UNUSED_FROMNEW = |- ∀ used unused : list(form -> bool), ∀ c : form -> bool, ∀ n : num, MEM c (SND (given n (used, unused))) ==> MEM c unused ∨ (∃ m : num, m < n ∧ MEM c (resolvents (HD (SND (given m (used, unused)))) (CONS (HD (SND (given m (used, unused)))) (FST (given m (used, unused))))))
  #|thm SUB_FROMNEW = |- ∀ used unused : list(form -> bool), ∀ c : form -> bool, ∀ n : num, IN c (Sub (used, unused) n) ==> MEM c unused ∨ (∃ m : num, m < n ∧ MEM c (resolvents (HD (SND (given m (used, unused)))) (CONS (HD (SND (given m (used, unused)))) (FST (given m (used, unused))))))
  #|thm LEVEL_FROMNEW = |- ∀ used unused : list(form -> bool), ∀ c : form -> bool, ∀ n : num, IN c (level (used, unused) n) ==> MEM c unused ∨ (∃ m : num, MEM c (resolvents (HD (SND (given m (used, unused)))) (CONS (HD (SND (given m (used, unused)))) (FST (given m (used, unused))))))
  #|
  #|state pair_def (|- FIRSTN['?1] = `@` (λ FIRSTN : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> list('?1) -> list('?1), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ l : list('?1), FIRSTN _v1 0 l = NIL['?1]) ∧ (∀ n : num, ∀ l : list('?1), FIRSTN _v1 (SUC n) l = COND (l = NIL['?1]) NIL['?1] (CONS (HD l) (FIRSTN _v1 n (TL l))))) (70, 73, 82, 83, 84, 78))
  #|state pair_def tautologous
  #|state pair_def subsumes
  #|state pair_def SUBSUMES
  #|state pair_def allresolvents
  #|state pair_def allntresolvents
  #|state pair_def resolvents
  #|state pair_def (|- replace = `@` (λ replace : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> (form -> bool) -> list(form -> bool) -> list(form -> bool), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ cl : form -> bool, replace _v1 cl NIL[form -> bool] = CONS cl NIL[form -> bool]) ∧ (∀ c cl : form -> bool, ∀ cls : list(form -> bool), replace _v1 cl (CONS c cls) = COND (subsumes cl c) (CONS cl cls) (CONS c (replace _v1 cl cls)))) (114, 101, 112, 108, 97, 99, 101))
  #|state pair_def incorporate
  #|state pair_def insert_def
  #|state pair_def step
  #|state pair_def (|- given = `@` (λ given : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> prod(list(form -> bool), list(form -> bool)) -> prod(list(form -> bool), list(form -> bool)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ p : prod(list(form -> bool), list(form -> bool)), given _v1 0 p = p) ∧ (∀ n : num, ∀ p : prod(list(form -> bool), list(form -> bool)), given _v1 (SUC n) p = step (given _v1 n p))) (103, 105, 118, 101, 110))
  #|state pair_def Used_DEF
  #|state pair_def Unused_DEF
  #|state pair_def (|- Sub = `@` (λ Sub : prod(num, prod(num, num)) -> prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ init : prod(list(form -> bool), list(form -> bool)), Sub _v1 init 0 = EMPTY[form -> bool]) ∧ (∀ init : prod(list(form -> bool), list(form -> bool)), ∀ n : num, Sub _v1 init (SUC n) = COND (SND (given n init) = NIL[form -> bool]) (Sub _v1 init n) (INSERT (HD (SND (given n init))) (Sub _v1 init n)))) (83, 117, 98))
  #|state pair_def (|- break_ = `@` (λ break_ : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(list(form -> bool), list(form -> bool)) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ init : prod(list(form -> bool), list(form -> bool)), break_ _v1 init 0 = LENGTH (SND (given 0 init))) ∧ (∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), break_ _v1 init (SUC n) = break_ _v1 init n + LENGTH (SND (given (break_ _v1 init n) init)))) (98, 114, 101, 97, 107, 95))
  #|state pair_def level
  #|state spec ["FIRSTN"] (|- ∃ FIRSTN : num -> list('?1) -> list('?1), (∀ l : list('?1), FIRSTN 0 l = NIL['?1]) ∧ (∀ n : num, ∀ l : list('?1), FIRSTN (SUC n) l = COND (l = NIL['?1]) NIL['?1] (CONS (HD l) (FIRSTN n (TL l))))) => (|- (∀ l : list('?1), FIRSTN 0 l = NIL['?1]) ∧ (∀ n : num, ∀ l : list('?1), FIRSTN (SUC n) l = COND (l = NIL['?1]) NIL['?1] (CONS (HD l) (FIRSTN n (TL l)))))
  #|state spec ["replace"] (|- ∃ replace : (form -> bool) -> list(form -> bool) -> list(form -> bool), (∀ cl : form -> bool, replace cl NIL[form -> bool] = CONS cl NIL[form -> bool]) ∧ (∀ c cl : form -> bool, ∀ cls : list(form -> bool), replace cl (CONS c cls) = COND (subsumes cl c) (CONS cl cls) (CONS c (replace cl cls)))) => (|- (∀ cl : form -> bool, replace cl NIL[form -> bool] = CONS cl NIL[form -> bool]) ∧ (∀ c cl : form -> bool, ∀ cls : list(form -> bool), replace cl (CONS c cls) = COND (subsumes cl c) (CONS cl cls) (CONS c (replace cl cls))))
  #|state spec ["given"] (|- ∃ given : num -> prod(list(form -> bool), list(form -> bool)) -> prod(list(form -> bool), list(form -> bool)), (∀ p : prod(list(form -> bool), list(form -> bool)), given 0 p = p) ∧ (∀ n : num, ∀ p : prod(list(form -> bool), list(form -> bool)), given (SUC n) p = step (given n p))) => (|- (∀ p : prod(list(form -> bool), list(form -> bool)), given 0 p = p) ∧ (∀ n : num, ∀ p : prod(list(form -> bool), list(form -> bool)), given (SUC n) p = step (given n p)))
  #|state spec ["Sub"] (|- ∃ Sub : prod(list(form -> bool), list(form -> bool)) -> num -> (form -> bool) -> bool, (∀ init : prod(list(form -> bool), list(form -> bool)), Sub init 0 = EMPTY[form -> bool]) ∧ (∀ init : prod(list(form -> bool), list(form -> bool)), ∀ n : num, Sub init (SUC n) = COND (SND (given n init) = NIL[form -> bool]) (Sub init n) (INSERT (HD (SND (given n init))) (Sub init n)))) => (|- (∀ init : prod(list(form -> bool), list(form -> bool)), Sub init 0 = EMPTY[form -> bool]) ∧ (∀ init : prod(list(form -> bool), list(form -> bool)), ∀ n : num, Sub init (SUC n) = COND (SND (given n init) = NIL[form -> bool]) (Sub init n) (INSERT (HD (SND (given n init))) (Sub init n))))
  #|state spec ["break_"] (|- ∃ break_ : prod(list(form -> bool), list(form -> bool)) -> num -> num, (∀ init : prod(list(form -> bool), list(form -> bool)), break_ init 0 = LENGTH (SND (given 0 init))) ∧ (∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), break_ init (SUC n) = break_ init n + LENGTH (SND (given (break_ init n) init)))) => (|- (∀ init : prod(list(form -> bool), list(form -> bool)), break_ init 0 = LENGTH (SND (given 0 init))) ∧ (∀ n : num, ∀ init : prod(list(form -> bool), list(form -> bool)), break_ init (SUC n) = break_ init n + LENGTH (SND (given (break_ init n) init))))

///|
fn init {
  @theory.register_interface("Logic/given", theory_interface)
}
