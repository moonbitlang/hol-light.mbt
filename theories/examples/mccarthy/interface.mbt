// Checked-in human-readable theory interface for Examples/mccarthy.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/mccarthy`.

///|
pub let theory_interface : String =
  #|theory "Examples/mccarthy"
  #|
  #|type string/0
  #|type exp/0
  #|type cell/0
  #|type inst/0
  #|
  #|const _mk_string : recspace(list(int)) -> string
  #|const _dest_string : string -> recspace(list(int))
  #|const _g_Examples_mccarthy_1 : list(int) -> string
  #|const String : list(int) -> string
  #|const _mk_exp : recspace(prod(num, list(char))) -> exp
  #|const _dest_exp : exp -> recspace(prod(num, list(char)))
  #|const _g_Examples_mccarthy_2 : num -> exp
  #|const _g_Examples_mccarthy_3 : list(char) -> exp
  #|const _g_Examples_mccarthy_4 : exp -> exp -> exp
  #|const Lit : num -> exp
  #|const Var : list(char) -> exp
  #|const Plus : exp -> exp -> exp
  #|const E : exp -> (list(char) -> num) -> num
  #|const _mk_cell : recspace(num) -> cell
  #|const _dest_cell : cell -> recspace(num)
  #|const _g_Examples_mccarthy_5 : cell
  #|const _g_Examples_mccarthy_6 : num -> cell
  #|const Acc : cell
  #|const Reg : num -> cell
  #|const _mk_inst : recspace(num) -> inst
  #|const _dest_inst : inst -> recspace(num)
  #|const _g_Examples_mccarthy_7 : num -> inst
  #|const _g_Examples_mccarthy_8 : num -> inst
  #|const _g_Examples_mccarthy_9 : num -> inst
  #|const _g_Examples_mccarthy_10 : num -> inst
  #|const LI : num -> inst
  #|const LOAD : num -> inst
  #|const STO : num -> inst
  #|const ADD : num -> inst
  #|const update : '?1 -> '?2 -> ('?1 -> '?2) -> '?1 -> '?2
  #|const S : inst -> (cell -> num) -> cell -> num
  #|const S' : list(inst) -> (cell -> num) -> cell -> num
  #|const C : exp -> (list(char) -> num) -> num -> list(inst)
  #|
  #|def _g_Examples_mccarthy_1 = (λ a : list(int), _mk_string ((λ a : list(int), CONSTR 0 a (λ n : num, BOTTOM[list(int)])) a))
  #|def String = _g_Examples_mccarthy_1
  #|def _g_Examples_mccarthy_2 = (λ a : num, _mk_exp ((λ a : num, CONSTR 0 (a, `@` (λ v : list(char), T)) (λ n : num, BOTTOM[prod(num, list(char))])) a))
  #|def _g_Examples_mccarthy_3 = (λ a : list(char), _mk_exp ((λ a : list(char), CONSTR (SUC 0) (`@` (λ v : num, T), a) (λ n : num, BOTTOM[prod(num, list(char))])) a))
  #|def _g_Examples_mccarthy_4 = (λ a0 a1 : exp, _mk_exp ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_exp a0) (_dest_exp a1)))
  #|def Lit = _g_Examples_mccarthy_2
  #|def Var = _g_Examples_mccarthy_3
  #|def Plus = _g_Examples_mccarthy_4
  #|def E = `@` (λ E : num -> exp -> (list(char) -> num) -> num, ∀ _v1 : num, (∀ s : list(char) -> num, ∀ n : num, E _v1 (Lit n) s = n) ∧ (∀ s : list(char) -> num, ∀ v : list(char), E _v1 (Var v) s = s v) ∧ (∀ e1 e2 : exp, ∀ s : list(char) -> num, E _v1 (Plus e1 e2) s = E _v1 e1 s + E _v1 e2 s)) 69
  #|def _g_Examples_mccarthy_5 = _mk_cell (CONSTR 0 (`@` (λ v : num, T)) (λ n : num, BOTTOM[num]))
  #|def _g_Examples_mccarthy_6 = (λ a : num, _mk_cell ((λ a : num, CONSTR (SUC 0) a (λ n : num, BOTTOM[num])) a))
  #|def Acc = _g_Examples_mccarthy_5
  #|def Reg = _g_Examples_mccarthy_6
  #|def _g_Examples_mccarthy_7 = (λ a : num, _mk_inst ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a))
  #|def _g_Examples_mccarthy_8 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC 0) a (λ n : num, BOTTOM[num])) a))
  #|def _g_Examples_mccarthy_9 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[num])) a))
  #|def _g_Examples_mccarthy_10 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC (SUC (SUC 0))) a (λ n : num, BOTTOM[num])) a))
  #|def LI = _g_Examples_mccarthy_7
  #|def LOAD = _g_Examples_mccarthy_8
  #|def STO = _g_Examples_mccarthy_9
  #|def ADD = _g_Examples_mccarthy_10
  #|def update['?1, '?2] = (λ _v1 : '?1, λ _v2 : '?2, λ _v3 : '?1 -> '?2, λ _v4 : '?1, COND (_v4 = _v1) _v2 (_v3 _v4))
  #|def S = `@` (λ S : num -> inst -> (cell -> num) -> cell -> num, ∀ _v1 : num, (∀ n : num, ∀ s : cell -> num, S _v1 (LI n) s = update Acc n s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (LOAD r) s = update Acc (s (Reg r)) s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (STO r) s = update (Reg r) (s Acc) s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (ADD r) s = update Acc (s (Reg r) + s Acc) s)) 83
  #|def S' = `@` (λ S' : prod(num, num) -> list(inst) -> (cell -> num) -> cell -> num, ∀ _v1 : prod(num, num), (∀ s : cell -> num, S' _v1 NIL[inst] s = s) ∧ (∀ rest : list(inst), ∀ inst : inst, ∀ s : cell -> num, S' _v1 (CONS inst rest) s = S' _v1 rest (S inst s))) (83, 39)
  #|def C = `@` (λ C : num -> exp -> (list(char) -> num) -> num -> list(inst), ∀ _v1 : num, (∀ map : list(char) -> num, ∀ r n : num, C _v1 (Lit n) map r = CONS (LI n) NIL[inst]) ∧ (∀ r : num, ∀ map : list(char) -> num, ∀ v : list(char), C _v1 (Var v) map r = CONS (LOAD (map v)) NIL[inst]) ∧ (∀ e1 e2 : exp, ∀ map : list(char) -> num, ∀ r : num, C _v1 (Plus e1 e2) map r = APPEND (APPEND (C _v1 e1 map r) (CONS (STO r) NIL[inst])) (APPEND (C _v1 e2 map (r + 1)) (CONS (ADD r) NIL[inst])))) 67
  #|
  #|thm string_INDUCT = |- ∀ P : string -> bool, (∀ a : list(int), P (String a)) ==> (∀ x : string, P x)
  #|thm string_RECURSION = |- ∀ f : list(int) -> 'Z, ∃ fn_ : string -> 'Z, ∀ a : list(int), fn_ (String a) = f a
  #|thm exp_INDUCT = |- ∀ P : exp -> bool, (∀ a : num, P (Lit a)) ∧ (∀ a : list(char), P (Var a)) ∧ (∀ a0 a1 : exp, P a0 ∧ P a1 ==> P (Plus a0 a1)) ==> (∀ x : exp, P x)
  #|thm exp_RECURSION = |- ∀ f0 : num -> 'Z, ∀ f1 : list(char) -> 'Z, ∀ f2 : exp -> exp -> 'Z -> 'Z -> 'Z, ∃ fn_ : exp -> 'Z, (∀ a : num, fn_ (Lit a) = f0 a) ∧ (∀ a : list(char), fn_ (Var a) = f1 a) ∧ (∀ a0 a1 : exp, fn_ (Plus a0 a1) = f2 a0 a1 (fn_ a0) (fn_ a1))
  #|thm E_DEF = [n : num, v : list(char), e1 : exp, e2 : exp, s : list(char) -> num] |- E (Lit n) s = n ∧ E (Var v) s = s v ∧ E (Plus e1 e2) s = E e1 s + E e2 s
  #|thm cell_INDUCT = |- ∀ P : cell -> bool, P Acc ∧ (∀ a : num, P (Reg a)) ==> (∀ x : cell, P x)
  #|thm cell_RECURSION = |- ∀ f0 : 'Z, ∀ f1 : num -> 'Z, ∃ fn_ : cell -> 'Z, fn_ Acc = f0 ∧ (∀ a : num, fn_ (Reg a) = f1 a)
  #|thm inst_INDUCT = |- ∀ P : inst -> bool, (∀ a : num, P (LI a)) ∧ (∀ a : num, P (LOAD a)) ∧ (∀ a : num, P (STO a)) ∧ (∀ a : num, P (ADD a)) ==> (∀ x : inst, P x)
  #|thm inst_RECURSION = |- ∀ f0 f1 f2 f3 : num -> 'Z, ∃ fn_ : inst -> 'Z, (∀ a : num, fn_ (LI a) = f0 a) ∧ (∀ a : num, fn_ (LOAD a) = f1 a) ∧ (∀ a : num, fn_ (STO a) = f2 a) ∧ (∀ a : num, fn_ (ADD a) = f3 a)
  #|thm update_def = |- ∀ x : '?1, ∀ z : '?2, ∀ s : '?1 -> '?2, ∀ y : '?1, update x z s y = COND (y = x) z (s y)
  #|thm S_DEF = [n : num, r : num, s : cell -> num] |- S (LI n) s = update Acc n s ∧ S (LOAD r) s = update Acc (s (Reg r)) s ∧ S (STO r) s = update (Reg r) (s Acc) s ∧ S (ADD r) s = update Acc (s (Reg r) + s Acc) s
  #|thm S'_DEF = [rest : list(inst), inst : inst, s : cell -> num] |- S' NIL[inst] s = s ∧ S' (CONS inst rest) s = S' rest (S inst s)
  #|thm C_DEF = [n : num, v : list(char), e1 : exp, e2 : exp, map : list(char) -> num, r : num] |- C (Lit n) map r = CONS (LI n) NIL[inst] ∧ C (Var v) map r = CONS (LOAD (map v)) NIL[inst] ∧ C (Plus e1 e2) map r = APPEND (APPEND (C e1 map r) (CONS (STO r) NIL[inst])) (APPEND (C e2 map (r + 1)) (CONS (ADD r) NIL[inst]))
  #|thm cellth = |- (∀ a' : num, ¬(Acc = Reg a')) ∧ (∀ a a' : num, Reg a = Reg a' <=> a = a')
  #|thm S'_APPEND = |- ∀ p1 p2 : list(inst), ∀ s : cell -> num, S' (APPEND p1 p2) s = S' p2 (S' p1 s)
  #|thm UPDATE_DIFFERENT = |- ∀ x y : '?1, ∀ z : '?2, ∀ s : '?1 -> '?2, ¬(x = y) ==> update x z s y = s y
  #|thm UPDATE_SAME = |- ∀ x : '?1, ∀ z : '?2, ∀ s : '?1 -> '?2, update x z s x = z
  #|thm CORRECTNESS_THEOREM = |- ∀ e : exp, ∀ map s : list(char) -> num, ∀ s' : cell -> num, ∀ r : num, (∀ v : list(char), map v < r) ==> (∀ v : list(char), s v = s' (Reg (map v))) ==> S' (C e map r) s' Acc = E e s ∧ (∀ x : num, x < r ==> S' (C e map r) s' (Reg x) = s' (Reg x))
  #|
  #|state pair_def (|- _g_Examples_mccarthy_1 = (λ a : list(int), _mk_string ((λ a : list(int), CONSTR 0 a (λ n : num, BOTTOM[list(int)])) a)))
  #|state pair_def (|- String = _g_Examples_mccarthy_1)
  #|state pair_def (|- _g_Examples_mccarthy_2 = (λ a : num, _mk_exp ((λ a : num, CONSTR 0 (a, `@` (λ v : list(char), T)) (λ n : num, BOTTOM[prod(num, list(char))])) a)))
  #|state pair_def (|- _g_Examples_mccarthy_3 = (λ a : list(char), _mk_exp ((λ a : list(char), CONSTR (SUC 0) (`@` (λ v : num, T), a) (λ n : num, BOTTOM[prod(num, list(char))])) a)))
  #|state pair_def (|- _g_Examples_mccarthy_4 = (λ a0 a1 : exp, _mk_exp ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_exp a0) (_dest_exp a1))))
  #|state pair_def (|- Lit = _g_Examples_mccarthy_2)
  #|state pair_def (|- Var = _g_Examples_mccarthy_3)
  #|state pair_def (|- Plus = _g_Examples_mccarthy_4)
  #|state pair_def (|- E = `@` (λ E : num -> exp -> (list(char) -> num) -> num, ∀ _v1 : num, (∀ s : list(char) -> num, ∀ n : num, E _v1 (Lit n) s = n) ∧ (∀ s : list(char) -> num, ∀ v : list(char), E _v1 (Var v) s = s v) ∧ (∀ e1 e2 : exp, ∀ s : list(char) -> num, E _v1 (Plus e1 e2) s = E _v1 e1 s + E _v1 e2 s)) 69)
  #|state pair_def (|- _g_Examples_mccarthy_5 = _mk_cell (CONSTR 0 (`@` (λ v : num, T)) (λ n : num, BOTTOM[num])))
  #|state pair_def (|- _g_Examples_mccarthy_6 = (λ a : num, _mk_cell ((λ a : num, CONSTR (SUC 0) a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- Acc = _g_Examples_mccarthy_5)
  #|state pair_def (|- Reg = _g_Examples_mccarthy_6)
  #|state pair_def (|- _g_Examples_mccarthy_7 = (λ a : num, _mk_inst ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- _g_Examples_mccarthy_8 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC 0) a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- _g_Examples_mccarthy_9 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- _g_Examples_mccarthy_10 = (λ a : num, _mk_inst ((λ a : num, CONSTR (SUC (SUC (SUC 0))) a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- LI = _g_Examples_mccarthy_7)
  #|state pair_def (|- LOAD = _g_Examples_mccarthy_8)
  #|state pair_def (|- STO = _g_Examples_mccarthy_9)
  #|state pair_def (|- ADD = _g_Examples_mccarthy_10)
  #|state pair_def update_def
  #|state pair_def (|- S = `@` (λ S : num -> inst -> (cell -> num) -> cell -> num, ∀ _v1 : num, (∀ n : num, ∀ s : cell -> num, S _v1 (LI n) s = update Acc n s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (LOAD r) s = update Acc (s (Reg r)) s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (STO r) s = update (Reg r) (s Acc) s) ∧ (∀ r : num, ∀ s : cell -> num, S _v1 (ADD r) s = update Acc (s (Reg r) + s Acc) s)) 83)
  #|state pair_def (|- S' = `@` (λ S' : prod(num, num) -> list(inst) -> (cell -> num) -> cell -> num, ∀ _v1 : prod(num, num), (∀ s : cell -> num, S' _v1 NIL[inst] s = s) ∧ (∀ rest : list(inst), ∀ inst : inst, ∀ s : cell -> num, S' _v1 (CONS inst rest) s = S' _v1 rest (S inst s))) (83, 39))
  #|state pair_def (|- C = `@` (λ C : num -> exp -> (list(char) -> num) -> num -> list(inst), ∀ _v1 : num, (∀ map : list(char) -> num, ∀ r n : num, C _v1 (Lit n) map r = CONS (LI n) NIL[inst]) ∧ (∀ r : num, ∀ map : list(char) -> num, ∀ v : list(char), C _v1 (Var v) map r = CONS (LOAD (map v)) NIL[inst]) ∧ (∀ e1 e2 : exp, ∀ map : list(char) -> num, ∀ r : num, C _v1 (Plus e1 e2) map r = APPEND (APPEND (C _v1 e1 map r) (CONS (STO r) NIL[inst])) (APPEND (C _v1 e2 map (r + 1)) (CONS (ADD r) NIL[inst])))) 67)
  #|state spec ["E"] (|- ∃ E : exp -> (list(char) -> num) -> num, (∀ s : list(char) -> num, ∀ n : num, E (Lit n) s = n) ∧ (∀ s : list(char) -> num, ∀ v : list(char), E (Var v) s = s v) ∧ (∀ e1 e2 : exp, ∀ s : list(char) -> num, E (Plus e1 e2) s = E e1 s + E e2 s)) => (|- (∀ s : list(char) -> num, ∀ n : num, E (Lit n) s = n) ∧ (∀ s : list(char) -> num, ∀ v : list(char), E (Var v) s = s v) ∧ (∀ e1 e2 : exp, ∀ s : list(char) -> num, E (Plus e1 e2) s = E e1 s + E e2 s))
  #|state spec ["S"] (|- ∃ S : inst -> (cell -> num) -> cell -> num, (∀ n : num, ∀ s : cell -> num, S (LI n) s = update Acc n s) ∧ (∀ r : num, ∀ s : cell -> num, S (LOAD r) s = update Acc (s (Reg r)) s) ∧ (∀ r : num, ∀ s : cell -> num, S (STO r) s = update (Reg r) (s Acc) s) ∧ (∀ r : num, ∀ s : cell -> num, S (ADD r) s = update Acc (s (Reg r) + s Acc) s)) => (|- (∀ n : num, ∀ s : cell -> num, S (LI n) s = update Acc n s) ∧ (∀ r : num, ∀ s : cell -> num, S (LOAD r) s = update Acc (s (Reg r)) s) ∧ (∀ r : num, ∀ s : cell -> num, S (STO r) s = update (Reg r) (s Acc) s) ∧ (∀ r : num, ∀ s : cell -> num, S (ADD r) s = update Acc (s (Reg r) + s Acc) s))
  #|state spec ["S'"] (|- ∃ S' : list(inst) -> (cell -> num) -> cell -> num, (∀ s : cell -> num, S' NIL[inst] s = s) ∧ (∀ rest : list(inst), ∀ inst : inst, ∀ s : cell -> num, S' (CONS inst rest) s = S' rest (S inst s))) => (|- (∀ s : cell -> num, S' NIL[inst] s = s) ∧ (∀ rest : list(inst), ∀ inst : inst, ∀ s : cell -> num, S' (CONS inst rest) s = S' rest (S inst s)))
  #|state spec ["C"] (|- ∃ C : exp -> (list(char) -> num) -> num -> list(inst), (∀ map : list(char) -> num, ∀ r n : num, C (Lit n) map r = CONS (LI n) NIL[inst]) ∧ (∀ r : num, ∀ map : list(char) -> num, ∀ v : list(char), C (Var v) map r = CONS (LOAD (map v)) NIL[inst]) ∧ (∀ e1 e2 : exp, ∀ map : list(char) -> num, ∀ r : num, C (Plus e1 e2) map r = APPEND (APPEND (C e1 map r) (CONS (STO r) NIL[inst])) (APPEND (C e2 map (r + 1)) (CONS (ADD r) NIL[inst])))) => (|- (∀ map : list(char) -> num, ∀ r n : num, C (Lit n) map r = CONS (LI n) NIL[inst]) ∧ (∀ r : num, ∀ map : list(char) -> num, ∀ v : list(char), C (Var v) map r = CONS (LOAD (map v)) NIL[inst]) ∧ (∀ e1 e2 : exp, ∀ map : list(char) -> num, ∀ r : num, C (Plus e1 e2) map r = APPEND (APPEND (C e1 map r) (CONS (STO r) NIL[inst])) (APPEND (C e2 map (r + 1)) (CONS (ADD r) NIL[inst]))))
  #|state ind_store ("string", 1) string_INDUCT string_RECURSION
  #|state ind_store ("exp", 3) exp_INDUCT exp_RECURSION
  #|state ind_store ("cell", 2) cell_INDUCT cell_RECURSION
  #|state ind_store ("inst", 4) inst_INDUCT inst_RECURSION
  #|state ind_type "enum String { String(List[Int]) }" string_INDUCT string_RECURSION
  #|state ind_type "enum Exp { Lit(Num); Var(String); Plus(Exp, Exp) }" exp_INDUCT exp_RECURSION
  #|state ind_type "enum Cell { Acc; Reg(Num) }" cell_INDUCT cell_RECURSION
  #|state ind_type "enum Inst { LI(Num); LOAD(Num); STO(Num); ADD(Num) }" inst_INDUCT inst_RECURSION
  #|state distinct "exp" (|- (∀ a : num, ∀ a' : list(char), ¬(Lit a = Var a')) ∧ (∀ a : num, ∀ a0' a1' : exp, ¬(Lit a = Plus a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : exp, ¬(Var a = Plus a0' a1')))
  #|state distinct "cell" (|- ∀ a' : num, ¬(Acc = Reg a'))
  #|state distinct "inst" (|- (∀ a a' : num, ¬(LI a = LOAD a')) ∧ (∀ a a' : num, ¬(LI a = STO a')) ∧ (∀ a a' : num, ¬(LI a = ADD a')) ∧ (∀ a a' : num, ¬(LOAD a = STO a')) ∧ (∀ a a' : num, ¬(LOAD a = ADD a')) ∧ (∀ a a' : num, ¬(STO a = ADD a')))
  #|state injective "string" (|- ∀ a a' : list(int), String a = String a' <=> a = a')
  #|state injective "exp" (|- (∀ a a' : num, Lit a = Lit a' <=> a = a') ∧ (∀ a a' : list(char), Var a = Var a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : exp, Plus a0 a1 = Plus a0' a1' <=> a0 = a0' ∧ a1 = a1'))
  #|state injective "cell" (|- ∀ a a' : num, Reg a = Reg a' <=> a = a')
  #|state injective "inst" (|- (∀ a a' : num, LI a = LI a' <=> a = a') ∧ (∀ a a' : num, LOAD a = LOAD a' <=> a = a') ∧ (∀ a a' : num, STO a = STO a' <=> a = a') ∧ (∀ a a' : num, ADD a = ADD a' <=> a = a'))

///|
fn init {
  @theory.register_interface("Examples/mccarthy", theory_interface)
}
