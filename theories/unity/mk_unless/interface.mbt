// Checked-in human-readable theory interface for Unity/mk_unless.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/mk_unless`.

///|
pub let theory_interface : String =
  #|theory "Unity/mk_unless"
  #|
  #|const UNLESS_STMT : ('A -> bool) -> ('A -> bool) -> ('A -> 'A) -> 'A -> bool
  #|const UNLESS : ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool
  #|const STABLE_STMT : ('A -> bool) -> ('A -> 'A) -> 'A -> bool
  #|const STABLE : ('A -> bool) -> list('A -> 'A) -> bool
  #|const INVARIANT : ('A -> bool) -> prod('A -> bool, list('A -> 'A)) -> bool
  #|
  #|def UNLESS_STMT['A] = (λ _v1 _v2 : 'A -> bool, λ _v3 : 'A -> 'A, λ s : 'A, _v1 s ∧ ¬_v2 s ==> _v1 (_v3 s) ∨ _v2 (_v3 s))
  #|def UNLESS['A] = `@` (λ UNLESS : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ p q : 'A -> bool, UNLESS _v1 p q NIL['A -> 'A] <=> T) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, UNLESS _v1 p q (CONS st Pr) <=> (∀ s : 'A, UNLESS_STMT p q st s) ∧ UNLESS _v1 p q Pr)) (85, 78, 76, 69, 83, 83)
  #|def STABLE_STMT['A] = (λ _v1 : 'A -> bool, λ _v2 : 'A -> 'A, λ s : 'A, _v1 s ==> _v1 (_v2 s))
  #|def STABLE['A] = (λ _v1 : 'A -> bool, λ _v2 : list('A -> 'A), UNLESS _v1 False['A] _v2)
  #|def INVARIANT['A] = (λ _v1 : 'A -> bool, λ _v2 : prod('A -> bool, list('A -> 'A)), (∀ s : 'A, FST _v2 s ==> _v1 s) ∧ STABLE _v1 (SND _v2))
  #|
  #|thm UNLESS_STMT = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, UNLESS_STMT p q st = (λ s : 'A, p s ∧ ¬q s ==> p (st s) ∨ q (st s))
  #|thm UNLESS = [st : 'A -> 'A, Pr : list('A -> 'A)] |- (∀ p q : 'A -> bool, UNLESS p q NIL['A -> 'A] <=> T) ∧ (∀ p q : 'A -> bool, UNLESS p q (CONS st Pr) <=> (∀ s : 'A, UNLESS_STMT p q st s) ∧ UNLESS p q Pr)
  #|thm STABLE_STMT = |- ∀ p : 'A -> bool, ∀ st : 'A -> 'A, STABLE_STMT p st = (λ s : 'A, p s ==> p (st s))
  #|thm STABLE = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), STABLE p Pr <=> UNLESS p False['A] Pr
  #|thm INVARIANT = |- ∀ p0 p : 'A -> bool, ∀ Pr : list('A -> 'A), INVARIANT p (p0, Pr) <=> (∀ s : 'A, p0 s ==> p s) ∧ STABLE p Pr
  #|thm IMP_IMP_CONJIMP_lemma = |- ∀ p q ps qs p' q' p_s q_s : bool, (p ∧ ¬q ==> ps ∨ qs) ==> (p' ∧ ¬q' ==> p_s ∨ q_s) ==> p ∧ p' ∧ (¬p ∨ ¬q') ∧ (¬p' ∨ ¬q) ∧ (¬q ∨ ¬q') ==> ps ∧ p_s ∨ ps ∧ q_s ∨ p_s ∧ qs ∨ qs ∧ q_s
  #|thm NOT_NOT_OR_lemma = |- ∀ t1 t2 t3 : bool, t1 ∨ t2 ∨ t3 <=> ¬(¬t1 ∧ ¬t2) ∨ t3
  #|thm CONJ_IMPLY_THM = |- ∀ p p' q q' : bool, (p ∨ p') ∧ (p ∨ ¬q') ∧ (p' ∨ ¬q) ∧ (¬q ∨ ¬q') <=> p ∧ ¬q ∨ p' ∧ ¬q'
  #|thm UNLESS_STMT_thm0 = |- ∀ p : 'A -> bool, ∀ st : 'A -> 'A, ∀ s : 'A, UNLESS_STMT p p st s
  #|thm UNLESS_STMT_thm1 = |- ∀ p q r : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q st s) ∧ (∀ s : 'A, q s ==> r s) ==> (∀ s : 'A, UNLESS_STMT p r st s)
  #|thm UNLESS_STMT_thm2 = |- ∀ p q p' q' : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q st s) ∧ (∀ s : 'A, UNLESS_STMT p' q' st s) ==> (∀ s : 'A, UNLESS_STMT (`\\/*` p p') (`\\/*` q q') st s)
  #|thm UNLESS_STMT_thm3 = |- ∀ p q p' q' : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q st s) ∧ (∀ s : 'A, UNLESS_STMT p' q' st s) ==> (∀ s : 'A, UNLESS_STMT (`/\\*` p p') (`\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q')) st s)
  #|thm UNLESS_STMT_thm4 = |- ∀ p q p' q' : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q st s) ∧ (∀ s : 'A, UNLESS_STMT p' q' st s) ==> (∀ s : 'A, UNLESS_STMT (`\\/*` p p') (`\\/*` (`\\/*` (`/\\*` (Not p) q') (`/\\*` (Not p') q)) (`/\\*` q q')) st s)
  #|thm UNLESS_STMT_thm5_lemma1 = |- ∀ p q r : bool, (p ==> q) ==> p ∨ r ==> q ∨ r
  #|thm UNLESS_STMT_thm5_lemma2 = |- ∀ P : num -> 'A -> bool, ∀ q : 'A -> bool, ∀ s : 'A, (∃ n : num, P n s) ∨ q s <=> (∃ n : num, P n s ∨ q s)
  #|thm UNLESS_STMT_thm5 = |- ∀ P : num -> 'A -> bool, ∀ q : 'A -> bool, ∀ st : 'A -> 'A, (∀ m : num, ∀ s : 'A, UNLESS_STMT (P m) q st s) ==> (∀ s : 'A, UNLESS_STMT (λ s : 'A, ∃ n : num, P n s) q st s)
  #|thm UNLESS_STMT_thm6 = |- ∀ p q r : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q st s) ==> (∀ s : 'A, UNLESS_STMT (`\\/*` p r) (`\\/*` q r) st s)
  #|thm UNLESS_thm1 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p p Pr
  #|thm UNLESS_thm2 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p (Not p) Pr
  #|thm UNLESS_thm3 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ (∀ s : 'A, q s ==> r s) ==> UNLESS p r Pr
  #|thm UNLESS_thm4 = |- ∀ p q p' q' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS p' q' Pr ==> UNLESS (`/\\*` p p') (`\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q')) Pr
  #|thm UNLESS_thm5 = |- ∀ p q p' q' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS p' q' Pr ==> UNLESS (`\\/*` p p') (`\\/*` (`\\/*` (`/\\*` (Not p) q') (`/\\*` (Not p') q)) (`/\\*` q q')) Pr
  #|thm UNLESS_thm6 = |- ∀ p q p' q' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS p' q' Pr ==> UNLESS (`/\\*` p p') (`\\/*` q q') Pr
  #|thm UNLESS_thm7 = |- ∀ p q p' q' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS p' q' Pr ==> UNLESS (`\\/*` p p') (`\\/*` q q') Pr
  #|thm UNLESS_thm8 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS q r Pr ==> UNLESS (`\\/*` p q) r Pr
  #|thm UNLESS_cor1 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ s : 'A, p s ==> q s) ==> UNLESS p q Pr
  #|thm UNLESS_cor2 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ s : 'A, Not p s ==> q s) ==> UNLESS p q Pr
  #|thm UNLESS_cor3a = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p (`\\/*` q r) Pr ==> UNLESS (`/\\*` p (Not q)) (`\\/*` q r) Pr
  #|thm UNLESS_cor3b = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS (`/\\*` p (Not q)) (`\\/*` q r) Pr ==> UNLESS p (`\\/*` q r) Pr
  #|thm UNLESS_cor3 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS (`/\\*` p (Not q)) (`\\/*` q r) Pr <=> UNLESS p (`\\/*` q r) Pr
  #|thm UNLESS_cor4 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS (`\\/*` p q) r Pr ==> UNLESS p (`\\/*` q r) Pr
  #|thm UNLESS_cor5 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p True['A] Pr
  #|thm UNLESS_cor6 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS True['A] p Pr
  #|thm UNLESS_cor7 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS False['A] p Pr
  #|thm HeJiFeng_lemma1 = |- ∀ p q p' : 'A -> bool, (∀ s : 'A, p s ∧ ¬q s) ==> (∀ s : 'A, p' s) ==> (∀ s : 'A, p s ∨ q s) ==> (∀ s : 'A, p s ∧ ¬q s ==> p' s ∧ ¬q s)
  #|thm HeJiFeng_lemma2 = |- ∀ p q p' : 'A -> bool, (∀ s : 'A, p s ∧ ¬q s) ==> (∀ s : 'A, p' s) ==> (∀ s : 'A, p s ∨ q s) ==> (∀ s : 'A, p' s ∧ ¬q s ==> p s ∧ ¬q s)
  #|thm HeJiFeng_lemma = |- ∀ p q p' : 'A -> bool, (∀ s : 'A, p s ∧ ¬q s) ==> (∀ s : 'A, p' s) ==> (∀ s : 'A, p s ∨ q s) ==> (∀ s : 'A, p s ∧ ¬q s <=> p' s ∧ ¬q s)
  #|thm HeJiFeng_lemma_f = [p' : 'A -> bool, p : 'A -> bool, q : 'A -> bool] ∀ s : 'A, p' s, ∀ s : 'A, p s ∧ ¬q s, ∀ s : 'A, p s ∨ q s |- (λ s : 'A, p s ∧ ¬q s) = (λ s : 'A, p' s ∧ ¬q s)
  #|thm UNLESS_cor8 = |- ∀ p q p' : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ s : 'A, p s ∧ ¬q s) ==> (∀ s : 'A, p' s) ==> (∀ s : 'A, p s ∨ q s) ==> (UNLESS (`/\\*` p (Not q)) q Pr <=> UNLESS (`/\\*` p' (Not q)) q Pr)
  #|thm UNLESS_cor9 = |- ∀ p q p' q' r r' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS (`\\/*` p p') (`\\/*` q r) Pr ∧ UNLESS (`\\/*` q q') (`\\/*` p r') Pr ==> UNLESS (`\\/*` p (`\\/*` p' (`\\/*` q q'))) (`\\/*` (`/\\*` p q) (`\\/*` r r')) Pr
  #|thm UNLESS_cor10 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), STABLE (`\\/*` p q) Pr ==> UNLESS p q Pr
  #|thm UNLESS_cor11 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ s : 'A, Not p s) ==> STABLE p Pr
  #|thm UNLESS_cor12 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ s : 'A, Not p s) ==> STABLE (Not p) Pr
  #|thm UNLESS_cor13 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ UNLESS q p Pr ∧ (∀ s : 'A, Not (`/\\*` p q) s) ==> STABLE (`\\/*` p q) Pr
  #|thm UNLESS_cor14 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p (Not q) Pr ∧ STABLE q Pr ==> UNLESS p (`/\\*` p (Not q)) Pr
  #|thm UNLESS_cor15_lem1 = |- ∀ p q : bool, p ∧ (¬p ∨ ¬q) <=> p ∧ ¬q
  #|thm UNLESS_cor15_lem2 = |- ∀ p q : bool, p ∨ p ∧ q <=> p
  #|thm UNLESS_cor15_lem3 = |- ∀ P Q : num -> bool, (∀ i : num, P i ∧ Q i) <=> (∀ i : num, P i) ∧ (∀ i : num, Q i)
  #|thm UNLESS_STMT_cor15 = |- ∀ P Q : num -> 'A -> bool, ∀ st : 'A -> 'A, (∀ i : num, ∀ s : 'A, UNLESS_STMT (P i) (`/\\*` (P i) (Q i)) st s) ==> (∀ s : 'A, UNLESS_STMT (`!*` P) (`/\\*` (`!*` P) (`?*` Q)) st s)
  #|thm UNLESS_cor15 = |- ∀ P Q : num -> 'A -> bool, ∀ Pr : list('A -> 'A), (∀ i : num, UNLESS (P i) (`/\\*` (P i) (Q i)) Pr) ==> UNLESS (`!*` P) (`/\\*` (`!*` P) (`?*` Q)) Pr
  #|thm UNLESS_cor16 = |- ∀ P Q : num -> 'A -> bool, ∀ Pr : list('A -> 'A), (∀ i : num, UNLESS (P i) (Q i) Pr) ==> (∀ i : num, UNLESS (`/<=\\*` P i) (`\\<=/*` Q i) Pr)
  #|thm UNLESS_cor17 = |- ∀ P : num -> 'A -> bool, ∀ q : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ i : num, UNLESS (P i) q Pr) ==> (∀ i : num, UNLESS (`/<=\\*` P i) q Pr)
  #|thm UNLESS_STMT_cor18 = [q : 'A -> bool] |- ∀ P : num -> 'A -> bool, ∀ Q : '?1, ∀ st : 'A -> 'A, (∀ i : num, ∀ s : 'A, UNLESS_STMT (P i) q st s) ==> (∀ s : 'A, UNLESS_STMT (`?*` P) q st s)
  #|thm UNLESS_cor18 = |- ∀ P : num -> 'A -> bool, ∀ q : 'A -> bool, ∀ Pr : list('A -> 'A), (∀ m : num, UNLESS (P m) q Pr) ==> UNLESS (`?*` P) q Pr
  #|thm UNLESS_cor19 = |- ∀ Pr : list('A -> 'A), STABLE False['A] Pr
  #|thm UNLESS_cor20 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), STABLE p Pr ∧ STABLE q Pr ==> STABLE (`/\\*` p q) Pr
  #|thm UNLESS_cor21 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), STABLE p Pr ∧ STABLE q Pr ==> STABLE (`\\/*` p q) Pr
  #|thm UNLESS_cor22 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ STABLE r Pr ==> UNLESS (`/\\*` p r) (`/\\*` q r) Pr
  #|thm UNLESS_cor23 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ==> UNLESS (`\\/*` p r) (`\\/*` q r) Pr
  #|
  #|state pair_def UNLESS_STMT
  #|state pair_def (|- UNLESS['A] = `@` (λ UNLESS : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ p q : 'A -> bool, UNLESS _v1 p q NIL['A -> 'A] <=> T) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, UNLESS _v1 p q (CONS st Pr) <=> (∀ s : 'A, UNLESS_STMT p q st s) ∧ UNLESS _v1 p q Pr)) (85, 78, 76, 69, 83, 83))
  #|state pair_def STABLE_STMT
  #|state pair_def STABLE
  #|state pair_def INVARIANT
  #|state spec ["UNLESS"] (|- ∃ UNLESS : ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, (∀ p q : 'A -> bool, UNLESS p q NIL['A -> 'A] <=> T) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, UNLESS p q (CONS st Pr) <=> (∀ s : 'A, UNLESS_STMT p q st s) ∧ UNLESS p q Pr)) => (|- (∀ p q : 'A -> bool, UNLESS p q NIL['A -> 'A] <=> T) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, UNLESS p q (CONS st Pr) <=> (∀ s : 'A, UNLESS_STMT p q st s) ∧ UNLESS p q Pr))

///|
fn init {
  @theory.register_interface("Unity/mk_unless", theory_interface)
}
