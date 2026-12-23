// Checked-in human-readable theory interface for Examples/ste.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/ste`.

///|
pub let theory_interface : String =
  #|theory "Examples/ste"
  #|
  #|type node/0
  #|type propform/0
  #|type quat/0
  #|type trajform/0
  #|
  #|const _mk_node : recspace(num) -> node
  #|const _dest_node : node -> recspace(num)
  #|const _g_Examples_ste_1 : num -> node
  #|const Node : num -> node
  #|const _mk_propform : recspace((num -> bool) -> bool) -> propform
  #|const _dest_propform : propform -> recspace((num -> bool) -> bool)
  #|const _g_Examples_ste_2 : ((num -> bool) -> bool) -> propform
  #|const Propform : ((num -> bool) -> bool) -> propform
  #|const eval : propform -> (num -> bool) -> bool
  #|const _mk_quat : recspace(bool) -> quat
  #|const _dest_quat : quat -> recspace(bool)
  #|const _g_Examples_ste_3 : quat
  #|const _g_Examples_ste_4 : quat
  #|const _g_Examples_ste_5 : quat
  #|const _g_Examples_ste_6 : quat
  #|const X : quat
  #|const ZERO : quat
  #|const ONE : quat
  #|const TOP : quat
  #|const `<<=` : quat -> quat -> bool
  #|const `&&` : quat -> quat -> quat
  #|const `>->` : bool -> quat -> quat
  #|const _mk_trajform : recspace(prod(node, propform)) -> trajform
  #|const _dest_trajform : trajform -> recspace(prod(node, propform))
  #|const _g_Examples_ste_7 : node -> trajform
  #|const _g_Examples_ste_8 : node -> trajform
  #|const _g_Examples_ste_9 : trajform -> trajform -> trajform
  #|const _g_Examples_ste_10 : trajform -> propform -> trajform
  #|const _g_Examples_ste_11 : trajform -> trajform
  #|const Is_0 : node -> trajform
  #|const Is_1 : node -> trajform
  #|const Andj : trajform -> trajform -> trajform
  #|const When : trajform -> propform -> trajform
  #|const Next : trajform -> trajform
  #|const tholds : trajform -> (num -> node -> (num -> bool) -> quat) -> (num -> bool) -> bool
  #|const defseq : trajform -> num -> node -> (num -> bool) -> quat
  #|const trajectory : (('?1 -> '?2 -> quat) -> '?1 -> '?2 -> quat) -> (num -> '?1 -> '?2 -> quat) -> '?2 -> bool
  #|const deftraj : ((node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat) -> trajform -> num -> node -> (num -> bool) -> quat
  #|const monotonic : (('?1 -> '?2 -> quat) -> '?3 -> '?2 -> quat) -> '?2 -> bool
  #|const `>~~>` : trajform -> trajform -> ((node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat) -> (num -> bool) -> bool
  #|
  #|def _g_Examples_ste_1 = (λ a : num, _mk_node ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a))
  #|def Node = _g_Examples_ste_1
  #|def _g_Examples_ste_2 = (λ a : (num -> bool) -> bool, _mk_propform ((λ a : (num -> bool) -> bool, CONSTR 0 a (λ n : num, BOTTOM[(num -> bool) -> bool])) a))
  #|def Propform = _g_Examples_ste_2
  #|def eval = `@` (λ eval : prod(num, prod(num, prod(num, num))) -> propform -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ p : (num -> bool) -> bool, ∀ v : num -> bool, eval _v1 (Propform p) v <=> p v) (101, 118, 97, 108)
  #|def _g_Examples_ste_3 = _mk_quat (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_ste_4 = _mk_quat (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_ste_5 = _mk_quat (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Examples_ste_6 = _mk_quat (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def X = _g_Examples_ste_3
  #|def ZERO = _g_Examples_ste_4
  #|def ONE = _g_Examples_ste_5
  #|def TOP = _g_Examples_ste_6
  #|def `<<=` = (λ _v1 _v2 : quat, _v1 = X ∨ _v2 = TOP ∨ _v1 = _v2)
  #|def `&&` = (λ _v1 _v2 : quat, COND (`<<=` _v1 _v2) _v2 (COND (`<<=` _v2 _v1) _v1 TOP))
  #|def `>->` = (λ _v1 : bool, λ _v2 : quat, COND _v1 _v2 X)
  #|def _g_Examples_ste_7 = (λ a : node, _mk_trajform ((λ a : node, CONSTR 0 (a, `@` (λ v : propform, T)) (λ n : num, BOTTOM[prod(node, propform)])) a))
  #|def _g_Examples_ste_8 = (λ a : node, _mk_trajform ((λ a : node, CONSTR (SUC 0) (a, `@` (λ v : propform, T)) (λ n : num, BOTTOM[prod(node, propform)])) a))
  #|def _g_Examples_ste_9 = (λ a0 a1 : trajform, _mk_trajform ((λ a0 a1 : recspace(prod(node, propform)), CONSTR (SUC (SUC 0)) (`@` (λ v : node, T), `@` (λ v : propform, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(node, propform)])))) (_dest_trajform a0) (_dest_trajform a1)))
  #|def _g_Examples_ste_10 = (λ a0 : trajform, λ a1 : propform, _mk_trajform ((λ a0 : recspace(prod(node, propform)), λ a1 : propform, CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : node, T), a1) (FCONS a0 (λ n : num, BOTTOM[prod(node, propform)]))) (_dest_trajform a0) a1))
  #|def _g_Examples_ste_11 = (λ a : trajform, _mk_trajform ((λ a : recspace(prod(node, propform)), CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ v : node, T), `@` (λ v : propform, T)) (FCONS a (λ n : num, BOTTOM[prod(node, propform)]))) (_dest_trajform a)))
  #|def Is_0 = _g_Examples_ste_7
  #|def Is_1 = _g_Examples_ste_8
  #|def Andj = _g_Examples_ste_9
  #|def When = _g_Examples_ste_10
  #|def Next = _g_Examples_ste_11
  #|def tholds = `@` (λ tholds : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> trajform -> (num -> node -> (num -> bool) -> quat) -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds _v1 (Is_0 nd) seq v <=> `<<=` ZERO (seq 0 nd v)) ∧ (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds _v1 (Is_1 nd) seq v <=> `<<=` ONE (seq 0 nd v)) ∧ (∀ tf1 tf2 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (Andj tf1 tf2) seq v <=> tholds _v1 tf1 seq v ∧ tholds _v1 tf2 seq v) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (When tf1 p) seq v <=> eval p v ==> tholds _v1 tf1 seq v) ∧ (∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (Next tf1) seq v <=> tholds _v1 tf1 (λ t : num, seq (t + 1)) v)) (116, 104, 111, 108, 100, 115)
  #|def defseq = `@` (λ defseq : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> trajform -> num -> node -> (num -> bool) -> quat, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq _v1 (Is_0 n) t nd v = `>->` (n = nd ∧ t = 0) ZERO) ∧ (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq _v1 (Is_1 n) t nd v = `>->` (n = nd ∧ t = 0) ONE) ∧ (∀ tf1 tf2 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (Andj tf1 tf2) t nd v = `&&` (defseq _v1 tf1 t nd v) (defseq _v1 tf2 t nd v)) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (When tf1 p) t nd v = `>->` (eval p v) (defseq _v1 tf1 t nd v)) ∧ (∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (Next tf1) t nd v = `>->` (¬(t = 0)) (defseq _v1 tf1 (t - 1) nd v))) (100, 101, 102, 115, 101, 113)
  #|def trajectory['?1, '?2] = (λ _v1 : ('?1 -> '?2 -> quat) -> '?1 -> '?2 -> quat, λ _v2 : num -> '?1 -> '?2 -> quat, λ _v3 : '?2, ∀ t : num, ∀ nd : '?1, `<<=` (_v1 (_v2 t) nd _v3) (_v2 (t + 1) nd _v3))
  #|def deftraj = `@` (λ deftraj : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> ((node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat) -> trajform -> num -> node -> (num -> bool) -> quat, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ nd : node, ∀ v : num -> bool, deftraj _v1 step tf 0 nd v = defseq tf 0 nd v) ∧ (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, deftraj _v1 step tf (SUC t) nd v = `&&` (defseq tf (SUC t) nd v) (step (deftraj _v1 step tf t) nd v))) (100, 101, 102, 116, 114, 97, 106)
  #|def monotonic['?1, '?2, '?3] = (λ _v1 : ('?1 -> '?2 -> quat) -> '?3 -> '?2 -> quat, λ _v2 : '?2, ∀ s1 s2 : '?1 -> '?2 -> quat, (∀ nd : '?1, `<<=` (s1 nd _v2) (s2 nd _v2)) ==> (∀ nd : '?3, `<<=` (_v1 s1 nd _v2) (_v1 s2 nd _v2)))
  #|def `>~~>` = (λ _v1 _v2 : trajform, λ _v3 : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, λ _v4 : num -> bool, ∀ seq : num -> node -> (num -> bool) -> quat, trajectory _v3 seq _v4 ∧ tholds _v1 seq _v4 ==> tholds _v2 seq _v4)
  #|
  #|thm node_INDUCT = |- ∀ P : node -> bool, (∀ a : num, P (Node a)) ==> (∀ x : node, P x)
  #|thm node_RECURSION = |- ∀ f : num -> 'Z, ∃ fn_ : node -> 'Z, ∀ a : num, fn_ (Node a) = f a
  #|thm propform_INDUCT = |- ∀ P : propform -> bool, (∀ a : (num -> bool) -> bool, P (Propform a)) ==> (∀ x : propform, P x)
  #|thm propform_RECURSION = |- ∀ f : ((num -> bool) -> bool) -> 'Z, ∃ fn_ : propform -> 'Z, ∀ a : (num -> bool) -> bool, fn_ (Propform a) = f a
  #|thm eval = [p : (num -> bool) -> bool, v : num -> bool] |- eval (Propform p) v <=> p v
  #|thm quat_INDUCT = |- ∀ P : quat -> bool, P X ∧ P ZERO ∧ P ONE ∧ P TOP ==> (∀ x : quat, P x)
  #|thm quat_RECURSION = |- ∀ f0 f1 f2 f3 : 'Z, ∃ fn_ : quat -> 'Z, fn_ X = f0 ∧ fn_ ZERO = f1 ∧ fn_ ONE = f2 ∧ fn_ TOP = f3
  #|thm quat_DISTINCT = |- ¬(X = ZERO) ∧ ¬(X = ONE) ∧ ¬(X = TOP) ∧ ¬(ZERO = ONE) ∧ ¬(ZERO = TOP) ∧ ¬(ONE = TOP)
  #|thm qle = |- ∀ x y : quat, `<<=` x y <=> x = X ∨ y = TOP ∨ x = y
  #|thm qjoin = |- ∀ y x : quat, `&&` x y = COND (`<<=` x y) y (COND (`<<=` y x) x TOP)
  #|thm QLE_REFL = |- ∀ x : quat, `<<=` x x
  #|thm QLE_TRANS = |- ∀ x y z : quat, `<<=` x y ∧ `<<=` y z ==> `<<=` x z
  #|thm QLE_LJOIN = |- ∀ x y z : quat, `<<=` (`&&` x y) z <=> `<<=` x z ∧ `<<=` y z
  #|thm QLE_RJOIN = |- ∀ x y : quat, `<<=` x (`&&` x y) ∧ `<<=` y (`&&` x y)
  #|thm choice = |- ∀ b : bool, ∀ x : quat, `>->` b x = COND b x X
  #|thm QLE_CHOICE = [b : bool, x : quat, y : quat] |- `<<=` (`>->` b x) y <=> b ==> `<<=` x y
  #|thm trajform_INDUCT = |- ∀ P : trajform -> bool, (∀ a : node, P (Is_0 a)) ∧ (∀ a : node, P (Is_1 a)) ∧ (∀ a0 a1 : trajform, P a0 ∧ P a1 ==> P (Andj a0 a1)) ∧ (∀ a0 : trajform, ∀ a1 : propform, P a0 ==> P (When a0 a1)) ∧ (∀ a : trajform, P a ==> P (Next a)) ==> (∀ x : trajform, P x)
  #|thm trajform_RECURSION = |- ∀ f0 f1 : node -> 'Z, ∀ f2 : trajform -> trajform -> 'Z -> 'Z -> 'Z, ∀ f3 : propform -> trajform -> 'Z -> 'Z, ∀ f4 : trajform -> 'Z -> 'Z, ∃ fn_ : trajform -> 'Z, (∀ a : node, fn_ (Is_0 a) = f0 a) ∧ (∀ a : node, fn_ (Is_1 a) = f1 a) ∧ (∀ a0 a1 : trajform, fn_ (Andj a0 a1) = f2 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 : trajform, ∀ a1 : propform, fn_ (When a0 a1) = f3 a1 a0 (fn_ a0)) ∧ (∀ a : trajform, fn_ (Next a) = f4 a (fn_ a))
  #|thm tholds = [nd : node, tf2 : trajform, p : propform, tf1 : trajform, seq : num -> node -> (num -> bool) -> quat, v : num -> bool] |- (tholds (Is_0 nd) seq v <=> `<<=` ZERO (seq 0 nd v)) ∧ (tholds (Is_1 nd) seq v <=> `<<=` ONE (seq 0 nd v)) ∧ (tholds (Andj tf1 tf2) seq v <=> tholds tf1 seq v ∧ tholds tf2 seq v) ∧ (tholds (When tf1 p) seq v <=> eval p v ==> tholds tf1 seq v) ∧ (tholds (Next tf1) seq v <=> tholds tf1 (λ t : num, seq (t + 1)) v)
  #|thm defseq = [n : node, tf2 : trajform, p : propform, tf1 : trajform, t : num, nd : node, v : num -> bool] |- defseq (Is_0 n) t nd v = `>->` (n = nd ∧ t = 0) ZERO ∧ defseq (Is_1 n) t nd v = `>->` (n = nd ∧ t = 0) ONE ∧ defseq (Andj tf1 tf2) t nd v = `&&` (defseq tf1 t nd v) (defseq tf2 t nd v) ∧ defseq (When tf1 p) t nd v = `>->` (eval p v) (defseq tf1 t nd v) ∧ defseq (Next tf1) t nd v = `>->` (¬(t = 0)) (defseq tf1 (t - 1) nd v)
  #|thm DEFSEQ_MINIMAL = |- ∀ tf : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds tf seq v <=> (∀ t : num, ∀ nd : node, `<<=` (defseq tf t nd v) (seq t nd v))
  #|thm trajectory = |- ∀ next : ('?1 -> '?2 -> quat) -> '?1 -> '?2 -> quat, ∀ seq : num -> '?1 -> '?2 -> quat, ∀ v : '?2, trajectory next seq v <=> (∀ t : num, ∀ nd : '?1, `<<=` (next (seq t) nd v) (seq (t + 1) nd v))
  #|thm deftraj = [step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, tf : trajform, t : num, nd : node, v : num -> bool] |- deftraj step tf 0 nd v = defseq tf 0 nd v ∧ deftraj step tf (SUC t) nd v = `&&` (defseq tf (SUC t) nd v) (step (deftraj step tf t) nd v)
  #|thm DEFTRAJ_DEFSEQ = [step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat] |- ∀ tf : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, `<<=` (defseq tf t nd v) (deftraj step tf t nd v)
  #|thm TRAJECTORY_DEFTRAJ = |- ∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ v : num -> bool, trajectory step (deftraj step tf) v
  #|thm monotonic = |- ∀ next : ('?1 -> '?2 -> quat) -> '?3 -> '?2 -> quat, ∀ v : '?2, monotonic next v <=> (∀ s1 s2 : '?1 -> '?2 -> quat, (∀ nd : '?1, `<<=` (s1 nd v) (s2 nd v)) ==> (∀ nd : '?3, `<<=` (next s1 nd v) (next s2 nd v)))
  #|thm DEFTRAJ_MINIMAL = |- ∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ v : num -> bool, monotonic step v ==> (∀ tf : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, trajectory step seq v ==> (tholds tf seq v <=> (∀ t : num, ∀ nd : node, `<<=` (deftraj step tf t nd v) (seq t nd v))))
  #|thm ste = |- ∀ ckt : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ A C : trajform, ∀ v : num -> bool, `>~~>` A C ckt v <=> (∀ seq : num -> node -> (num -> bool) -> quat, trajectory ckt seq v ∧ tholds A seq v ==> tholds C seq v)
  #|thm STE_THM = [C : trajform, ckt : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, A : trajform, v : num -> bool] |- monotonic ckt v ==> (`>~~>` A C ckt v <=> (∀ t : num, ∀ nd : node, `<<=` (defseq C t nd v) (deftraj ckt A t nd v)))
  #|
  #|state pair_def (|- _g_Examples_ste_1 = (λ a : num, _mk_node ((λ a : num, CONSTR 0 a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- Node = _g_Examples_ste_1)
  #|state pair_def (|- _g_Examples_ste_2 = (λ a : (num -> bool) -> bool, _mk_propform ((λ a : (num -> bool) -> bool, CONSTR 0 a (λ n : num, BOTTOM[(num -> bool) -> bool])) a)))
  #|state pair_def (|- Propform = _g_Examples_ste_2)
  #|state pair_def (|- eval = `@` (λ eval : prod(num, prod(num, prod(num, num))) -> propform -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ p : (num -> bool) -> bool, ∀ v : num -> bool, eval _v1 (Propform p) v <=> p v) (101, 118, 97, 108))
  #|state pair_def (|- _g_Examples_ste_3 = _mk_quat (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_ste_4 = _mk_quat (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_ste_5 = _mk_quat (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Examples_ste_6 = _mk_quat (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- X = _g_Examples_ste_3)
  #|state pair_def (|- ZERO = _g_Examples_ste_4)
  #|state pair_def (|- ONE = _g_Examples_ste_5)
  #|state pair_def (|- TOP = _g_Examples_ste_6)
  #|state pair_def qle
  #|state pair_def qjoin
  #|state pair_def choice
  #|state pair_def (|- _g_Examples_ste_7 = (λ a : node, _mk_trajform ((λ a : node, CONSTR 0 (a, `@` (λ v : propform, T)) (λ n : num, BOTTOM[prod(node, propform)])) a)))
  #|state pair_def (|- _g_Examples_ste_8 = (λ a : node, _mk_trajform ((λ a : node, CONSTR (SUC 0) (a, `@` (λ v : propform, T)) (λ n : num, BOTTOM[prod(node, propform)])) a)))
  #|state pair_def (|- _g_Examples_ste_9 = (λ a0 a1 : trajform, _mk_trajform ((λ a0 a1 : recspace(prod(node, propform)), CONSTR (SUC (SUC 0)) (`@` (λ v : node, T), `@` (λ v : propform, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(node, propform)])))) (_dest_trajform a0) (_dest_trajform a1))))
  #|state pair_def (|- _g_Examples_ste_10 = (λ a0 : trajform, λ a1 : propform, _mk_trajform ((λ a0 : recspace(prod(node, propform)), λ a1 : propform, CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : node, T), a1) (FCONS a0 (λ n : num, BOTTOM[prod(node, propform)]))) (_dest_trajform a0) a1)))
  #|state pair_def (|- _g_Examples_ste_11 = (λ a : trajform, _mk_trajform ((λ a : recspace(prod(node, propform)), CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ v : node, T), `@` (λ v : propform, T)) (FCONS a (λ n : num, BOTTOM[prod(node, propform)]))) (_dest_trajform a))))
  #|state pair_def (|- Is_0 = _g_Examples_ste_7)
  #|state pair_def (|- Is_1 = _g_Examples_ste_8)
  #|state pair_def (|- Andj = _g_Examples_ste_9)
  #|state pair_def (|- When = _g_Examples_ste_10)
  #|state pair_def (|- Next = _g_Examples_ste_11)
  #|state pair_def (|- tholds = `@` (λ tholds : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> trajform -> (num -> node -> (num -> bool) -> quat) -> (num -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds _v1 (Is_0 nd) seq v <=> `<<=` ZERO (seq 0 nd v)) ∧ (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds _v1 (Is_1 nd) seq v <=> `<<=` ONE (seq 0 nd v)) ∧ (∀ tf1 tf2 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (Andj tf1 tf2) seq v <=> tholds _v1 tf1 seq v ∧ tholds _v1 tf2 seq v) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (When tf1 p) seq v <=> eval p v ==> tholds _v1 tf1 seq v) ∧ (∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds _v1 (Next tf1) seq v <=> tholds _v1 tf1 (λ t : num, seq (t + 1)) v)) (116, 104, 111, 108, 100, 115))
  #|state pair_def (|- defseq = `@` (λ defseq : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> trajform -> num -> node -> (num -> bool) -> quat, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq _v1 (Is_0 n) t nd v = `>->` (n = nd ∧ t = 0) ZERO) ∧ (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq _v1 (Is_1 n) t nd v = `>->` (n = nd ∧ t = 0) ONE) ∧ (∀ tf1 tf2 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (Andj tf1 tf2) t nd v = `&&` (defseq _v1 tf1 t nd v) (defseq _v1 tf2 t nd v)) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (When tf1 p) t nd v = `>->` (eval p v) (defseq _v1 tf1 t nd v)) ∧ (∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq _v1 (Next tf1) t nd v = `>->` (¬(t = 0)) (defseq _v1 tf1 (t - 1) nd v))) (100, 101, 102, 115, 101, 113))
  #|state pair_def trajectory
  #|state pair_def (|- deftraj = `@` (λ deftraj : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> ((node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat) -> trajform -> num -> node -> (num -> bool) -> quat, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ nd : node, ∀ v : num -> bool, deftraj _v1 step tf 0 nd v = defseq tf 0 nd v) ∧ (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, deftraj _v1 step tf (SUC t) nd v = `&&` (defseq tf (SUC t) nd v) (step (deftraj _v1 step tf t) nd v))) (100, 101, 102, 116, 114, 97, 106))
  #|state pair_def monotonic
  #|state pair_def ste
  #|state spec ["eval"] (|- ∃ eval : propform -> (num -> bool) -> bool, ∀ p : (num -> bool) -> bool, ∀ v : num -> bool, eval (Propform p) v <=> p v) => (|- ∀ p : (num -> bool) -> bool, ∀ v : num -> bool, eval (Propform p) v <=> p v)
  #|state spec ["tholds"] (|- ∃ tholds : trajform -> (num -> node -> (num -> bool) -> quat) -> (num -> bool) -> bool, (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds (Is_0 nd) seq v <=> `<<=` ZERO (seq 0 nd v)) ∧ (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds (Is_1 nd) seq v <=> `<<=` ONE (seq 0 nd v)) ∧ (∀ tf1 tf2 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (Andj tf1 tf2) seq v <=> tholds tf1 seq v ∧ tholds tf2 seq v) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (When tf1 p) seq v <=> eval p v ==> tholds tf1 seq v) ∧ (∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (Next tf1) seq v <=> tholds tf1 (λ t : num, seq (t + 1)) v)) => (|- (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds (Is_0 nd) seq v <=> `<<=` ZERO (seq 0 nd v)) ∧ (∀ seq : num -> node -> (num -> bool) -> quat, ∀ nd : node, ∀ v : num -> bool, tholds (Is_1 nd) seq v <=> `<<=` ONE (seq 0 nd v)) ∧ (∀ tf1 tf2 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (Andj tf1 tf2) seq v <=> tholds tf1 seq v ∧ tholds tf2 seq v) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (When tf1 p) seq v <=> eval p v ==> tholds tf1 seq v) ∧ (∀ tf1 : trajform, ∀ seq : num -> node -> (num -> bool) -> quat, ∀ v : num -> bool, tholds (Next tf1) seq v <=> tholds tf1 (λ t : num, seq (t + 1)) v))
  #|state spec ["defseq"] (|- ∃ defseq : trajform -> num -> node -> (num -> bool) -> quat, (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq (Is_0 n) t nd v = `>->` (n = nd ∧ t = 0) ZERO) ∧ (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq (Is_1 n) t nd v = `>->` (n = nd ∧ t = 0) ONE) ∧ (∀ tf1 tf2 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (Andj tf1 tf2) t nd v = `&&` (defseq tf1 t nd v) (defseq tf2 t nd v)) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (When tf1 p) t nd v = `>->` (eval p v) (defseq tf1 t nd v)) ∧ (∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (Next tf1) t nd v = `>->` (¬(t = 0)) (defseq tf1 (t - 1) nd v))) => (|- (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq (Is_0 n) t nd v = `>->` (n = nd ∧ t = 0) ZERO) ∧ (∀ v : num -> bool, ∀ n nd : node, ∀ t : num, defseq (Is_1 n) t nd v = `>->` (n = nd ∧ t = 0) ONE) ∧ (∀ tf1 tf2 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (Andj tf1 tf2) t nd v = `&&` (defseq tf1 t nd v) (defseq tf2 t nd v)) ∧ (∀ p : propform, ∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (When tf1 p) t nd v = `>->` (eval p v) (defseq tf1 t nd v)) ∧ (∀ tf1 : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, defseq (Next tf1) t nd v = `>->` (¬(t = 0)) (defseq tf1 (t - 1) nd v)))
  #|state spec ["deftraj"] (|- ∃ deftraj : ((node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat) -> trajform -> num -> node -> (num -> bool) -> quat, (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ nd : node, ∀ v : num -> bool, deftraj step tf 0 nd v = defseq tf 0 nd v) ∧ (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, deftraj step tf (SUC t) nd v = `&&` (defseq tf (SUC t) nd v) (step (deftraj step tf t) nd v))) => (|- (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ nd : node, ∀ v : num -> bool, deftraj step tf 0 nd v = defseq tf 0 nd v) ∧ (∀ step : (node -> (num -> bool) -> quat) -> node -> (num -> bool) -> quat, ∀ tf : trajform, ∀ t : num, ∀ nd : node, ∀ v : num -> bool, deftraj step tf (SUC t) nd v = `&&` (defseq tf (SUC t) nd v) (step (deftraj step tf t) nd v)))
  #|state ind_store ("node", 1) node_INDUCT node_RECURSION
  #|state ind_store ("propform", 1) propform_INDUCT propform_RECURSION
  #|state ind_store ("quat", 4) quat_INDUCT quat_RECURSION
  #|state ind_store ("trajform", 5) trajform_INDUCT trajform_RECURSION
  #|state ind_type "enum Node { Node(Num) }" node_INDUCT node_RECURSION
  #|state ind_type "enum Propform { Propform(((Num) -> Bool) -> Bool) }" propform_INDUCT propform_RECURSION
  #|state ind_type "enum Quat { X; ZERO; ONE; TOP }" quat_INDUCT quat_RECURSION
  #|state ind_type "enum Trajform { Is_0(Node); Is_1(Node); Andj(Trajform, Trajform); When(Trajform, Propform); Next(Trajform) }" trajform_INDUCT trajform_RECURSION
  #|state distinct "quat" quat_DISTINCT
  #|state distinct "trajform" (|- (∀ a a' : node, ¬(Is_0 a = Is_1 a')) ∧ (∀ a : node, ∀ a0' a1' : trajform, ¬(Is_0 a = Andj a0' a1')) ∧ (∀ a : node, ∀ a0' : trajform, ∀ a1' : propform, ¬(Is_0 a = When a0' a1')) ∧ (∀ a : node, ∀ a' : trajform, ¬(Is_0 a = Next a')) ∧ (∀ a : node, ∀ a0' a1' : trajform, ¬(Is_1 a = Andj a0' a1')) ∧ (∀ a : node, ∀ a0' : trajform, ∀ a1' : propform, ¬(Is_1 a = When a0' a1')) ∧ (∀ a : node, ∀ a' : trajform, ¬(Is_1 a = Next a')) ∧ (∀ a0 a1 a0' : trajform, ∀ a1' : propform, ¬(Andj a0 a1 = When a0' a1')) ∧ (∀ a0 a1 a' : trajform, ¬(Andj a0 a1 = Next a')) ∧ (∀ a0 : trajform, ∀ a1 : propform, ∀ a' : trajform, ¬(When a0 a1 = Next a')))
  #|state injective "node" (|- ∀ a a' : num, Node a = Node a' <=> a = a')
  #|state injective "propform" (|- ∀ a a' : (num -> bool) -> bool, Propform a = Propform a' <=> a = a')
  #|state injective "trajform" (|- (∀ a a' : node, Is_0 a = Is_0 a' <=> a = a') ∧ (∀ a a' : node, Is_1 a = Is_1 a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : trajform, Andj a0 a1 = Andj a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 : trajform, ∀ a1 : propform, ∀ a0' : trajform, ∀ a1' : propform, When a0 a1 = When a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a a' : trajform, Next a = Next a' <=> a = a'))

///|
fn init {
  @theory.register_interface("Examples/ste", theory_interface)
}
