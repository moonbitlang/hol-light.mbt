// Checked-in human-readable theory interface for Model/modelset.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/model/modelset`.

///|
pub let theory_interface : String =
  #|theory "Model/modelset"
  #|
  #|type ind_model/0
  #|type I/0
  #|type setlevel/0
  #|type V/0
  #|
  #|const `|->` : 'A -> 'B -> ('A -> 'B) -> 'A -> 'B
  #|const mk_ind : num -> ind_model
  #|const dest_ind : ind_model -> num
  #|const mk_I : num -> I
  #|const dest_I : I -> num
  #|const I_PAIR : prod(I, I) -> I
  #|const I_BOOL : bool -> I
  #|const I_IND : ind_model -> I
  #|const I_SET : (I -> bool) -> (I -> bool) -> I
  #|const _mk_setlevel : recspace(bool) -> setlevel
  #|const _dest_setlevel : setlevel -> recspace(bool)
  #|const _g_Model_modelset_1 : setlevel
  #|const _g_Model_modelset_2 : setlevel
  #|const _g_Model_modelset_3 : setlevel -> setlevel
  #|const _g_Model_modelset_4 : setlevel -> setlevel -> setlevel
  #|const Ur_bool : setlevel
  #|const Ur_ind : setlevel
  #|const Powerset : setlevel -> setlevel
  #|const Cartprod : setlevel -> setlevel -> setlevel
  #|const setlevel : setlevel -> I -> bool
  #|const universe : prod(setlevel, I) -> bool
  #|const mk_V : prod(setlevel, I) -> V
  #|const dest_V : V -> prod(setlevel, I)
  #|const droplevel : setlevel -> setlevel
  #|const isasetlevel : setlevel -> bool
  #|const level : V -> setlevel
  #|const element : V -> I
  #|const set : V -> I -> bool
  #|const isaset : V -> bool
  #|const `<:` : V -> V -> bool
  #|const `<=:` : V -> V -> bool
  #|const emptyset : setlevel -> V
  #|const suchthat : V -> (V -> bool) -> V
  #|const powerset : V -> V
  #|const pair : V -> V -> V
  #|const fst : V -> V
  #|const snd : V -> V
  #|const cartproduct : V -> V -> V
  #|const setunion : V -> V
  #|const True : V
  #|const False : V
  #|const boolset : V
  #|const indset : V
  #|const ch : V -> V
  #|const funspace : V -> V -> V
  #|const apply : V -> V -> V
  #|const abstract_ : V -> V -> (V -> V) -> V
  #|const boolean : bool -> V
  #|const holds : V -> V -> bool
  #|
  #|def `|->`['A, 'B] = (λ _v1 : 'A, λ _v2 : 'B, λ _v3 : 'A -> 'B, λ y : 'A, COND (y = _v1) _v2 (_v3 y))
  #|def I_PAIR = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(I, I) -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y : prod(I, I), f _v1 x = f _v1 y ==> x = y) (73, 95, 80, 65, 73, 82)
  #|def I_BOOL = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> bool -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y : bool, f _v1 x = f _v1 y ==> (x <=> y)) (73, 95, 66, 79, 79, 76)
  #|def I_IND = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> ind_model -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ x y : ind_model, f _v1 x = f _v1 y ==> x = y) (73, 95, 73, 78, 68)
  #|def I_SET = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> (I -> bool) -> (I -> bool) -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ s : I -> bool, `<_c` s UNIV[I] ==> (∀ t u : I -> bool, SUBSET t s ∧ SUBSET u s ∧ f _v1 s t = f _v1 s u ==> t = u)) (73, 95, 83, 69, 84)
  #|def _g_Model_modelset_1 = _mk_setlevel (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Model_modelset_2 = _mk_setlevel (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Model_modelset_3 = (λ a : setlevel, _mk_setlevel ((λ a : recspace(bool), CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (FCONS a (λ n : num, BOTTOM[bool]))) (_dest_setlevel a)))
  #|def _g_Model_modelset_4 = (λ a0 a1 : setlevel, _mk_setlevel ((λ a0 a1 : recspace(bool), CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[bool])))) (_dest_setlevel a0) (_dest_setlevel a1)))
  #|def Ur_bool = _g_Model_modelset_1
  #|def Ur_ind = _g_Model_modelset_2
  #|def Powerset = _g_Model_modelset_3
  #|def Cartprod = _g_Model_modelset_4
  #|def setlevel = `@` (λ setlevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> setlevel -> I -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), setlevel _v1 Ur_bool = IMAGE I_BOOL UNIV[bool] ∧ setlevel _v1 Ur_ind = IMAGE I_IND UNIV[ind_model] ∧ (∀ l1 l2 : setlevel, setlevel _v1 (Cartprod l1 l2) = IMAGE I_PAIR (GSPEC (λ `GEN%PVAR%1` : prod(I, I), ∃ x y : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel _v1 l1) ∧ IN y (setlevel _v1 l2)) (x, y)))) ∧ (∀ l : setlevel, setlevel _v1 (Powerset l) = IMAGE (I_SET (setlevel _v1 l)) (GSPEC (λ `GEN%PVAR%2` : I -> bool, ∃ s : I -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (setlevel _v1 l)) s)))) (115, 101, 116, 108, 101, 118, 101, 108)
  #|def universe = GSPEC (λ `GEN%PVAR%1` : prod(setlevel, I), ∃ t : setlevel, ∃ x : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel t)) (t, x))
  #|def droplevel = `@` (λ droplevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> setlevel -> setlevel, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ l : setlevel, droplevel _v1 (Powerset l) = l) (100, 114, 111, 112, 108, 101, 118, 101, 108)
  #|def isasetlevel = `@` (λ isasetlevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> setlevel -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (isasetlevel _v1 Ur_bool <=> F) ∧ (isasetlevel _v1 Ur_ind <=> F) ∧ (∀ l1 l2 : setlevel, isasetlevel _v1 (Cartprod l1 l2) <=> F) ∧ (∀ l : setlevel, isasetlevel _v1 (Powerset l) <=> T)) (105, 115, 97, 115, 101, 116, 108, 101, 118, 101, 108)
  #|def level = (λ _v1 : V, FST (dest_V _v1))
  #|def element = (λ _v1 : V, SND (dest_V _v1))
  #|def set = (λ _v1 : V, `@` (λ s : I -> bool, SUBSET s (setlevel (droplevel (level _v1))) ∧ I_SET (setlevel (droplevel (level _v1))) s = element _v1))
  #|def isaset = (λ _v1 : V, ∃ l : setlevel, level _v1 = Powerset l)
  #|def `<:` = (λ _v1 _v2 : V, level _v2 = Powerset (level _v1) ∧ IN (element _v1) (set _v2))
  #|def `<=:` = (λ _v1 _v2 : V, level _v1 = level _v2 ∧ (∀ x : V, `<:` x _v1 ==> `<:` x _v2))
  #|def emptyset = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> setlevel -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ l : setlevel, level (s _v1 l) = l ∧ (∀ x : V, ¬`<:` x (s _v1 l))) (101, 109, 112, 116, 121, 115, 101, 116)
  #|def suchthat = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> (V -> bool) -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, ∀ p : V -> bool, level (t _v1 s p) = level s ∧ (∀ x : V, `<:` x (t _v1 s p) <=> `<:` x s ∧ p x)) (115, 117, 99, 104, 116, 104, 97, 116)
  #|def powerset = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, level (t _v1 s) = Powerset (level s) ∧ (∀ x : V, `<:` x (t _v1 s) <=> `<=:` x s)) (112, 111, 119, 101, 114, 115, 101, 116)
  #|def pair = (λ _v1 _v2 : V, mk_V (Cartprod (level _v1) (level _v2), I_PAIR (element _v1, element _v2)))
  #|def fst = (λ _v1 : V, `@` (λ x : V, ∃ y : V, _v1 = pair x y))
  #|def snd = (λ _v1 : V, `@` (λ y : V, ∃ x : V, _v1 = pair x y))
  #|def cartproduct = `@` (λ u : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> V -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ s t : V, level (u _v1 s t) = Powerset (Cartprod (droplevel (level s)) (droplevel (level t))) ∧ (∀ z : V, `<:` z (u _v1 s t) <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t))) (99, 97, 114, 116, 112, 114, 111, 100, 117, 99, 116)
  #|def setunion = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, level (t _v1 s) = droplevel (level s) ∧ (∀ x : V, `<:` x (t _v1 s) <=> (∃ u : V, `<:` x u ∧ `<:` u s))) (115, 101, 116, 117, 110, 105, 111, 110)
  #|def True = mk_V (Ur_bool, I_BOOL T)
  #|def False = mk_V (Ur_bool, I_BOOL F)
  #|def boolset = mk_V (Powerset Ur_bool, I_SET (setlevel Ur_bool) (setlevel Ur_bool))
  #|def indset = mk_V (Powerset Ur_ind, I_SET (setlevel Ur_ind) (setlevel Ur_ind))
  #|def ch = `@` (λ ch : prod(num, num) -> V -> V, ∀ _v1 : prod(num, num), ∀ s : V, (∃ x : V, `<:` x s) ==> `<:` (ch _v1 s) s) (99, 104)
  #|def funspace = (λ _v1 _v2 : V, suchthat (powerset (cartproduct _v1 _v2)) (λ u : V, ∀ x : V, `<:` x _v1 ==> (∃! y : V, `<:` (pair x y) u)))
  #|def apply = (λ _v1 _v2 : V, `@` (λ y : V, `<:` (pair _v2 y) _v1))
  #|def abstract_ = (λ _v1 _v2 : V, λ _v3 : V -> V, suchthat (cartproduct _v1 _v2) (λ z : V, ∀ x y : V, pair x y = z ==> y = _v3 x))
  #|def boolean = (λ _v1 : bool, COND _v1 True False)
  #|def holds = (λ _v1 _v2 : V, apply _v1 _v2 = True)
  #|
  #|thm INJ_LEMMA = [f : '?1 -> '?2] |- (∀ x y : '?1, f x = f y ==> x = y) <=> (∀ x y : '?1, f x = f y <=> x = y)
  #|thm valmod = |- ∀ x : 'A, ∀ a : 'B, ∀ v : 'A -> 'B, `|->` x a v = (λ y : 'A, COND (y = x) a (v y))
  #|thm VALMOD = |- ∀ v : '?1 -> '?2, ∀ x : '?1, ∀ y : '?2, ∀ a : '?1, `|->` x y v a = COND (a = x) y (v a)
  #|thm VALMOD_BASIC = |- ∀ v : '?1 -> '?2, ∀ x : '?1, ∀ y : '?2, `|->` x y v x = y
  #|thm VALMOD_VALMOD_BASIC = |- ∀ v : '?1 -> '?2, ∀ a b : '?2, ∀ x : '?1, `|->` x a (`|->` x b v) = `|->` x a v
  #|thm VALMOD_REPEAT = |- ∀ v : '?1 -> '?2, ∀ x : '?1, `|->` x (v x) v = v
  #|thm FORALL_VALMOD = [P : ('?1 -> '?2) -> bool] |- ∀ x : '?1, (∀ v : '?1 -> '?2, ∀ a : '?2, P (`|->` x a v)) <=> (∀ v : '?1 -> '?2, P v)
  #|thm VALMOD_SWAP = |- ∀ v : '?1 -> '?2, ∀ x y : '?1, ∀ a b : '?2, ¬(x = y) ==> `|->` x a (`|->` y b v) = `|->` y b (`|->` x a v)
  #|thm ind_model_tybij_th = |- ∃ x : num, IN x (`@` (λ s : num -> bool, ¬(s = EMPTY[num]) ∧ FINITE s))
  #|thm ind_model_tybij = |- (∀ a : ind_model, mk_ind (dest_ind a) = a) ∧ (∀ r : num, IN r (`@` (λ s : num -> bool, ¬(s = EMPTY[num]) ∧ FINITE s)) <=> dest_ind (mk_ind r) = r)
  #|thm inacc_tybij_th = |- ∃ x : num, IN x UNIV[num]
  #|thm inacc_tybij = |- (∀ a : I, mk_I (dest_I a) = a) ∧ (∀ r : num, IN r UNIV[num] <=> dest_I (mk_I r) = r)
  #|thm I_AXIOM = |- `<_c` UNIV[ind_model] UNIV[I] ∧ (∀ s : 'A -> bool, `<_c` s UNIV[I] ==> `<_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s) t)) UNIV[I])
  #|thm I_INFINITE = |- INFINITE UNIV[I]
  #|thm I_PAIR_EXISTS = |- ∃ f : prod(I, I) -> I, ∀ x y : prod(I, I), f x = f y ==> x = y
  #|thm I_PAIR = |- ∀ x y : prod(I, I), I_PAIR x = I_PAIR y <=> x = y
  #|thm CARD_BOOL_LT_I = |- `<_c` UNIV[bool] UNIV[I]
  #|thm I_BOOL_EXISTS = |- ∃ f : bool -> I, ∀ x y : bool, f x = f y ==> (x <=> y)
  #|thm I_BOOL = |- ∀ x y : bool, I_BOOL x = I_BOOL y <=> x <=> y
  #|thm I_IND_EXISTS = |- ∃ f : ind_model -> I, ∀ x y : ind_model, f x = f y ==> x = y
  #|thm I_IND = |- ∀ x y : ind_model, I_IND x = I_IND y <=> x = y
  #|thm I_SET_EXISTS = |- ∀ s : I -> bool, `<_c` s UNIV[I] ==> (∃ f : (I -> bool) -> I, ∀ t u : I -> bool, SUBSET t s ∧ SUBSET u s ∧ f t = f u ==> t = u)
  #|thm I_SET = |- ∀ s : I -> bool, `<_c` s UNIV[I] ==> (∀ t u : I -> bool, SUBSET t s ∧ SUBSET u s ∧ I_SET s t = I_SET s u ==> t = u)
  #|thm setlevel_INDUCT = |- ∀ P : setlevel -> bool, P Ur_bool ∧ P Ur_ind ∧ (∀ a : setlevel, P a ==> P (Powerset a)) ∧ (∀ a0 a1 : setlevel, P a0 ∧ P a1 ==> P (Cartprod a0 a1)) ==> (∀ x : setlevel, P x)
  #|thm setlevel_RECURSION = |- ∀ f0 f1 : 'Z, ∀ f2 : setlevel -> 'Z -> 'Z, ∀ f3 : setlevel -> setlevel -> 'Z -> 'Z -> 'Z, ∃ fn_ : setlevel -> 'Z, fn_ Ur_bool = f0 ∧ fn_ Ur_ind = f1 ∧ (∀ a : setlevel, fn_ (Powerset a) = f2 a (fn_ a)) ∧ (∀ a0 a1 : setlevel, fn_ (Cartprod a0 a1) = f3 a0 a1 (fn_ a0) (fn_ a1))
  #|thm setlevel_DISTINCT = |- ¬(Ur_bool = Ur_ind) ∧ (∀ a' : setlevel, ¬(Ur_bool = Powerset a')) ∧ (∀ a0' a1' : setlevel, ¬(Ur_bool = Cartprod a0' a1')) ∧ (∀ a' : setlevel, ¬(Ur_ind = Powerset a')) ∧ (∀ a0' a1' : setlevel, ¬(Ur_ind = Cartprod a0' a1')) ∧ (∀ a a0' a1' : setlevel, ¬(Powerset a = Cartprod a0' a1'))
  #|thm setlevel_INJ = |- (∀ a a' : setlevel, Powerset a = Powerset a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : setlevel, Cartprod a0 a1 = Cartprod a0' a1' <=> a0 = a0' ∧ a1 = a1')
  #|thm setlevel = [l1 : setlevel, l2 : setlevel, l : setlevel] |- setlevel Ur_bool = IMAGE I_BOOL UNIV[bool] ∧ setlevel Ur_ind = IMAGE I_IND UNIV[ind_model] ∧ setlevel (Cartprod l1 l2) = IMAGE I_PAIR (GSPEC (λ `GEN%PVAR%1` : prod(I, I), ∃ x y : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel l1) ∧ IN y (setlevel l2)) (x, y))) ∧ setlevel (Powerset l) = IMAGE (I_SET (setlevel l)) (GSPEC (λ `GEN%PVAR%2` : I -> bool, ∃ s : I -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (setlevel l)) s))
  #|thm SETLEVEL_CARD = |- ∀ l : setlevel, `<_c` (setlevel l) UNIV[I]
  #|thm I_SET_SETLEVEL = |- ∀ l : setlevel, ∀ s t : I -> bool, SUBSET s (setlevel l) ∧ SUBSET t (setlevel l) ∧ I_SET (setlevel l) s = I_SET (setlevel l) t ==> s = t
  #|thm universe = |- universe = GSPEC (λ `GEN%PVAR%1` : prod(setlevel, I), ∃ t : setlevel, ∃ x : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel t)) (t, x))
  #|thm v_tybij_th = |- ∃ a : prod(setlevel, I), IN a universe
  #|thm v_tybij = |- (∀ a : V, mk_V (dest_V a) = a) ∧ (∀ r : prod(setlevel, I), IN r universe <=> dest_V (mk_V r) = r)
  #|thm V_TYBIJ = |- ∀ l : setlevel, ∀ e : I, IN e (setlevel l) <=> dest_V (mk_V (l, e)) = (l, e)
  #|thm droplevel = [l : setlevel] |- droplevel (Powerset l) = l
  #|thm isasetlevel = [l1 : setlevel, l2 : setlevel, l : setlevel] |- (isasetlevel Ur_bool <=> F) ∧ (isasetlevel Ur_ind <=> F) ∧ (isasetlevel (Cartprod l1 l2) <=> F) ∧ (isasetlevel (Powerset l) <=> T)
  #|thm level = |- ∀ x : V, level x = FST (dest_V x)
  #|thm element = |- ∀ x : V, element x = SND (dest_V x)
  #|thm ELEMENT_IN_LEVEL = |- ∀ x : V, IN (element x) (setlevel (level x))
  #|thm SET = |- ∀ x : V, mk_V (level x, element x) = x
  #|thm set = |- ∀ x : V, set x = `@` (λ s : I -> bool, SUBSET s (setlevel (droplevel (level x))) ∧ I_SET (setlevel (droplevel (level x))) s = element x)
  #|thm isaset = |- ∀ x : V, isaset x <=> (∃ l : setlevel, level x = Powerset l)
  #|thm inset = |- ∀ x s : V, `<:` x s <=> level s = Powerset (level x) ∧ IN (element x) (set s)
  #|thm subset_def = |- ∀ s t : V, `<=:` s t <=> level s = level t ∧ (∀ x : V, `<:` x s ==> `<:` x t)
  #|thm MEMBERS_ISASET = |- ∀ x s : V, `<:` x s ==> isaset s
  #|thm LEVEL_NONEMPTY = |- ∀ l : setlevel, ∃ x : I, IN x (setlevel l)
  #|thm LEVEL_SET_EXISTS = |- ∀ l : setlevel, ∃ s : V, level s = l
  #|thm MK_V_CLAUSES = [l : setlevel, e : I] |- IN e (setlevel l) ==> level (mk_V (l, e)) = l ∧ element (mk_V (l, e)) = e
  #|thm MK_V_SET = [l : setlevel, s : I -> bool] |- SUBSET s (setlevel l) ==> set (mk_V (Powerset l, I_SET (setlevel l) s)) = s ∧ level (mk_V (Powerset l, I_SET (setlevel l) s)) = Powerset l ∧ element (mk_V (Powerset l, I_SET (setlevel l) s)) = I_SET (setlevel l) s
  #|thm EMPTY_EXISTS = |- ∀ l : setlevel, ∃ s : V, level s = l ∧ (∀ x : V, ¬`<:` x s)
  #|thm EMPTY_SET = |- ∀ l : setlevel, level (emptyset l) = l ∧ (∀ x : V, ¬`<:` x (emptyset l))
  #|thm COMPREHENSION_EXISTS = |- ∀ s : V, ∀ p : V -> bool, ∃ t : V, level t = level s ∧ (∀ x : V, `<:` x t <=> `<:` x s ∧ p x)
  #|thm SUCHTHAT = |- ∀ s : V, ∀ p : V -> bool, level (suchthat s p) = level s ∧ (∀ x : V, `<:` x (suchthat s p) <=> `<:` x s ∧ p x)
  #|thm SETLEVEL_EXISTS = |- ∀ l : setlevel, ∃ s : V, level s = Powerset l ∧ (∀ x : V, `<:` x s <=> level x = l ∧ IN (element x) (setlevel l))
  #|thm SET_DECOMP = |- ∀ s : V, isaset s ==> SUBSET (set s) (setlevel (droplevel (level s))) ∧ I_SET (setlevel (droplevel (level s))) (set s) = element s
  #|thm SET_SUBSET_SETLEVEL = |- ∀ s : V, isaset s ==> SUBSET (set s) (setlevel (droplevel (level s)))
  #|thm POWERSET_EXISTS = |- ∀ s : V, ∃ t : V, level t = Powerset (level s) ∧ (∀ x : V, `<:` x t <=> `<=:` x s)
  #|thm POWERSET = |- ∀ s : V, level (powerset s) = Powerset (level s) ∧ (∀ x : V, `<:` x (powerset s) <=> `<=:` x s)
  #|thm pair = |- ∀ x y : V, pair x y = mk_V (Cartprod (level x) (level y), I_PAIR (element x, element y))
  #|thm PAIR_IN_LEVEL = |- ∀ x y : I, ∀ l m : setlevel, IN x (setlevel l) ∧ IN y (setlevel m) ==> IN (I_PAIR (x, y)) (setlevel (Cartprod l m))
  #|thm DEST_MK_PAIR = [x : V, y : V] |- dest_V (mk_V (Cartprod (level x) (level y), I_PAIR (element x, element y))) = (Cartprod (level x) (level y), I_PAIR (element x, element y))
  #|thm PAIR_INJ = |- ∀ x1 y1 x2 y2 : V, pair x1 y1 = pair x2 y2 <=> x1 = x2 ∧ y1 = y2
  #|thm LEVEL_PAIR = |- ∀ x y : V, level (pair x y) = Cartprod (level x) (level y)
  #|thm fst_def = |- ∀ p : V, fst p = `@` (λ x : V, ∃ y : V, p = pair x y)
  #|thm snd_def = |- ∀ p : V, snd p = `@` (λ y : V, ∃ x : V, p = pair x y)
  #|thm PAIR_CLAUSES = |- ∀ x y : V, fst (pair x y) = x ∧ snd (pair x y) = y
  #|thm CARTESIAN_EXISTS = |- ∀ s t : V, ∃ u : V, level u = Powerset (Cartprod (droplevel (level s)) (droplevel (level t))) ∧ (∀ z : V, `<:` z u <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t))
  #|thm CARTPRODUCT = |- ∀ s t : V, level (cartproduct s t) = Powerset (Cartprod (droplevel (level s)) (droplevel (level t))) ∧ (∀ z : V, `<:` z (cartproduct s t) <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t))
  #|thm IN_SET_ELEMENT = [e : I] |- ∀ s : V, isaset s ∧ IN e (set s) ==> (∃ x : V, e = element x ∧ level s = Powerset (level x) ∧ `<:` x s)
  #|thm SUBSET_ALT = [s : V, t : V] |- isaset s ∧ isaset t ==> (`<=:` s t <=> level s = level t ∧ SUBSET (set s) (set t))
  #|thm SUBSET_ANTISYM_LEVEL = |- ∀ s t : V, isaset s ∧ isaset t ∧ `<=:` s t ∧ `<=:` t s ==> s = t
  #|thm EXTENSIONALITY_LEVEL = |- ∀ s t : V, isaset s ∧ isaset t ∧ level s = level t ∧ (∀ x : V, `<:` x s <=> `<:` x t) ==> s = t
  #|thm EXTENSIONALITY_NONEMPTY = |- ∀ s t : V, (∃ x : V, `<:` x s) ∧ (∃ x : V, `<:` x t) ∧ (∀ x : V, `<:` x s <=> `<:` x t) ==> s = t
  #|thm UNION_EXISTS = |- ∀ s : V, ∃ t : V, level t = droplevel (level s) ∧ (∀ x : V, `<:` x t <=> (∃ u : V, `<:` x u ∧ `<:` u s))
  #|thm SETUNION = |- ∀ s : V, level (setunion s) = droplevel (level s) ∧ (∀ x : V, `<:` x (setunion s) <=> (∃ u : V, `<:` x u ∧ `<:` u s))
  #|thm true_def = |- True = mk_V (Ur_bool, I_BOOL T)
  #|thm false_def = |- False = mk_V (Ur_bool, I_BOOL F)
  #|thm boolset = |- boolset = mk_V (Powerset Ur_bool, I_SET (setlevel Ur_bool) (setlevel Ur_bool))
  #|thm IN_BOOL = |- ∀ x : V, `<:` x boolset <=> x = True ∨ x = False
  #|thm TRUE_NE_FALSE = |- ¬(True = False)
  #|thm BOOLEAN_EQ = |- ∀ x y : V, `<:` x boolset ∧ `<:` y boolset ∧ (x = True <=> y = True) ==> x = y
  #|thm indset = |- indset = mk_V (Powerset Ur_ind, I_SET (setlevel Ur_ind) (setlevel Ur_ind))
  #|thm INDSET_IND_MODEL = |- ∃ f : ind_model -> V, (∀ i : ind_model, `<:` (f i) indset) ∧ (∀ i j : ind_model, f i = f j ==> i = j)
  #|thm INDSET_INHABITED = |- ∃ x : V, `<:` x indset
  #|thm ch = |- ∀ s : V, (∃ x : V, `<:` x s) ==> `<:` (ch s) s
  #|thm IN_POWERSET = |- ∀ x s : V, `<:` x (powerset s) <=> `<=:` x s
  #|thm IN_CARTPRODUCT = |- ∀ z s t : V, `<:` z (cartproduct s t) <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t)
  #|thm IN_COMPREHENSION = |- ∀ p : V -> bool, ∀ s x : V, `<:` x (suchthat s p) <=> `<:` x s ∧ p x
  #|thm CARTPRODUCT_INHABITED = [s : V, t : V] |- (∃ x : V, `<:` x s) ∧ (∃ y : V, `<:` y t) ==> (∃ z : V, `<:` z (cartproduct s t))
  #|thm funspace = |- ∀ t s : V, funspace s t = suchthat (powerset (cartproduct s t)) (λ u : V, ∀ x : V, `<:` x s ==> (∃! y : V, `<:` (pair x y) u))
  #|thm apply_def = |- ∀ x f : V, apply f x = `@` (λ y : V, `<:` (pair x y) f)
  #|thm abstract = |- ∀ s t : V, ∀ f : V -> V, abstract_ s t f = suchthat (cartproduct s t) (λ z : V, ∀ x y : V, pair x y = z ==> y = f x)
  #|thm APPLY_ABSTRACT = [f : V -> V] |- ∀ x s t : V, `<:` x s ∧ `<:` (f x) t ==> apply (abstract_ s t f) x = f x
  #|thm APPLY_IN_RANSPACE = |- ∀ f x s t : V, `<:` x s ∧ `<:` f (funspace s t) ==> `<:` (apply f x) t
  #|thm ABSTRACT_IN_FUNSPACE = |- ∀ f : V -> V, ∀ x : '?1, ∀ s t : V, (∀ x : V, `<:` x s ==> `<:` (f x) t) ==> `<:` (abstract_ s t f) (funspace s t)
  #|thm FUNSPACE_INHABITED = |- ∀ s t : V, ((∃ x : V, `<:` x s) ==> (∃ y : V, `<:` y t)) ==> (∃ f : V, `<:` f (funspace s t))
  #|thm ABSTRACT_EQ = |- ∀ s t1 t2 : V, ∀ f g : V -> V, (∃ x : V, `<:` x s) ∧ (∀ x : V, `<:` x s ==> `<:` (f x) t1 ∧ `<:` (g x) t2 ∧ f x = g x) ==> abstract_ s t1 f = abstract_ s t2 g
  #|thm boolean = |- ∀ b : bool, boolean b = COND b True False
  #|thm holds = |- ∀ s x : V, holds s x <=> apply s x = True
  #|thm BOOLEAN_IN_BOOLSET = |- ∀ b : bool, `<:` (boolean b) boolset
  #|thm BOOLEAN_EQ_TRUE = |- ∀ b : bool, boolean b = True <=> b
  #|
  #|state pair_def valmod
  #|state pair_def (|- I_PAIR = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(I, I) -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y : prod(I, I), f _v1 x = f _v1 y ==> x = y) (73, 95, 80, 65, 73, 82))
  #|state pair_def (|- I_BOOL = `@` (λ f : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> bool -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ x y : bool, f _v1 x = f _v1 y ==> (x <=> y)) (73, 95, 66, 79, 79, 76))
  #|state pair_def (|- I_IND = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> ind_model -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ x y : ind_model, f _v1 x = f _v1 y ==> x = y) (73, 95, 73, 78, 68))
  #|state pair_def (|- I_SET = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> (I -> bool) -> (I -> bool) -> I, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ s : I -> bool, `<_c` s UNIV[I] ==> (∀ t u : I -> bool, SUBSET t s ∧ SUBSET u s ∧ f _v1 s t = f _v1 s u ==> t = u)) (73, 95, 83, 69, 84))
  #|state pair_def (|- _g_Model_modelset_1 = _mk_setlevel (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Model_modelset_2 = _mk_setlevel (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Model_modelset_3 = (λ a : setlevel, _mk_setlevel ((λ a : recspace(bool), CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (FCONS a (λ n : num, BOTTOM[bool]))) (_dest_setlevel a))))
  #|state pair_def (|- _g_Model_modelset_4 = (λ a0 a1 : setlevel, _mk_setlevel ((λ a0 a1 : recspace(bool), CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[bool])))) (_dest_setlevel a0) (_dest_setlevel a1))))
  #|state pair_def (|- Ur_bool = _g_Model_modelset_1)
  #|state pair_def (|- Ur_ind = _g_Model_modelset_2)
  #|state pair_def (|- Powerset = _g_Model_modelset_3)
  #|state pair_def (|- Cartprod = _g_Model_modelset_4)
  #|state pair_def (|- setlevel = `@` (λ setlevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> setlevel -> I -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), setlevel _v1 Ur_bool = IMAGE I_BOOL UNIV[bool] ∧ setlevel _v1 Ur_ind = IMAGE I_IND UNIV[ind_model] ∧ (∀ l1 l2 : setlevel, setlevel _v1 (Cartprod l1 l2) = IMAGE I_PAIR (GSPEC (λ `GEN%PVAR%1` : prod(I, I), ∃ x y : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel _v1 l1) ∧ IN y (setlevel _v1 l2)) (x, y)))) ∧ (∀ l : setlevel, setlevel _v1 (Powerset l) = IMAGE (I_SET (setlevel _v1 l)) (GSPEC (λ `GEN%PVAR%2` : I -> bool, ∃ s : I -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (setlevel _v1 l)) s)))) (115, 101, 116, 108, 101, 118, 101, 108))
  #|state pair_def universe
  #|state pair_def (|- droplevel = `@` (λ droplevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> setlevel -> setlevel, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ l : setlevel, droplevel _v1 (Powerset l) = l) (100, 114, 111, 112, 108, 101, 118, 101, 108))
  #|state pair_def (|- isasetlevel = `@` (λ isasetlevel : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> setlevel -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (isasetlevel _v1 Ur_bool <=> F) ∧ (isasetlevel _v1 Ur_ind <=> F) ∧ (∀ l1 l2 : setlevel, isasetlevel _v1 (Cartprod l1 l2) <=> F) ∧ (∀ l : setlevel, isasetlevel _v1 (Powerset l) <=> T)) (105, 115, 97, 115, 101, 116, 108, 101, 118, 101, 108))
  #|state pair_def level
  #|state pair_def element
  #|state pair_def set
  #|state pair_def isaset
  #|state pair_def inset
  #|state pair_def subset_def
  #|state pair_def (|- emptyset = `@` (λ s : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> setlevel -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ l : setlevel, level (s _v1 l) = l ∧ (∀ x : V, ¬`<:` x (s _v1 l))) (101, 109, 112, 116, 121, 115, 101, 116))
  #|state pair_def (|- suchthat = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> (V -> bool) -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, ∀ p : V -> bool, level (t _v1 s p) = level s ∧ (∀ x : V, `<:` x (t _v1 s p) <=> `<:` x s ∧ p x)) (115, 117, 99, 104, 116, 104, 97, 116))
  #|state pair_def (|- powerset = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, level (t _v1 s) = Powerset (level s) ∧ (∀ x : V, `<:` x (t _v1 s) <=> `<=:` x s)) (112, 111, 119, 101, 114, 115, 101, 116))
  #|state pair_def pair
  #|state pair_def fst_def
  #|state pair_def snd_def
  #|state pair_def (|- cartproduct = `@` (λ u : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> V -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ s t : V, level (u _v1 s t) = Powerset (Cartprod (droplevel (level s)) (droplevel (level t))) ∧ (∀ z : V, `<:` z (u _v1 s t) <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t))) (99, 97, 114, 116, 112, 114, 111, 100, 117, 99, 116))
  #|state pair_def (|- setunion = `@` (λ t : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> V -> V, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), ∀ s : V, level (t _v1 s) = droplevel (level s) ∧ (∀ x : V, `<:` x (t _v1 s) <=> (∃ u : V, `<:` x u ∧ `<:` u s))) (115, 101, 116, 117, 110, 105, 111, 110))
  #|state pair_def true_def
  #|state pair_def false_def
  #|state pair_def boolset
  #|state pair_def indset
  #|state pair_def (|- ch = `@` (λ ch : prod(num, num) -> V -> V, ∀ _v1 : prod(num, num), ∀ s : V, (∃ x : V, `<:` x s) ==> `<:` (ch _v1 s) s) (99, 104))
  #|state pair_def funspace
  #|state pair_def apply_def
  #|state pair_def abstract
  #|state pair_def boolean
  #|state pair_def holds
  #|state spec ["I_PAIR"] I_PAIR_EXISTS => (|- ∀ x y : prod(I, I), I_PAIR x = I_PAIR y ==> x = y)
  #|state spec ["I_BOOL"] I_BOOL_EXISTS => (|- ∀ x y : bool, I_BOOL x = I_BOOL y ==> (x <=> y))
  #|state spec ["I_IND"] I_IND_EXISTS => (|- ∀ x y : ind_model, I_IND x = I_IND y ==> x = y)
  #|state spec ["I_SET"] (|- ∃ f : (I -> bool) -> (I -> bool) -> I, ∀ s : I -> bool, `<_c` s UNIV[I] ==> (∀ t u : I -> bool, SUBSET t s ∧ SUBSET u s ∧ f s t = f s u ==> t = u)) => I_SET
  #|state spec ["setlevel"] (|- ∃ setlevel : setlevel -> I -> bool, setlevel Ur_bool = IMAGE I_BOOL UNIV[bool] ∧ setlevel Ur_ind = IMAGE I_IND UNIV[ind_model] ∧ (∀ l1 l2 : setlevel, setlevel (Cartprod l1 l2) = IMAGE I_PAIR (GSPEC (λ `GEN%PVAR%1` : prod(I, I), ∃ x y : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel l1) ∧ IN y (setlevel l2)) (x, y)))) ∧ (∀ l : setlevel, setlevel (Powerset l) = IMAGE (I_SET (setlevel l)) (GSPEC (λ `GEN%PVAR%2` : I -> bool, ∃ s : I -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (setlevel l)) s)))) => (|- setlevel Ur_bool = IMAGE I_BOOL UNIV[bool] ∧ setlevel Ur_ind = IMAGE I_IND UNIV[ind_model] ∧ (∀ l1 l2 : setlevel, setlevel (Cartprod l1 l2) = IMAGE I_PAIR (GSPEC (λ `GEN%PVAR%1` : prod(I, I), ∃ x y : I, SETSPEC `GEN%PVAR%1` (IN x (setlevel l1) ∧ IN y (setlevel l2)) (x, y)))) ∧ (∀ l : setlevel, setlevel (Powerset l) = IMAGE (I_SET (setlevel l)) (GSPEC (λ `GEN%PVAR%2` : I -> bool, ∃ s : I -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (setlevel l)) s))))
  #|state spec ["droplevel"] (|- ∃ droplevel : setlevel -> setlevel, ∀ l : setlevel, droplevel (Powerset l) = l) => (|- ∀ l : setlevel, droplevel (Powerset l) = l)
  #|state spec ["isasetlevel"] (|- ∃ isasetlevel : setlevel -> bool, (isasetlevel Ur_bool <=> F) ∧ (isasetlevel Ur_ind <=> F) ∧ (∀ l1 l2 : setlevel, isasetlevel (Cartprod l1 l2) <=> F) ∧ (∀ l : setlevel, isasetlevel (Powerset l) <=> T)) => (|- (isasetlevel Ur_bool <=> F) ∧ (isasetlevel Ur_ind <=> F) ∧ (∀ l1 l2 : setlevel, isasetlevel (Cartprod l1 l2) <=> F) ∧ (∀ l : setlevel, isasetlevel (Powerset l) <=> T))
  #|state spec ["emptyset"] (|- ∃ s : setlevel -> V, ∀ l : setlevel, level (s l) = l ∧ (∀ x : V, ¬`<:` x (s l))) => EMPTY_SET
  #|state spec ["suchthat"] (|- ∃ t : V -> (V -> bool) -> V, ∀ s : V, ∀ p : V -> bool, level (t s p) = level s ∧ (∀ x : V, `<:` x (t s p) <=> `<:` x s ∧ p x)) => SUCHTHAT
  #|state spec ["powerset"] (|- ∃ t : V -> V, ∀ s : V, level (t s) = Powerset (level s) ∧ (∀ x : V, `<:` x (t s) <=> `<=:` x s)) => POWERSET
  #|state spec ["cartproduct"] (|- ∃ u : V -> V -> V, ∀ s t : V, level (u s t) = Powerset (Cartprod (droplevel (level s)) (droplevel (level t))) ∧ (∀ z : V, `<:` z (u s t) <=> (∃ x y : V, z = pair x y ∧ `<:` x s ∧ `<:` y t))) => CARTPRODUCT
  #|state spec ["setunion"] (|- ∃ t : V -> V, ∀ s : V, level (t s) = droplevel (level s) ∧ (∀ x : V, `<:` x (t s) <=> (∃ u : V, `<:` x u ∧ `<:` u s))) => SETUNION
  #|state spec ["ch"] (|- ∃ ch : V -> V, ∀ s : V, (∃ x : V, `<:` x s) ==> `<:` (ch s) s) => ch
  #|state tydef ("ind_model", "mk_ind", "dest_ind") ind_model_tybij_th ind_model_tybij
  #|state tydef ("I", "mk_I", "dest_I") inacc_tybij_th inacc_tybij
  #|state tydef ("V", "mk_V", "dest_V") v_tybij_th v_tybij
  #|state ind_store ("setlevel", 4) setlevel_INDUCT setlevel_RECURSION
  #|state ind_type "enum Setlevel { Ur_bool; Ur_ind; Powerset(Setlevel); Cartprod(Setlevel, Setlevel) }" setlevel_INDUCT setlevel_RECURSION
  #|state distinct "setlevel" setlevel_DISTINCT
  #|state injective "setlevel" setlevel_INJ

///|
fn init {
  @theory.register_interface("Model/modelset", theory_interface)
}
