// Checked-in human-readable theory interface for Logic/lpo.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/lpo`.

///|
pub let theory_interface : String =
  #|theory "Logic/lpo"
  #|
  #|const NONWF : ('A -> 'A -> bool) -> 'A -> bool
  #|const termsize : term -> num
  #|const LEX : ('?1 -> '?1 -> bool) -> list('?1) -> list('?1) -> bool
  #|const subterm : term -> term -> bool
  #|const psubterm : term -> term -> bool
  #|const `<<` : term -> term -> bool
  #|
  #|def NONWF['A] = (λ _v1 : 'A -> 'A -> bool, λ _v2 : 'A, ∃ s : num -> 'A, s 0 = _v2 ∧ (∀ n : num, _v1 (s (SUC n)) (s n)))
  #|def termsize = `@` (λ termsize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> term -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ x : num, termsize _v1 (V x) = 1) ∧ (∀ f : num, ∀ args : list(term), termsize _v1 (Fn f args) = ITLIST `+` (MAP (termsize _v1) args) 1)) (116, 101, 114, 109, 115, 105, 122, 101)
  #|def LEX['?1] = `@` (λ LEX : prod(num, prod(num, num)) -> ('?1 -> '?1 -> bool) -> list('?1) -> list('?1) -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ `<<` : '?1 -> '?1 -> bool, ∀ l : list('?1), LEX _v1 `<<` NIL['?1] l <=> F) ∧ (∀ h : '?1, ∀ `<<` : '?1 -> '?1 -> bool, ∀ t l : list('?1), LEX _v1 `<<` (CONS h t) l <=> COND (l = NIL['?1]) F (COND (`<<` h (HD l)) (LENGTH t = LENGTH (TL l)) (h = HD l ∧ LEX _v1 `<<` t (TL l))))) (76, 69, 88)
  #|def subterm = (λ a0 a1 : term, ∀ subterm' : term -> term -> bool, (∀ a0 a1 : term, a1 = a0 ∨ (∃ a : term, ∃ f : num, ∃ args : list(term), a1 = Fn f args ∧ subterm' a0 a ∧ MEM a args) ==> subterm' a0 a1) ==> subterm' a0 a1)
  #|def psubterm = (λ _v1 _v2 : term, subterm _v1 _v2 ∧ ¬(_v1 = _v2))
  #|def `<<` = (λ a0 a1 : term, ∀ `<<'` : term -> term -> bool, (∀ a0 a1 : term, (∃ x : num, a0 = V x ∧ IN x (FVT a1) ∧ ¬(a1 = V x)) ∨ (∃ fs : num, ∃ sargs : list(term), ∃ ft : num, ∃ targs : list(term), ∃ si : term, a0 = Fn ft targs ∧ a1 = Fn fs sargs ∧ MEM si sargs ∧ (`<<'` (Fn ft targs) si ∨ si = Fn ft targs)) ∨ (∃ fs ft : num, ∃ sargs targs : list(term), a0 = Fn ft targs ∧ a1 = Fn fs sargs ∧ (fs > ft ∨ fs = ft ∧ LENGTH sargs > LENGTH targs) ∧ ALL (λ ti : term, `<<'` ti (Fn fs sargs)) targs) ∨ (∃ f : num, ∃ sargs targs : list(term), a0 = Fn f targs ∧ a1 = Fn f sargs ∧ ALL (λ ti : term, `<<'` ti (Fn f sargs)) targs ∧ LEX `<<'` targs sargs) ==> `<<'` a0 a1) ==> `<<'` a0 a1)
  #|
  #|thm ITLIST_ADD_1_POS = |- ∀ l : list(num), 0 < ITLIST `+` l 1
  #|thm FVT_FUN_EMPTY = |- ∀ f : num, ∀ a : term, ∀ args : list(term), MEM a args ∧ FVT (Fn f args) = EMPTY[num] ==> FVT a = EMPTY[num]
  #|thm NONWF = |- ∀ a : 'A, ∀ R : 'A -> 'A -> bool, NONWF R a <=> (∃ s : num -> 'A, s 0 = a ∧ (∀ n : num, R (s (SUC n)) (s n)))
  #|thm `WF_NONWF#v1` = [R : '?1 -> '?1 -> bool] |- WF R <=> (∀ a : '?1, ¬NONWF R a)
  #|thm NONWF_SUCCESSOR = |- ∀ R : 'A -> 'A -> bool, ∀ a b : 'A, NONWF R b ∧ R b a ==> NONWF R a
  #|thm WF_NONWF = [R : 'A -> 'A -> bool] |- WF (λ x y : 'A, R x y ∧ ¬NONWF R y)
  #|thm NONWF_INDUCT = [R : '?1 -> '?1 -> bool, P : '?1 -> bool] |- (∀ a : '?1, ¬NONWF R a ∧ (∀ b : '?1, R b a ==> P b) ==> P a) ==> (∀ x : '?1, ¬NONWF R x ==> P x)
  #|thm WF_MINIMAL_STEP = [R : 'A -> 'A -> bool] |- ∀ m : 'A -> num, ∀ a : 'A, NONWF R a ==> (∃ b : 'A, NONWF R b ∧ R b a ∧ (∀ c : 'A, NONWF R c ∧ R c a ==> m b <= m c))
  #|thm WF_MINIMAL_DCHAIN = [R : 'A -> 'A -> bool] |- ∀ m : 'A -> num, WF R <=> ¬(∃ t : num -> 'A, (∀ n : num, R (t (SUC n)) (t n)) ∧ (∀ s : 'A, NONWF R s ==> m (t 0) <= m s) ∧ (∀ n : num, ∀ s : 'A, NONWF R s ∧ R s (t n) ==> m (t (SUC n)) <= m s))
  #|thm SEQUENCE_SUBSEQUENCE = |- ∀ P : 'A -> bool, ∀ x : num -> 'A, (∀ n : num, ∃ m : num, n < m ∧ P (x m)) ==> (∃ f : num -> num, subseq f ∧ (∀ n : num, P (x (f n))))
  #|thm SEQUENCE_PARTITION_LEMMA = |- ∀ x : num -> 'A, ∀ s : 'A -> bool, FINITE s ∧ (∀ n : num, IN (x n) s) ==> (∃ a : 'A, ∃ f : num -> num, subseq f ∧ (∀ n : num, x (f n) = a))
  #|thm termsize_EXISTS = |- ∃ termsize : term -> num, (∀ x : num, termsize (V x) = 1) ∧ (∀ f : num, ∀ args : list(term), termsize (Fn f args) = ITLIST `+` (MAP termsize args) 1)
  #|thm termsize = |- (∀ x : num, termsize (V x) = 1) ∧ (∀ f : num, ∀ args : list(term), termsize (Fn f args) = ITLIST `+` (MAP termsize args) 1)
  #|thm LEX_DEF = [h : '?1, `<<` : '?1 -> '?1 -> bool, t : list('?1), l : list('?1)] |- (LEX `<<` NIL['?1] l <=> F) ∧ (LEX `<<` (CONS h t) l <=> COND (l = NIL['?1]) F (COND (`<<` h (HD l)) (LENGTH t = LENGTH (TL l)) (h = HD l ∧ LEX `<<` t (TL l))))
  #|thm LEX = [l : list('?1), h1 : '?1, h2 : '?1, `<<` : '?1 -> '?1 -> bool, t1 : list('?1), t2 : list('?1)] |- (LEX `<<` NIL['?1] l <=> F) ∧ (LEX `<<` (CONS h1 t1) NIL['?1] <=> F) ∧ (LEX `<<` (CONS h1 t1) (CONS h2 t2) <=> COND (`<<` h1 h2) (LENGTH t1 = LENGTH t2) (h1 = h2 ∧ LEX `<<` t1 t2))
  #|thm LEX_LENGTH = |- ∀ l1 l2 : list('?1), ∀ R : '?1 -> '?1 -> bool, LEX R l1 l2 ==> LENGTH l1 = LENGTH l2
  #|thm MONO_LEX = [R : 'A -> 'A -> bool, S : 'A -> 'A -> bool, x : list('A), y : list('A)] |- (∀ x y : 'A, R x y ==> S x y) ==> LEX R x y ==> LEX S x y
  #|thm LEX_MAP = [R : '?2 -> '?2 -> bool, f : '?1 -> '?2] |- ∀ l1 l2 : list('?1), LEX (λ x y : '?1, R (f x) (f y)) l1 l2 ==> LEX R (MAP f l1) (MAP f l2)
  #|thm LEX_REFL = |- ∀ R : '?1 -> '?1 -> bool, ∀ l : list('?1), (∀ x : '?1, MEM x l ==> ¬R x x) ==> ¬LEX R l l
  #|thm LEX_LENGTH_CHAIN = |- ∀ lis : num -> list('?1), ∀ R : '?1 -> '?1 -> bool, (∀ n : num, LEX R (lis (SUC n)) (lis n)) ==> (∀ n : num, LENGTH (lis n) = LENGTH (lis 0))
  #|thm WF_LEX_STRONG_INDUCT = [R : 'A -> 'A -> bool] |- ∀ n : num, ∀ lis : num -> list('A), LENGTH (lis 0) = n ==> ¬((∀ n : num, ∀ a : 'A, MEM a (lis n) ==> ¬NONWF R a) ∧ (∀ n : num, LEX R (lis (SUC n)) (lis n)))
  #|thm WF_LEX_STRONG = |- ∀ R : 'A -> 'A -> bool, ∀ lis : num -> list('A), ¬((∀ n : num, ∀ a : 'A, MEM a (lis n) ==> ¬NONWF R a) ∧ (∀ n : num, LEX R (lis (SUC n)) (lis n)))
  #|thm LEX_RESTRICT = |- ∀ P : '?1 -> bool, ∀ R : '?1 -> '?1 -> bool, ∀ l1 l2 : list('?1), LEX R l1 l2 ∧ (∀ a : '?1, MEM a l1 ==> P a) ∧ (∀ a : '?1, MEM a l2 ==> P a) ==> LEX (λ x y : '?1, P x ∧ P y ∧ R x y) l1 l2
  #|thm subterm_RULES = |- (∀ t : term, subterm t t) ∧ (∀ s a : term, ∀ f : num, ∀ args : list(term), subterm s a ∧ MEM a args ==> subterm s (Fn f args))
  #|thm subterm_INDUCT = |- ∀ subterm' : term -> term -> bool, (∀ t : term, subterm' t t) ∧ (∀ s a : term, ∀ f : num, ∀ args : list(term), subterm' s a ∧ MEM a args ==> subterm' s (Fn f args)) ==> (∀ a0 a1 : term, subterm a0 a1 ==> subterm' a0 a1)
  #|thm subterm_CASES = |- ∀ a0 a1 : term, subterm a0 a1 <=> a1 = a0 ∨ (∃ a : term, ∃ f : num, ∃ args : list(term), a1 = Fn f args ∧ subterm a0 a ∧ MEM a args)
  #|thm psubterm = |- ∀ s t : term, psubterm s t <=> subterm s t ∧ ¬(s = t)
  #|thm DESCENDANT_SMALLER = |- ∀ f : num, ∀ args : list(term), ∀ s : term, MEM s args ==> termsize s < termsize (Fn f args)
  #|thm DESCENDANT_DISTINCT = |- ∀ f : num, ∀ args : list(term), ¬MEM (Fn f args) args
  #|thm SUBTERM_REFL = |- ∀ t : term, subterm t t
  #|thm SUBTERM_TRANS = |- ∀ s t u : term, subterm s t ∧ subterm t u ==> subterm s u
  #|thm SUBTERM_ANTISYM = |- ∀ s t : term, subterm s t ∧ subterm t s ==> s = t
  #|thm SUBTERM_FVT = |- ∀ x : num, ∀ t : term, IN x (FVT t) ==> subterm (V x) t
  #|thm PSUBTERM_ANTISYM = |- ∀ s t : term, ¬(psubterm s t ∧ psubterm t s)
  #|thm SUBTERM_PSUBTERM_TRANS = |- ∀ s t u : term, subterm s t ∧ psubterm t u ==> psubterm s u
  #|thm PSUBTERM_CASES = |- ∀ s t : term, psubterm s t <=> (∃ f : num, ∃ args : list(term), ∃ u : term, t = Fn f args ∧ MEM u args ∧ subterm s u)
  #|thm SUBTERM_INSTANTIATION = |- ∀ i : num -> term, ∀ s t : term, subterm s t ==> subterm (termsubst i s) (termsubst i t)
  #|thm PSUBTERM_INSTANTIATION = |- ∀ i : num -> term, ∀ s t : term, psubterm s t ==> psubterm (termsubst i s) (termsubst i t)
  #|thm lpo_RULES = |- (∀ x : num, ∀ s : term, IN x (FVT s) ∧ ¬(s = V x) ==> `<<` (V x) s) ∧ (∀ fs : num, ∀ sargs : list(term), ∀ ft : num, ∀ targs : list(term), ∀ si : term, MEM si sargs ∧ (`<<` (Fn ft targs) si ∨ si = Fn ft targs) ==> `<<` (Fn ft targs) (Fn fs sargs)) ∧ (∀ fs ft : num, ∀ sargs targs : list(term), (fs > ft ∨ fs = ft ∧ LENGTH sargs > LENGTH targs) ∧ ALL (λ ti : term, `<<` ti (Fn fs sargs)) targs ==> `<<` (Fn ft targs) (Fn fs sargs)) ∧ (∀ f : num, ∀ sargs targs : list(term), ALL (λ ti : term, `<<` ti (Fn f sargs)) targs ∧ LEX `<<` targs sargs ==> `<<` (Fn f targs) (Fn f sargs))
  #|thm lpo_INDUCT = |- ∀ `<<'` : term -> term -> bool, (∀ x : num, ∀ s : term, IN x (FVT s) ∧ ¬(s = V x) ==> `<<'` (V x) s) ∧ (∀ fs : num, ∀ sargs : list(term), ∀ ft : num, ∀ targs : list(term), ∀ si : term, MEM si sargs ∧ (`<<'` (Fn ft targs) si ∨ si = Fn ft targs) ==> `<<'` (Fn ft targs) (Fn fs sargs)) ∧ (∀ fs ft : num, ∀ sargs targs : list(term), (fs > ft ∨ fs = ft ∧ LENGTH sargs > LENGTH targs) ∧ ALL (λ ti : term, `<<'` ti (Fn fs sargs)) targs ==> `<<'` (Fn ft targs) (Fn fs sargs)) ∧ (∀ f : num, ∀ sargs targs : list(term), ALL (λ ti : term, `<<'` ti (Fn f sargs)) targs ∧ LEX `<<'` targs sargs ==> `<<'` (Fn f targs) (Fn f sargs)) ==> (∀ a0 a1 : term, `<<` a0 a1 ==> `<<'` a0 a1)
  #|thm lpo_CASES = |- ∀ a0 a1 : term, `<<` a0 a1 <=> (∃ x : num, a0 = V x ∧ IN x (FVT a1) ∧ ¬(a1 = V x)) ∨ (∃ fs : num, ∃ sargs : list(term), ∃ ft : num, ∃ targs : list(term), ∃ si : term, a0 = Fn ft targs ∧ a1 = Fn fs sargs ∧ MEM si sargs ∧ (`<<` (Fn ft targs) si ∨ si = Fn ft targs)) ∨ (∃ fs ft : num, ∃ sargs targs : list(term), a0 = Fn ft targs ∧ a1 = Fn fs sargs ∧ (fs > ft ∨ fs = ft ∧ LENGTH sargs > LENGTH targs) ∧ ALL (λ ti : term, `<<` ti (Fn fs sargs)) targs) ∨ (∃ f : num, ∃ sargs targs : list(term), a0 = Fn f targs ∧ a1 = Fn f sargs ∧ ALL (λ ti : term, `<<` ti (Fn f sargs)) targs ∧ LEX `<<` targs sargs)
  #|thm LPO_CASES = |- (∀ s : term, ∀ x : num, `<<` s (V x) <=> F) ∧ (∀ x : num, ∀ t : term, `<<` (V x) t <=> IN x (FVT t) ∧ ¬(t = V x)) ∧ (∀ f : num, ∀ fargs : list(term), ∀ g : num, ∀ gargs : list(term), `<<` (Fn f fargs) (Fn g gargs) <=> (∃ gi : term, MEM gi gargs ∧ (`<<` (Fn f fargs) gi ∨ Fn f fargs = gi)) ∨ (∀ fi : term, MEM fi fargs ==> `<<` fi (Fn g gargs)) ∧ ((f < g ∨ f = g ∧ LENGTH fargs < LENGTH gargs) ∨ f = g ∧ LEX `<<` fargs gargs))
  #|thm LPO_FVT = |- ∀ s t : term, `<<` s t ==> SUBSET (FVT s) (FVT t)
  #|thm LPO_TRANS_INDUCT = |- ∀ n : num, ∀ r s t : term, termsize r + (termsize s + termsize t) = n ∧ `<<` t s ∧ `<<` s r ==> `<<` t r
  #|thm LPO_TRANS = |- ∀ s t u : term, `<<` s t ∧ `<<` t u ==> `<<` s u
  #|thm LPO_SUBTERM_LEMMA = |- ∀ f : num, ∀ args : list(term), ∀ a : term, MEM a args ==> `<<` a (Fn f args)
  #|thm LPO_SUBTERM = |- ∀ s t : term, subterm s t ==> s = t ∨ `<<` s t
  #|thm LPO_PSUBTERM = |- ∀ s t : term, psubterm s t ==> `<<` s t
  #|thm LPO_INSTANTIATION = |- ∀ i : num -> term, ∀ s t : term, `<<` s t ==> `<<` (termsubst i s) (termsubst i t)
  #|thm LPO_CONGRUENCE = [f : num, largs : list(term), rargs : list(term)] |- ∀ s t : term, `<<` s t ==> `<<` (Fn f (APPEND largs (CONS s rargs))) (Fn f (APPEND largs (CONS t rargs)))
  #|thm LPO_REFL = |- ∀ t : term, ¬`<<` t t
  #|thm LPO_WF = |- ∀ A : prod(num, num) -> bool, FINITE A ==> WF (λ s t : term, SUBSET (functions_term s) A ∧ SUBSET (functions_term t) A ∧ `<<` s t)
  #|thm LPO_SUBTERM_NOT = |- ∀ t s : term, subterm s t ==> ¬`<<` t s
  #|thm LEX_TOTAL = |- ∀ fargs gargs : list(term), LENGTH fargs = LENGTH gargs ∧ (∀ fi gi : term, MEM fi fargs ∧ MEM gi gargs ==> `<<` fi gi ∨ `<<` gi fi ∨ fi = gi) ==> LEX `<<` fargs gargs ∨ LEX `<<` gargs fargs ∨ fargs = gargs
  #|thm LPO_GROUND_COMPLETE = |- ∀ s t : term, FVT s = EMPTY[num] ∧ FVT t = EMPTY[num] ==> `<<` s t ∨ `<<` t s ∨ s = t
  #|
  #|state pair_def NONWF
  #|state pair_def (|- termsize = `@` (λ termsize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> term -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ x : num, termsize _v1 (V x) = 1) ∧ (∀ f : num, ∀ args : list(term), termsize _v1 (Fn f args) = ITLIST `+` (MAP (termsize _v1) args) 1)) (116, 101, 114, 109, 115, 105, 122, 101))
  #|state pair_def (|- LEX['?1] = `@` (λ LEX : prod(num, prod(num, num)) -> ('?1 -> '?1 -> bool) -> list('?1) -> list('?1) -> bool, ∀ _v1 : prod(num, prod(num, num)), (∀ `<<` : '?1 -> '?1 -> bool, ∀ l : list('?1), LEX _v1 `<<` NIL['?1] l <=> F) ∧ (∀ h : '?1, ∀ `<<` : '?1 -> '?1 -> bool, ∀ t l : list('?1), LEX _v1 `<<` (CONS h t) l <=> COND (l = NIL['?1]) F (COND (`<<` h (HD l)) (LENGTH t = LENGTH (TL l)) (h = HD l ∧ LEX _v1 `<<` t (TL l))))) (76, 69, 88))
  #|state pair_def psubterm
  #|state spec ["termsize"] termsize_EXISTS => termsize
  #|state spec ["LEX"] (|- ∃ LEX : ('?1 -> '?1 -> bool) -> list('?1) -> list('?1) -> bool, (∀ `<<` : '?1 -> '?1 -> bool, ∀ l : list('?1), LEX `<<` NIL['?1] l <=> F) ∧ (∀ h : '?1, ∀ `<<` : '?1 -> '?1 -> bool, ∀ t l : list('?1), LEX `<<` (CONS h t) l <=> COND (l = NIL['?1]) F (COND (`<<` h (HD l)) (LENGTH t = LENGTH (TL l)) (h = HD l ∧ LEX `<<` t (TL l))))) => (|- (∀ `<<` : '?1 -> '?1 -> bool, ∀ l : list('?1), LEX `<<` NIL['?1] l <=> F) ∧ (∀ h : '?1, ∀ `<<` : '?1 -> '?1 -> bool, ∀ t l : list('?1), LEX `<<` (CONS h t) l <=> COND (l = NIL['?1]) F (COND (`<<` h (HD l)) (LENGTH t = LENGTH (TL l)) (h = HD l ∧ LEX `<<` t (TL l)))))
  #|state ind_def subterm_RULES subterm_INDUCT subterm_CASES
  #|state ind_def lpo_RULES lpo_INDUCT lpo_CASES
  #|state mono MONO_LEX

///|
fn init {
  @theory.register_interface("Logic/lpo", theory_interface)
}
