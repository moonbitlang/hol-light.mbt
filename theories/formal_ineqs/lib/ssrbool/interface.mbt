// Checked-in human-readable theory interface for Formal_ineqs/lib/ssrbool.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/lib/ssrbool`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/lib/ssrbool"
  #|
  #|const isSome : option('?1) -> bool
  #|const XOR : bool -> bool -> bool
  #|const subpred : ('?1 -> bool) -> ('?1 -> bool) -> bool
  #|const subrel : ('?1 -> '?2 -> bool) -> ('?1 -> '?2 -> bool) -> bool
  #|const pred0 : '?1 -> bool
  #|const predT : '?1 -> bool
  #|const predI : ('?1 -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const predU : ('?1 -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const predC : ('?1 -> bool) -> '?1 -> bool
  #|const predD : ('?1 -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const preim : ('?1 -> 'A) -> ('A -> bool) -> '?1 -> bool
  #|const relU : ('?1 -> '?2 -> bool) -> ('?1 -> '?2 -> bool) -> '?1 -> '?2 -> bool
  #|
  #|def isSome['?1] = `@` (λ isSome : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> option('?1) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (isSome _v1 NONE['?1] <=> F) ∧ (∀ x : '?1, isSome _v1 (SOME x) <=> T)) (105, 115, 83, 111, 109, 101)
  #|def XOR = (λ _v1 _v2 : bool, COND _v1 (¬_v2) _v2)
  #|def subpred['?1] = (λ _v1 _v2 : '?1 -> bool, ∀ x : '?1, _v1 x ==> _v2 x)
  #|def subrel['?1, '?2] = (λ _v1 _v2 : '?1 -> '?2 -> bool, ∀ x : '?1, ∀ y : '?2, _v1 x y ==> _v2 x y)
  #|def pred0['?1] = (λ x : '?1, F)
  #|def predT['?1] = (λ x : '?1, T)
  #|def predI['?1] = (λ _v1 _v2 : '?1 -> bool, λ x : '?1, _v1 x ∧ _v2 x)
  #|def predU['?1] = (λ _v1 _v2 : '?1 -> bool, λ x : '?1, _v1 x ∨ _v2 x)
  #|def predC['?1] = (λ _v1 : '?1 -> bool, λ x : '?1, ¬_v1 x)
  #|def predD['?1] = (λ _v1 _v2 : '?1 -> bool, λ x : '?1, ¬_v2 x ∧ _v1 x)
  #|def preim['?1, 'A] = (λ _v1 : '?1 -> 'A, λ _v2 : 'A -> bool, λ x : '?1, _v2 (_v1 x))
  #|def relU['?1, '?2] = (λ _v1 _v2 : '?1 -> '?2 -> bool, λ x : '?1, λ y : '?2, _v1 x y ∨ _v2 x y)
  #|
  #|thm iffLR = [P : bool, Q : bool] P <=> Q |- P ==> Q
  #|thm iffRL = [P : bool, Q : bool] P <=> Q |- Q ==> P
  #|thm iffLRn = [P : bool, Q : bool] P <=> Q |- ¬P ==> ¬Q
  #|thm iffRLn = [P : bool, Q : bool] P <=> Q |- ¬Q ==> ¬P
  #|thm `iffLR#v1` = |- ∀ P Q : bool, (P <=> Q) ==> P ==> Q
  #|thm `iffRL#v1` = |- ∀ Q P : bool, (P <=> Q) ==> Q ==> P
  #|thm `iffLRn#v1` = |- ∀ P Q : bool, (P <=> Q) ==> ¬P ==> ¬Q
  #|thm `iffRLn#v1` = |- ∀ Q P : bool, (P <=> Q) ==> ¬Q ==> ¬P
  #|thm is_true_true = |- T
  #|thm not_false_is_true = |- ¬F
  #|thm isT = |- T
  #|thm notF = |- ¬F
  #|thm negbT = |- ∀ b : bool, (b <=> F) ==> ¬b
  #|thm negbTE = |- ∀ b : bool, ¬b ==> (b <=> F)
  #|thm negbF = |- ∀ b : bool, b ==> (¬b <=> F)
  #|thm negbFE = |- ∀ b : bool, (¬b <=> F) ==> b
  #|thm negbK = |- ∀ b : bool, ¬¬b <=> b
  #|thm negbNE = |- ∀ b : bool, ¬¬b ==> b
  #|thm negb_inj = |- ∀ b1 b2 : bool, (¬b1 <=> ¬b2) ==> (b1 <=> b2)
  #|thm negbLR = |- ∀ b c : bool, (b <=> ¬c) ==> (¬b <=> c)
  #|thm negbRL = |- ∀ b c : bool, (¬b <=> c) ==> (b <=> ¬c)
  #|thm contra = |- ∀ c b : bool, (c ==> b) ==> ¬b ==> ¬c
  #|thm contraNN = |- ∀ c b : bool, (c ==> b) ==> ¬b ==> ¬c
  #|thm contraL = |- ∀ c b : bool, (c ==> ¬b) ==> b ==> ¬c
  #|thm contraR = |- ∀ c b : bool, (¬c ==> b) ==> ¬b ==> c
  #|thm contraLR = |- ∀ c b : bool, (¬c ==> ¬b) ==> b ==> c
  #|thm contraT = |- ∀ b : bool, (¬b ==> F) ==> b
  #|thm wlog_neg = |- ∀ b : bool, (¬b ==> b) ==> b
  #|thm contraFT = |- ∀ c b : bool, (¬c ==> b) ==> (b <=> F) ==> c
  #|thm contraFN = |- ∀ c b : bool, (c ==> b) ==> (b <=> F) ==> ¬c
  #|thm contraTF = |- ∀ c b : bool, (c ==> ¬b) ==> b ==> (c <=> F)
  #|thm contraNF = |- ∀ c b : bool, (c ==> b) ==> ¬b ==> (c <=> F)
  #|thm contraFF = |- ∀ c b : bool, (c ==> b) ==> (b <=> F) ==> (c <=> F)
  #|thm isSome = |- (isSome NONE['?1] <=> F) ∧ (∀ x : '?1, isSome (SOME x) <=> T)
  #|thm if_same = [b : bool, vT : 'A] |- COND b vT vT = vT
  #|thm if_neg = [b : bool, vF : 'A, vT : 'A] |- COND (¬b) vT vF = COND b vF vT
  #|thm fun_if = [b : bool, vT : 'A, f : 'A -> 'B, vF : 'A] |- f (COND b vT vF) = COND b (f vT) (f vF)
  #|thm if_arg = [b : bool] |- ∀ fT fF : 'A -> 'B, ∀ x : 'A, COND b fT fF x = COND b (fT x) (fF x)
  #|thm `if_same#v1` = |- ∀ b : bool, ∀ vT : 'A, COND b vT vT = vT
  #|thm `if_neg#v1` = |- ∀ b : bool, ∀ vF vT : 'A, COND (¬b) vT vF = COND b vF vT
  #|thm `fun_if#v1` = |- ∀ b : bool, ∀ vT : 'A, ∀ f : 'A -> 'B, ∀ vF : 'A, f (COND b vT vF) = COND b (f vT) (f vF)
  #|thm `if_arg#v1` = |- ∀ b : bool, ∀ fT fF : 'A -> 'B, ∀ x : 'A, COND b fT fF x = COND b (fT x) (fF x)
  #|thm andTb = |- ∀ b : bool, T ∧ b <=> b
  #|thm andFb = |- ∀ b : bool, F ∧ b <=> F
  #|thm andbT = |- ∀ b : bool, b ∧ T <=> b
  #|thm andbF = |- ∀ b : bool, b ∧ F <=> F
  #|thm andbb = |- ∀ b : bool, b ∧ b <=> b
  #|thm andbC = |- ∀ b c : bool, b ∧ c <=> c ∧ b
  #|thm andbA = |- ∀ b c p : bool, b ∧ c ∧ p <=> (b ∧ c) ∧ p
  #|thm andbCA = |- ∀ b c p : bool, b ∧ c ∧ p <=> c ∧ b ∧ p
  #|thm andbAC = |- ∀ b c p : bool, (b ∧ c) ∧ p <=> (b ∧ p) ∧ c
  #|thm orTb = |- ∀ b : bool, T ∨ b <=> T
  #|thm orFb = |- ∀ b : bool, F ∨ b <=> b
  #|thm orbT = |- ∀ b : bool, b ∨ T <=> T
  #|thm orbF = |- ∀ b : bool, b ∨ F <=> b
  #|thm orbb = |- ∀ b : bool, b ∨ b <=> b
  #|thm orbC = |- ∀ b c : bool, b ∨ c <=> c ∨ b
  #|thm orbA = |- ∀ b c p : bool, b ∨ c ∨ p <=> (b ∨ c) ∨ p
  #|thm orbCA = |- ∀ b c p : bool, b ∨ c ∨ p <=> c ∨ b ∨ p
  #|thm orbAC = |- ∀ b c p : bool, (b ∨ c) ∨ p <=> (b ∨ p) ∨ c
  #|thm andbN = |- ∀ b : bool, b ∧ ¬b <=> F
  #|thm andNb = |- ∀ b : bool, ¬b ∧ b <=> F
  #|thm orbN = |- ∀ b : bool, b ∨ ¬b
  #|thm orNb = |- ∀ b : bool, ¬b ∨ b
  #|thm andb_orl = |- ∀ b c p : bool, (b ∨ c) ∧ p <=> b ∧ p ∨ c ∧ p
  #|thm andb_orr = |- ∀ b c p : bool, b ∧ (c ∨ p) <=> b ∧ c ∨ b ∧ p
  #|thm orb_andl = |- ∀ b c p : bool, b ∧ c ∨ p <=> (b ∨ p) ∧ (c ∨ p)
  #|thm orb_andr = |- ∀ b c p : bool, b ∨ c ∧ p <=> (b ∨ c) ∧ (b ∨ p)
  #|thm andb_idl = |- ∀ a b : bool, (b ==> a) ==> (a ∧ b <=> b)
  #|thm andb_idr = |- ∀ a b : bool, (a ==> b) ==> (a ∧ b <=> a)
  #|thm andb_id2l = |- ∀ a b c : bool, (a ==> (b <=> c)) ==> (a ∧ b <=> a ∧ c)
  #|thm andb_id2r = |- ∀ a b c : bool, (b ==> (a <=> c)) ==> (a ∧ b <=> c ∧ b)
  #|thm orb_idl = |- ∀ a b : bool, (a ==> b) ==> (a ∨ b <=> b)
  #|thm orbb_idr = |- ∀ a b : bool, (b ==> a) ==> (a ∨ b <=> a)
  #|thm orb_id2l = |- ∀ a b c : bool, (¬a ==> (b <=> c)) ==> (a ∨ b <=> a ∨ c)
  #|thm orb_id2r = |- ∀ a b c : bool, (¬b ==> (a <=> c)) ==> (a ∨ b <=> c ∨ b)
  #|thm negb_and = |- ∀ a b : bool, ¬(a ∧ b) <=> ¬a ∨ ¬b
  #|thm negb_or = |- ∀ a b : bool, ¬(a ∨ b) <=> ¬a ∧ ¬b
  #|thm andbK = |- ∀ a b : bool, a ∧ b ∨ a <=> a
  #|thm andKb = |- ∀ a b : bool, a ∨ b ∧ a <=> a
  #|thm orbK = |- ∀ a b : bool, (a ∨ b) ∧ a <=> a
  #|thm orKb = |- ∀ a b : bool, a ∧ (b ∨ a) <=> a
  #|thm implybT = |- ∀ b : bool, b ==> T
  #|thm implybF = |- ∀ b : bool, b ==> F <=> ¬b
  #|thm implyFb = |- ∀ b : bool, F ==> b
  #|thm implyTb = |- ∀ b : bool, T ==> b <=> b
  #|thm implybb = |- ∀ b : bool, b ==> b
  #|thm negb_imply = |- ∀ a b : bool, ¬(a ==> b) <=> a ∧ ¬b
  #|thm implybE = |- ∀ a b : bool, a ==> b <=> ¬a ∨ b
  #|thm implyNb = |- ∀ a b : bool, ¬a ==> b <=> a ∨ b
  #|thm implybN = |- ∀ a b : bool, a ==> ¬b <=> b ==> ¬a
  #|thm implybNN = |- ∀ a b : bool, ¬a ==> ¬b <=> b ==> a
  #|thm implyb_idl = |- ∀ a b : bool, (¬a ==> b) ==> (a ==> b <=> b)
  #|thm implyb_idr = |- ∀ a b : bool, (b ==> ¬a) ==> (a ==> b <=> ¬a)
  #|thm implyb_id2l = |- ∀ a b c : bool, (a ==> (b <=> c)) ==> (a ==> b <=> a ==> c)
  #|thm XOR_DEF = |- ∀ p q : bool, XOR p q <=> COND p (¬q) q
  #|thm addFb = |- ∀ b : bool, XOR F b <=> b
  #|thm addbF = |- ∀ b : bool, XOR b F <=> b
  #|thm addbb = |- ∀ b : bool, XOR b b <=> F
  #|thm addbC = |- ∀ b c : bool, XOR b c <=> XOR c b
  #|thm addbA = |- ∀ a b c : bool, XOR a (XOR b c) <=> XOR (XOR a b) c
  #|thm addbCA = |- ∀ a b c : bool, XOR (XOR a b) c <=> XOR (XOR a c) b
  #|thm addbAC = |- ∀ a b c : bool, XOR a (XOR b c) <=> XOR b (XOR a c)
  #|thm andb_addl = |- ∀ a b c : bool, XOR a b ∧ c <=> XOR (a ∧ c) (b ∧ c)
  #|thm andb_addr = |- ∀ a b c : bool, a ∧ XOR b c <=> XOR (a ∧ b) (a ∧ c)
  #|thm addKb = |- ∀ x y : bool, XOR x (XOR x y) <=> y
  #|thm addbK = |- ∀ x y : bool, XOR (XOR y x) x <=> y
  #|thm addIb = |- ∀ x y1 y2 : bool, (XOR y1 x <=> XOR y2 x) ==> (y1 <=> y2)
  #|thm addbI = |- ∀ x y1 y2 : bool, (XOR x y1 <=> XOR x y2) ==> (y1 <=> y2)
  #|thm addTb = |- ∀ b : bool, XOR T b <=> ¬b
  #|thm addbT = |- ∀ b : bool, XOR b T <=> ¬b
  #|thm addbN = |- ∀ a b : bool, XOR a (¬b) <=> ¬XOR a b
  #|thm addNb = |- ∀ a b : bool, XOR (¬a) b <=> ¬XOR a b
  #|thm subpred = |- ∀ p1 p2 : '?1 -> bool, subpred p1 p2 <=> (∀ x : '?1, p1 x ==> p2 x)
  #|thm subrel = |- ∀ r1 r2 : '?1 -> '?2 -> bool, subrel r1 r2 <=> (∀ x : '?1, ∀ y : '?2, r1 x y ==> r2 x y)
  #|thm pred0 = |- pred0['?1] = (λ x : '?1, F)
  #|thm predT = |- predT['?1] = (λ x : '?1, T)
  #|thm predI = |- ∀ p1 p2 : '?1 -> bool, predI p1 p2 = (λ x : '?1, p1 x ∧ p2 x)
  #|thm predU = |- ∀ p1 p2 : '?1 -> bool, predU p1 p2 = (λ x : '?1, p1 x ∨ p2 x)
  #|thm predC = |- ∀ p : '?1 -> bool, predC p = (λ x : '?1, ¬p x)
  #|thm predD = |- ∀ p2 p1 : '?1 -> bool, predD p1 p2 = (λ x : '?1, ¬p2 x ∧ p1 x)
  #|thm preim = |- ∀ d : 'A -> bool, ∀ f : '?1 -> 'A, preim f d = (λ x : '?1, d (f x))
  #|thm relU = |- ∀ r1 r2 : '?1 -> '?2 -> bool, relU r1 r2 = (λ x : '?1, λ y : '?2, r1 x y ∨ r2 x y)
  #|thm subrelUl = |- ∀ r1 r2 : '?1 -> '?2 -> bool, subrel r1 (relU r1 r2)
  #|thm subrelUr = |- ∀ r1 r2 : '?1 -> '?2 -> bool, subrel r2 (relU r1 r2)
  #|
  #|state pair_def (|- isSome['?1] = `@` (λ isSome : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> option('?1) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (isSome _v1 NONE['?1] <=> F) ∧ (∀ x : '?1, isSome _v1 (SOME x) <=> T)) (105, 115, 83, 111, 109, 101))
  #|state pair_def isSome
  #|state pair_def XOR_DEF
  #|state pair_def subpred
  #|state pair_def subrel
  #|state pair_def pred0
  #|state pair_def predT
  #|state pair_def predI
  #|state pair_def predU
  #|state pair_def predC
  #|state pair_def predD
  #|state pair_def preim
  #|state pair_def relU
  #|state spec ["isSome"] (|- ∃ isSome : option('?1) -> bool, (isSome NONE['?1] <=> F) ∧ (∀ x : '?1, isSome (SOME x) <=> T)) => isSome

///|
fn init {
  @theory.register_interface("Formal_ineqs/lib/ssrbool", theory_interface)
}
