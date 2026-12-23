// Checked-in human-readable theory interface for Examples/prog.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/prog`.

///|
pub let theory_interface : String =
  #|theory "Examples/prog"
  #|
  #|type command/1
  #|
  #|const FALSE : 'S -> bool
  #|const TRUE : 'S -> bool
  #|const NOT : ('S -> bool) -> 'S -> bool
  #|const AND : ('S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const OR : ('S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const ANDS : (('S -> bool) -> bool) -> 'S -> bool
  #|const ORS : (('S -> bool) -> bool) -> 'S -> bool
  #|const IMP : ('S -> bool) -> ('S -> bool) -> 'S -> bool
  #|const IMPLIES : ('S -> bool) -> ('S -> bool) -> bool
  #|const _mk_command : recspace(prod('S -> 'S, 'S -> bool)) -> command('S)
  #|const _dest_command : command('S) -> recspace(prod('S -> 'S, 'S -> bool))
  #|const _g_Examples_prog_1 : ('S -> 'S) -> command('S)
  #|const _g_Examples_prog_2 : command('S) -> command('S) -> command('S)
  #|const _g_Examples_prog_3 : ('S -> bool) -> command('S) -> command('S) -> command('S)
  #|const _g_Examples_prog_4 : ('S -> bool) -> command('S) -> command('S)
  #|const Assign : ('S -> 'S) -> command('S)
  #|const Seq : command('S) -> command('S) -> command('S)
  #|const Ite : ('S -> bool) -> command('S) -> command('S) -> command('S)
  #|const While : ('S -> bool) -> command('S) -> command('S)
  #|const SKIP : command('?1)
  #|const ABORT : command('?1)
  #|const IF : ('?1 -> bool) -> command('?1) -> command('?1)
  #|const DO : command('?1) -> ('?1 -> bool) -> command('?1)
  #|const ASSERT : ('?1 -> bool) -> command('?1)
  #|const AWHILE : ('S -> bool) -> ('S -> 'S -> bool) -> ('S -> bool) -> command('S) -> command('S)
  #|const ADO : ('S -> bool) -> ('S -> 'S -> bool) -> command('S) -> ('S -> bool) -> command('S)
  #|const sem : command('?1) -> '?1 -> '?1 -> bool
  #|const deterministic : ('?1 -> '?2 -> bool) -> bool
  #|const terminates : command('?1) -> '?1 -> bool
  #|const wlp : command('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const wp : command('?1) -> ('?1 -> bool) -> '?1 -> bool
  #|const correct : ('?1 -> bool) -> command('?1) -> ('?1 -> bool) -> bool
  #|
  #|def FALSE['S] = (λ x : 'S, F)
  #|def TRUE['S] = (λ x : 'S, T)
  #|def NOT['S] = (λ _v1 : 'S -> bool, λ x : 'S, ¬_v1 x)
  #|def AND['S] = (λ _v1 _v2 : 'S -> bool, λ x : 'S, _v1 x ∧ _v2 x)
  #|def OR['S] = (λ _v1 _v2 : 'S -> bool, λ x : 'S, _v1 x ∨ _v2 x)
  #|def ANDS['S] = (λ _v1 : ('S -> bool) -> bool, λ x : 'S, ∀ p : 'S -> bool, _v1 p ==> p x)
  #|def ORS['S] = (λ _v1 : ('S -> bool) -> bool, λ x : 'S, ∃ p : 'S -> bool, _v1 p ∧ p x)
  #|def IMP['S] = (λ _v1 _v2 : 'S -> bool, λ x : 'S, _v1 x ==> _v2 x)
  #|def IMPLIES['S] = (λ _v1 _v2 : 'S -> bool, ∀ x : 'S, _v1 x ==> _v2 x)
  #|def _g_Examples_prog_1['S] = (λ a : 'S -> 'S, _mk_command ((λ a : 'S -> 'S, CONSTR 0 (a, `@` (λ v : 'S -> bool, T)) (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])) a))
  #|def _g_Examples_prog_2['S] = (λ a0 a1 : command('S), _mk_command ((λ a0 a1 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC 0) (`@` (λ v : 'S -> 'S, T), `@` (λ v : 'S -> bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])))) (_dest_command a0) (_dest_command a1)))
  #|def _g_Examples_prog_3['S] = (λ a0 : 'S -> bool, λ a1 a2 : command('S), _mk_command ((λ a0 : 'S -> bool, λ a1 a2 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC (SUC 0)) (`@` (λ v : 'S -> 'S, T), a0) (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])))) a0 (_dest_command a1) (_dest_command a2)))
  #|def _g_Examples_prog_4['S] = (λ a0 : 'S -> bool, λ a1 : command('S), _mk_command ((λ a0 : 'S -> bool, λ a1 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : 'S -> 'S, T), a0) (FCONS a1 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)]))) a0 (_dest_command a1)))
  #|def Assign['S] = _g_Examples_prog_1['S]
  #|def Seq['S] = _g_Examples_prog_2['S]
  #|def Ite['S] = _g_Examples_prog_3['S]
  #|def While['S] = _g_Examples_prog_4['S]
  #|def SKIP['?1] = Assign I['?1]
  #|def ABORT['?1] = While TRUE['?1] SKIP['?1]
  #|def IF['?1] = (λ _v1 : '?1 -> bool, λ _v2 : command('?1), Ite _v1 _v2 SKIP['?1])
  #|def DO['?1] = (λ _v1 : command('?1), λ _v2 : '?1 -> bool, Seq _v1 (While _v2 _v1))
  #|def ASSERT['?1] = (λ _v1 : '?1 -> bool, Ite _v1 SKIP['?1] ABORT['?1])
  #|def AWHILE['S] = (λ _v1 : 'S -> bool, λ _v2 : 'S -> 'S -> bool, λ _v3 : 'S -> bool, λ _v4 : command('S), While _v3 _v4)
  #|def ADO['S] = (λ _v1 : 'S -> bool, λ _v2 : 'S -> 'S -> bool, λ _v3 : command('S), λ _v4 : 'S -> bool, DO _v3 _v4)
  #|def sem['?1] = (λ a0 : command('?1), λ a1 a2 : '?1, ∀ sem' : command('?1) -> '?1 -> '?1 -> bool, (∀ a0 : command('?1), ∀ a1 a2 : '?1, (∃ f : '?1 -> '?1, a0 = Assign f ∧ a2 = f a1) ∨ (∃ c1 c2 : command('?1), ∃ s' : '?1, a0 = Seq c1 c2 ∧ sem' c1 a1 s' ∧ sem' c2 s' a2) ∨ (∃ e : '?1 -> bool, ∃ c1 c2 : command('?1), a0 = Ite e c1 c2 ∧ e a1 ∧ sem' c1 a1 a2) ∨ (∃ e : '?1 -> bool, ∃ c1 c2 : command('?1), a0 = Ite e c1 c2 ∧ ¬e a1 ∧ sem' c2 a1 a2) ∨ (∃ e : '?1 -> bool, ∃ c : command('?1), a0 = While e c ∧ a2 = a1 ∧ ¬e a1) ∨ (∃ e : '?1 -> bool, ∃ c : command('?1), ∃ s' : '?1, a0 = While e c ∧ e a1 ∧ sem' c a1 s' ∧ sem' (While e c) s' a2) ==> sem' a0 a1 a2) ==> sem' a0 a1 a2)
  #|def deterministic['?1, '?2] = (λ _v1 : '?1 -> '?2 -> bool, ∀ s : '?1, ∀ s1 s2 : '?2, _v1 s s1 ∧ _v1 s s2 ==> s1 = s2)
  #|def terminates['?1] = (λ _v1 : command('?1), λ _v2 : '?1, ∃ s' : '?1, sem _v1 _v2 s')
  #|def wlp['?1] = (λ _v1 : command('?1), λ _v2 : '?1 -> bool, λ _v3 : '?1, ∀ s' : '?1, sem _v1 _v3 s' ==> _v2 s')
  #|def wp['?1] = (λ _v1 : command('?1), λ _v2 : '?1 -> bool, λ _v3 : '?1, terminates _v1 _v3 ∧ wlp _v1 _v2 _v3)
  #|def correct['?1] = (λ _v1 : '?1 -> bool, λ _v2 : command('?1), λ _v3 : '?1 -> bool, IMPLIES _v1 (wp _v2 _v3))
  #|
  #|thm FALSE = |- FALSE['S] = (λ x : 'S, F)
  #|thm TRUE = |- TRUE['S] = (λ x : 'S, T)
  #|thm NOT = |- ∀ p : 'S -> bool, NOT p = (λ x : 'S, ¬p x)
  #|thm AND = |- ∀ p q : 'S -> bool, AND p q = (λ x : 'S, p x ∧ q x)
  #|thm OR = |- ∀ p q : 'S -> bool, OR p q = (λ x : 'S, p x ∨ q x)
  #|thm ANDS = |- ∀ P : ('S -> bool) -> bool, ANDS P = (λ x : 'S, ∀ p : 'S -> bool, P p ==> p x)
  #|thm ORS = |- ∀ P : ('S -> bool) -> bool, ORS P = (λ x : 'S, ∃ p : 'S -> bool, P p ∧ p x)
  #|thm IMP = |- ∀ p q : 'S -> bool, IMP p q = (λ x : 'S, p x ==> q x)
  #|thm IMPLIES = |- ∀ p q : 'S -> bool, IMPLIES p q <=> (∀ x : 'S, p x ==> q x)
  #|thm IMPLIES_TRANS = |- ∀ p q r : '?1 -> bool, IMPLIES p q ∧ IMPLIES q r ==> IMPLIES p r
  #|thm command_INDUCTION = |- ∀ P : command('S) -> bool, (∀ a : 'S -> 'S, P (Assign a)) ∧ (∀ a0 a1 : command('S), P a0 ∧ P a1 ==> P (Seq a0 a1)) ∧ (∀ a0 : 'S -> bool, ∀ a1 a2 : command('S), P a1 ∧ P a2 ==> P (Ite a0 a1 a2)) ∧ (∀ a0 : 'S -> bool, ∀ a1 : command('S), P a1 ==> P (While a0 a1)) ==> (∀ x : command('S), P x)
  #|thm command_RECURSION = |- ∀ f0 : ('S -> 'S) -> 'Z, ∀ f1 : command('S) -> command('S) -> 'Z -> 'Z -> 'Z, ∀ f2 : ('S -> bool) -> command('S) -> command('S) -> 'Z -> 'Z -> 'Z, ∀ f3 : ('S -> bool) -> command('S) -> 'Z -> 'Z, ∃ fn_ : command('S) -> 'Z, (∀ a : 'S -> 'S, fn_ (Assign a) = f0 a) ∧ (∀ a0 a1 : command('S), fn_ (Seq a0 a1) = f1 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 : 'S -> bool, ∀ a1 a2 : command('S), fn_ (Ite a0 a1 a2) = f2 a0 a1 a2 (fn_ a1) (fn_ a2)) ∧ (∀ a0 : 'S -> bool, ∀ a1 : command('S), fn_ (While a0 a1) = f3 a0 a1 (fn_ a1))
  #|thm SKIP = |- SKIP['?1] = Assign I['?1]
  #|thm ABORT = |- ABORT['?1] = While TRUE['?1] SKIP['?1]
  #|thm IF = |- ∀ e : '?1 -> bool, ∀ c : command('?1), IF e c = Ite e c SKIP['?1]
  #|thm DO = |- ∀ e : '?1 -> bool, ∀ c : command('?1), DO c e = Seq c (While e c)
  #|thm ASSERT = |- ∀ g : '?1 -> bool, ASSERT g = Ite g SKIP['?1] ABORT['?1]
  #|thm AWHILE = |- ∀ i : 'S -> bool, ∀ v : 'S -> 'S -> bool, ∀ e : 'S -> bool, ∀ c : command('S), AWHILE i v e c = While e c
  #|thm ADO = |- ∀ i : 'S -> bool, ∀ v : 'S -> 'S -> bool, ∀ c : command('S), ∀ e : 'S -> bool, ADO i v c e = DO c e
  #|thm command_DISTINCT = |- (∀ a : 'S -> 'S, ∀ a0' a1' : command('S), ¬(Assign a = Seq a0' a1')) ∧ (∀ a : 'S -> 'S, ∀ a0' : 'S -> bool, ∀ a1' a2' : command('S), ¬(Assign a = Ite a0' a1' a2')) ∧ (∀ a : 'S -> 'S, ∀ a0' : 'S -> bool, ∀ a1' : command('S), ¬(Assign a = While a0' a1')) ∧ (∀ a0 a1 : command('S), ∀ a0' : 'S -> bool, ∀ a1' a2' : command('S), ¬(Seq a0 a1 = Ite a0' a1' a2')) ∧ (∀ a0 a1 : command('S), ∀ a0' : 'S -> bool, ∀ a1' : command('S), ¬(Seq a0 a1 = While a0' a1')) ∧ (∀ a0 : 'S -> bool, ∀ a1 a2 : command('S), ∀ a0' : 'S -> bool, ∀ a1' : command('S), ¬(Ite a0 a1 a2 = While a0' a1'))
  #|thm command_INJECTIVE = |- (∀ a a' : 'S -> 'S, Assign a = Assign a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : command('S), Seq a0 a1 = Seq a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 : 'S -> bool, ∀ a1 a2 : command('S), ∀ a0' : 'S -> bool, ∀ a1' a2' : command('S), Ite a0 a1 a2 = Ite a0' a1' a2' <=> a0 = a0' ∧ a1 = a1' ∧ a2 = a2') ∧ (∀ a0 : 'S -> bool, ∀ a1 : command('S), ∀ a0' : 'S -> bool, ∀ a1' : command('S), While a0 a1 = While a0' a1' <=> a0 = a0' ∧ a1 = a1')
  #|thm sem_RULES = |- (∀ f : '?1 -> '?1, ∀ s : '?1, sem (Assign f) s (f s)) ∧ (∀ c1 c2 : command('?1), ∀ s s' s'' : '?1, sem c1 s s' ∧ sem c2 s' s'' ==> sem (Seq c1 c2) s s'') ∧ (∀ e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ s s' : '?1, e s ∧ sem c1 s s' ==> sem (Ite e c1 c2) s s') ∧ (∀ e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ s s' : '?1, ¬e s ∧ sem c2 s s' ==> sem (Ite e c1 c2) s s') ∧ (∀ e : '?1 -> bool, ∀ c : command('?1), ∀ s : '?1, ¬e s ==> sem (While e c) s s) ∧ (∀ e : '?1 -> bool, ∀ c : command('?1), ∀ s s' s'' : '?1, e s ∧ sem c s s' ∧ sem (While e c) s' s'' ==> sem (While e c) s s'')
  #|thm sem_INDUCT = |- ∀ sem' : command('?1) -> '?1 -> '?1 -> bool, (∀ f : '?1 -> '?1, ∀ s : '?1, sem' (Assign f) s (f s)) ∧ (∀ c1 c2 : command('?1), ∀ s s' s'' : '?1, sem' c1 s s' ∧ sem' c2 s' s'' ==> sem' (Seq c1 c2) s s'') ∧ (∀ e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ s s' : '?1, e s ∧ sem' c1 s s' ==> sem' (Ite e c1 c2) s s') ∧ (∀ e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ s s' : '?1, ¬e s ∧ sem' c2 s s' ==> sem' (Ite e c1 c2) s s') ∧ (∀ e : '?1 -> bool, ∀ c : command('?1), ∀ s : '?1, ¬e s ==> sem' (While e c) s s) ∧ (∀ e : '?1 -> bool, ∀ c : command('?1), ∀ s s' s'' : '?1, e s ∧ sem' c s s' ∧ sem' (While e c) s' s'' ==> sem' (While e c) s s'') ==> (∀ a0 : command('?1), ∀ a1 a2 : '?1, sem a0 a1 a2 ==> sem' a0 a1 a2)
  #|thm sem_CASES = |- ∀ a0 : command('?1), ∀ a1 a2 : '?1, sem a0 a1 a2 <=> (∃ f : '?1 -> '?1, a0 = Assign f ∧ a2 = f a1) ∨ (∃ c1 c2 : command('?1), ∃ s' : '?1, a0 = Seq c1 c2 ∧ sem c1 a1 s' ∧ sem c2 s' a2) ∨ (∃ e : '?1 -> bool, ∃ c1 c2 : command('?1), a0 = Ite e c1 c2 ∧ e a1 ∧ sem c1 a1 a2) ∨ (∃ e : '?1 -> bool, ∃ c1 c2 : command('?1), a0 = Ite e c1 c2 ∧ ¬e a1 ∧ sem c2 a1 a2) ∨ (∃ e : '?1 -> bool, ∃ c : command('?1), a0 = While e c ∧ a2 = a1 ∧ ¬e a1) ∨ (∃ e : '?1 -> bool, ∃ c : command('?1), ∃ s' : '?1, a0 = While e c ∧ e a1 ∧ sem c a1 s' ∧ sem (While e c) s' a2)
  #|thm SEM_ASSIGN = [s' : '?1, f : '?1 -> '?1, s : '?1] |- sem (Assign f) s s' <=> s' = f s
  #|thm SEM_SEQ = [c1 : command('?1), s : '?1, c2 : command('?1), s' : '?1] |- sem (Seq c1 c2) s s' <=> (∃ s'' : '?1, sem c1 s s'' ∧ sem c2 s'' s')
  #|thm SEM_ITE = [c1 : command('?1), e : '?1 -> bool, c2 : command('?1), s : '?1, s' : '?1] |- sem (Ite e c1 c2) s s' <=> e s ∧ sem c1 s s' ∨ ¬e s ∧ sem c2 s s'
  #|thm SEM_SKIP = [s' : '?1, s : '?1] |- sem SKIP['?1] s s' <=> s' = s
  #|thm SEM_IF = [c : command('?1), e : '?1 -> bool, s : '?1, s' : '?1] |- sem (IF e c) s s' <=> e s ∧ sem c s s' ∨ ¬e s ∧ s = s'
  #|thm SEM_WHILE = [e : '?1 -> bool, c : command('?1), s : '?1, s' : '?1] |- sem (While e c) s s' <=> sem (IF e (Seq c (While e c))) s s'
  #|thm SEM_ABORT = [s : '?1, s' : '?1] |- sem ABORT['?1] s s' <=> F
  #|thm SEM_DO = [c : command('?1), e : '?1 -> bool, s : '?1, s' : '?1] |- sem (DO c e) s s' <=> sem (Seq c (IF e (DO c e))) s s'
  #|thm SEM_ASSERT = [g : '?1 -> bool, s' : '?1, s : '?1] |- sem (ASSERT g) s s' <=> g s ∧ s' = s
  #|thm deterministic = |- ∀ r : '?1 -> '?2 -> bool, deterministic r <=> (∀ s : '?1, ∀ s1 s2 : '?2, r s s1 ∧ r s s2 ==> s1 = s2)
  #|thm DETERMINISM = |- ∀ c : command('S), deterministic (sem c)
  #|thm terminates = |- ∀ c : command('?1), ∀ s : '?1, terminates c s <=> (∃ s' : '?1, sem c s s')
  #|thm wlp = |- ∀ c : command('?1), ∀ s : '?1, ∀ q : '?1 -> bool, wlp c q s <=> (∀ s' : '?1, sem c s s' ==> q s')
  #|thm wp = |- ∀ c : command('?1), ∀ q : '?1 -> bool, ∀ s : '?1, wp c q s <=> terminates c s ∧ wlp c q s
  #|thm WP_TOTAL = |- ∀ c : command('?1), wp c FALSE['?1] = FALSE['?1]
  #|thm WP_MONOTONIC = [q : '?1 -> bool, c : command('?1), r : '?1 -> bool] |- IMPLIES q r ==> IMPLIES (wp c q) (wp c r)
  #|thm WP_CONJUNCTIVE = [c : command('?1), q : '?1 -> bool, r : '?1 -> bool] |- AND (wp c q) (wp c r) = wp c (AND q r)
  #|thm WP_DISJUNCTIVE = [c : command('?1), p : '?1 -> bool, q : '?1 -> bool] |- OR (wp c p) (wp c q) = wp c (OR p q)
  #|thm WP_ASSIGN = |- ∀ f : '?1 -> '?1, ∀ q : '?1 -> bool, wp (Assign f) q = o q f
  #|thm WP_SEQ = |- ∀ c1 c2 : command('?1), ∀ q : '?1 -> bool, wp (Seq c1 c2) q = wp c1 (wp c2 q)
  #|thm WP_ITE = |- ∀ e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ q : '?1 -> bool, wp (Ite e c1 c2) q = OR (AND e (wp c1 q)) (AND (NOT e) (wp c2 q))
  #|thm WP_WHILE = [q : '?1 -> bool] |- ∀ e : '?1 -> bool, ∀ c : command('?1), wp (IF e (Seq c (While e c))) q = wp (While e c) q
  #|thm WP_SKIP = |- ∀ q : '?1 -> bool, wp SKIP['?1] q = q
  #|thm WP_ABORT = |- ∀ q : '?1 -> bool, wp ABORT['?1] q = FALSE['?1]
  #|thm WP_IF = |- ∀ e : '?1 -> bool, ∀ c : command('?1), ∀ q : '?1 -> bool, wp (IF e c) q = OR (AND e (wp c q)) (AND (NOT e) q)
  #|thm WP_DO = [q : '?1 -> bool] |- ∀ e : '?1 -> bool, ∀ c : command('?1), wp (Seq c (IF e (DO c e))) q = wp (DO c e) q
  #|thm WP_ASSERT = |- ∀ g q : '?1 -> bool, wp (ASSERT g) q = AND g q
  #|thm correct = |- ∀ p : '?1 -> bool, ∀ c : command('?1), ∀ q : '?1 -> bool, correct p c q <=> IMPLIES p (wp c q)
  #|thm CORRECT_PRESTRENGTH = |- ∀ p p' : '?1 -> bool, ∀ c : command('?1), ∀ q : '?1 -> bool, IMPLIES p p' ∧ correct p' c q ==> correct p c q
  #|thm CORRECT_POSTWEAK = |- ∀ p : '?1 -> bool, ∀ c : command('?1), ∀ q q' : '?1 -> bool, correct p c q' ∧ IMPLIES q' q ==> correct p c q
  #|thm CORRECT_ASSIGN = |- ∀ p : '?1 -> bool, ∀ f : '?1 -> '?1, ∀ q : '?1 -> bool, IMPLIES p (λ s : '?1, q (f s)) ==> correct p (Assign f) q
  #|thm CORRECT_SEQ = |- ∀ p q r : '?1 -> bool, ∀ c1 c2 : command('?1), correct p c1 r ∧ correct r c2 q ==> correct p (Seq c1 c2) q
  #|thm CORRECT_ITE = |- ∀ p e : '?1 -> bool, ∀ c1 c2 : command('?1), ∀ q : '?1 -> bool, correct (AND p e) c1 q ∧ correct (AND p (NOT e)) c2 q ==> correct p (Ite e c1 c2) q
  #|thm CORRECT_WHILE = |- ∀ `<<` : 'S -> 'S -> bool, ∀ p : 'S -> bool, ∀ c : command('S), ∀ q e invariant : 'S -> bool, WF `<<` ∧ IMPLIES p invariant ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : 'S, correct (AND invariant (AND e (λ s : 'S, X = s))) c (AND invariant (λ s : 'S, `<<` s X))) ==> correct p (While e c) q
  #|thm CORRECT_SKIP = |- ∀ p q : '?1 -> bool, IMPLIES p q ==> correct p SKIP['?1] q
  #|thm CORRECT_ABORT = |- ∀ p q : '?1 -> bool, F ==> correct p ABORT['?1] q
  #|thm CORRECT_IF = |- ∀ p e : '?1 -> bool, ∀ c : command('?1), ∀ q : '?1 -> bool, correct (AND p e) c q ∧ IMPLIES (AND p (NOT e)) q ==> correct p (IF e c) q
  #|thm CORRECT_DO = [e : 'S -> bool] |- ∀ `<<` : 'S -> 'S -> bool, ∀ p q : 'S -> bool, ∀ c : command('S), ∀ invariant : 'S -> bool, WF `<<` ∧ IMPLIES (AND e invariant) p ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : 'S, correct (AND p (λ s : 'S, X = s)) c (AND invariant (λ s : 'S, `<<` s X))) ==> correct p (DO c e) q
  #|thm CORRECT_ASSERT = |- ∀ p g q : '?1 -> bool, IMPLIES p (AND g q) ==> correct p (ASSERT g) q
  #|thm VC_ASSIGN = [p : '?1 -> bool, f : '?1 -> '?1, q : '?1 -> bool] |- IMPLIES p (o q f) ==> correct p (Assign f) q
  #|thm VC_SKIP = [p : '?1 -> bool, q : '?1 -> bool] |- IMPLIES p q ==> correct p SKIP['?1] q
  #|thm VC_ABORT = [p : '?1 -> bool, q : '?1 -> bool] |- F ==> correct p ABORT['?1] q
  #|thm VC_ASSERT = [p : '?1 -> bool, b : '?1 -> bool, q : '?1 -> bool] |- IMPLIES p (AND b q) ==> correct p (ASSERT b) q
  #|thm VC_ITE = [p : '?1 -> bool, e : '?1 -> bool, c1 : command('?1), c2 : command('?1), q : '?1 -> bool] |- correct (AND p e) c1 q ∧ correct (AND p (NOT e)) c2 q ==> correct p (Ite e c1 c2) q
  #|thm VC_IF = [p : '?1 -> bool, e : '?1 -> bool, c : command('?1), q : '?1 -> bool] |- correct (AND p e) c q ∧ IMPLIES (AND p (NOT e)) q ==> correct p (IF e c) q
  #|thm VC_AWHILE_VARIANT = [p : '?1 -> bool, invariant : '?1 -> bool, `<<` : '?1 -> '?1 -> bool, e : '?1 -> bool, c : command('?1), q : '?1 -> bool] |- WF `<<` ∧ IMPLIES p invariant ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : '?1, correct (AND invariant (AND e (λ s : '?1, X = s))) c (AND invariant (λ s : '?1, `<<` s X))) ==> correct p (AWHILE invariant `<<` e c) q
  #|thm VC_AWHILE_MEASURE = [p : 'S -> bool, invariant : 'S -> bool, m : 'S -> num, e : 'S -> bool, c : command('S), q : 'S -> bool] |- IMPLIES p invariant ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : num, correct (AND invariant (AND e (λ s : 'S, X = m s))) c (AND invariant (λ s : 'S, m s < X))) ==> correct p (AWHILE invariant (MEASURE m) e c) q
  #|thm VC_ADO_VARIANT = [p : '?1 -> bool, invariant : '?1 -> bool, `<<` : '?1 -> '?1 -> bool, c : command('?1), e : '?1 -> bool, q : '?1 -> bool] |- WF `<<` ∧ IMPLIES (AND e invariant) p ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : '?1, correct (AND p (λ s : '?1, X = s)) c (AND invariant (λ s : '?1, `<<` s X))) ==> correct p (ADO invariant `<<` c e) q
  #|thm VC_ADO_MEASURE = [p : 'S -> bool, invariant : 'S -> bool, m : 'S -> num, c : command('S), e : 'S -> bool, q : 'S -> bool] |- IMPLIES (AND e invariant) p ∧ IMPLIES (AND (NOT e) invariant) q ∧ (∀ X : num, correct (AND p (λ s : 'S, X = m s)) c (AND invariant (λ s : 'S, m s < X))) ==> correct p (ADO invariant (MEASURE m) c e) q
  #|thm VC_SEQ_ASSERT_LEFT = [p : '?1 -> bool, b : '?1 -> bool, c : command('?1), q : '?1 -> bool] |- IMPLIES p b ∧ correct b c q ==> correct p (Seq (ASSERT b) c) q
  #|thm VC_SEQ_ASSERT_RIGHT = [p : '?1 -> bool, c : command('?1), b : '?1 -> bool, q : '?1 -> bool] |- correct p c b ∧ IMPLIES b q ==> correct p (Seq c (ASSERT b)) q
  #|thm VC_SEQ_ASSERT_MIDDLE = [p : '?1 -> bool, c : command('?1), b : '?1 -> bool, c' : command('?1), q : '?1 -> bool] |- correct p c b ∧ correct b c' q ==> correct p (Seq c (Seq (ASSERT b) c')) q
  #|thm VC_SEQ_ASSIGN_LEFT = [p : 'S -> bool, f : 'S -> 'S, c : command('S), q : 'S -> bool] |- o p f = p ∧ o f f = f ∧ correct (AND p (λ s : 'S, s = f s)) c q ==> correct p (Seq (Assign f) c) q
  #|thm VC_SEQ_ASSIGN_RIGHT = [p : '?1 -> bool, c : command('?1), f : '?1 -> '?1, q : '?1 -> bool] |- correct p c (o q f) ==> correct p (Seq c (Assign f)) q
  #|thm EXAMPLE_FACTORIAL = |- correct (GABS (λ f : prod(num, prod(num, num)) -> bool, ∀ x y n : num, GEQ (f (x, y, n)) T)) (Seq (Assign (GABS (λ f : prod(num, prod(num, num)) -> prod(num, prod(num, num)), ∀ x y n : num, GEQ (f (x, y, n)) (0, y, n)))) (Seq (Assign (GABS (λ f : prod(num, prod(num, num)) -> prod(num, prod(num, num)), ∀ x y n : num, GEQ (f (x, y, n)) (x, 1, n)))) (AWHILE (GABS (λ f : prod(num, prod(num, num)) -> bool, ∀ x y n : num, GEQ (f (x, y, n)) (x <= n ∧ y = FACT x))) (MEASURE (GABS (λ f : prod(num, prod(num, num)) -> num, ∀ x y n : num, GEQ (f (x, y, n)) (n - x)))) (GABS (λ f : prod(num, prod(num, num)) -> bool, ∀ x y n : num, GEQ (f (x, y, n)) (x < n))) (Seq (Assign (GABS (λ f : prod(num, prod(num, num)) -> prod(num, prod(num, num)), ∀ x y n : num, GEQ (f (x, y, n)) (x + 1, y, n)))) (Assign (GABS (λ f : prod(num, prod(num, num)) -> prod(num, prod(num, num)), ∀ x y n : num, GEQ (f (x, y, n)) (x, y * x, n)))))))) (GABS (λ f : prod(num, prod(num, num)) -> bool, ∀ x y n : num, GEQ (f (x, y, n)) (y = FACT n)))
  #|
  #|state pair_def FALSE
  #|state pair_def TRUE
  #|state pair_def NOT
  #|state pair_def AND
  #|state pair_def OR
  #|state pair_def ANDS
  #|state pair_def ORS
  #|state pair_def IMP
  #|state pair_def IMPLIES
  #|state pair_def (|- _g_Examples_prog_1['S] = (λ a : 'S -> 'S, _mk_command ((λ a : 'S -> 'S, CONSTR 0 (a, `@` (λ v : 'S -> bool, T)) (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])) a)))
  #|state pair_def (|- _g_Examples_prog_2['S] = (λ a0 a1 : command('S), _mk_command ((λ a0 a1 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC 0) (`@` (λ v : 'S -> 'S, T), `@` (λ v : 'S -> bool, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])))) (_dest_command a0) (_dest_command a1))))
  #|state pair_def (|- _g_Examples_prog_3['S] = (λ a0 : 'S -> bool, λ a1 a2 : command('S), _mk_command ((λ a0 : 'S -> bool, λ a1 a2 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC (SUC 0)) (`@` (λ v : 'S -> 'S, T), a0) (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)])))) a0 (_dest_command a1) (_dest_command a2))))
  #|state pair_def (|- _g_Examples_prog_4['S] = (λ a0 : 'S -> bool, λ a1 : command('S), _mk_command ((λ a0 : 'S -> bool, λ a1 : recspace(prod('S -> 'S, 'S -> bool)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : 'S -> 'S, T), a0) (FCONS a1 (λ n : num, BOTTOM[prod('S -> 'S, 'S -> bool)]))) a0 (_dest_command a1))))
  #|state pair_def (|- Assign['S] = _g_Examples_prog_1['S])
  #|state pair_def (|- Seq['S] = _g_Examples_prog_2['S])
  #|state pair_def (|- Ite['S] = _g_Examples_prog_3['S])
  #|state pair_def (|- While['S] = _g_Examples_prog_4['S])
  #|state pair_def SKIP
  #|state pair_def ABORT
  #|state pair_def IF
  #|state pair_def DO
  #|state pair_def ASSERT
  #|state pair_def AWHILE
  #|state pair_def ADO
  #|state pair_def deterministic
  #|state pair_def terminates
  #|state pair_def wlp
  #|state pair_def wp
  #|state pair_def correct
  #|state ind_store ("command", 4) command_INDUCTION command_RECURSION
  #|state ind_def sem_RULES sem_INDUCT sem_CASES
  #|state ind_type "enum Command { Assign((S) -> S); Seq(Command, Command); Ite((S) -> Bool, Command, Command); While((S) -> Bool, Command) }" command_INDUCTION command_RECURSION
  #|state distinct "command" command_DISTINCT
  #|state injective "command" command_INJECTIVE

///|
fn init {
  @theory.register_interface("Examples/prog", theory_interface)
}
