// Checked-in human-readable theory interface for Unity/mk_ensures.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/mk_ensures`.

///|
pub let theory_interface : String =
  #|theory "Unity/mk_ensures"
  #|
  #|const EXIST_TRANSITION : ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool
  #|const ENSURES : ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool
  #|const ENSURES_STMT : ('A -> bool) -> ('A -> bool) -> ('A -> 'A) -> 'A -> bool
  #|
  #|def EXIST_TRANSITION['A] = `@` (λ EXIST_TRANSITION : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), (∀ p q : 'A -> bool, EXIST_TRANSITION _v1 p q NIL['A -> 'A] <=> F) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, EXIST_TRANSITION _v1 p q (CONS st Pr) <=> (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∨ EXIST_TRANSITION _v1 p q Pr)) (69, 88, 73, 83, 84, 95, 84, 82, 65, 78, 83, 73, 84, 73, 79, 78)
  #|def ENSURES['A] = (λ _v1 _v2 : 'A -> bool, λ _v3 : list('A -> 'A), UNLESS _v1 _v2 _v3 ∧ EXIST_TRANSITION _v1 _v2 _v3)
  #|def ENSURES_STMT['A] = (λ _v1 _v2 : 'A -> bool, λ _v3 : 'A -> 'A, λ s : 'A, _v1 s ∧ ¬_v2 s ==> _v2 (_v3 s))
  #|
  #|thm EXIST_TRANSITION = [st : 'A -> 'A, Pr : list('A -> 'A)] |- (∀ p q : 'A -> bool, EXIST_TRANSITION p q NIL['A -> 'A] <=> F) ∧ (∀ p q : 'A -> bool, EXIST_TRANSITION p q (CONS st Pr) <=> (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∨ EXIST_TRANSITION p q Pr)
  #|thm ENSURES = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr <=> UNLESS p q Pr ∧ EXIST_TRANSITION p q Pr
  #|thm ENSURES_STMT = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ENSURES_STMT p q st = (λ s : 'A, p s ∧ ¬q s ==> q (st s))
  #|thm ENSURES_lemma0 = |- ∀ p q r : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∧ (∀ s : 'A, q s ==> r s) ==> (∀ s : 'A, p s ∧ ¬r s ==> r (st s))
  #|thm ENSURES_lemma1 = |- ∀ p p' q q' : 'A -> bool, ∀ h : 'A -> 'A, (∀ s : 'A, UNLESS_STMT p q h s) ==> (∀ s : 'A, UNLESS_STMT p' q' h s) ==> (∀ s : 'A, p' s ∧ ¬q' s ==> q' (h s)) ==> (∀ s : 'A, `/\\*` p p' s ∧ ¬`\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q') s ==> `\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q') (h s))
  #|thm ENSURES_lemma2 = |- ∀ p q r : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ==> (∀ s : 'A, (p s ∨ r s) ∧ ¬(q s ∨ r s) ==> q (st s) ∨ r (st s))
  #|thm ENSURES_lemma3 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p (`\\/*` q r) Pr ==> ENSURES (`\\/*` (`/\\*` p (Not q)) (`/\\*` p q)) (`\\/*` q r) Pr
  #|thm ENSURES_lemma4 = |- ∀ p q r : 'A -> bool, ∀ st : 'A -> 'A, (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ==> (∀ s : 'A, `\\/*` p r s ∧ ¬`\\/*` q r s ==> `\\/*` q r (st s))
  #|thm EXIST_TRANSITION_thm1 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), EXIST_TRANSITION p q Pr ∧ (∀ s : 'A, q s ==> r s) ==> EXIST_TRANSITION p r Pr
  #|thm EXIST_TRANSITION_thm2 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), EXIST_TRANSITION p False['A] Pr ==> (∀ s : 'A, Not p s)
  #|thm EXIST_TRANSITION_thm3 = |- ∀ p : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), EXIST_TRANSITION False['A] p (CONS st Pr)
  #|thm EXIST_TRANSITION_thm4 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), EXIST_TRANSITION p q Pr ==> EXIST_TRANSITION (`\\/*` p r) (`\\/*` q r) Pr
  #|thm APPEND_lemma01 = |- ∀ l : list('A), APPEND l NIL['A] = l
  #|thm EXIST_TRANSITION_thm5 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ==> EXIST_TRANSITION p q (CONS st Pr)
  #|thm APPEND_lemma02 = |- ∀ st : 'A, ∀ l : list('A), APPEND (CONS st NIL['A]) l = CONS st l
  #|thm APPEND_lemma03 = |- ∀ st : 'A, ∀ l1 l2 : list('A), APPEND (APPEND l1 (CONS st NIL['A])) l2 = APPEND l1 (CONS st l2)
  #|thm APPEND_lemma04 = |- ∀ st : 'A, ∀ l1 l2 : list('A), APPEND (CONS st l1) l2 = CONS st (APPEND l1 l2)
  #|thm EXIST_TRANSITION_thm6 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr1 Pr2 : list('A -> 'A), (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ==> EXIST_TRANSITION p q (APPEND Pr1 (CONS st Pr2))
  #|thm EXIST_TRANSITION_thm7 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q FPr ==> EXIST_TRANSITION p q (APPEND FPr GPr)
  #|thm EXIST_TRANSITION_thm8 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q FPr ==> EXIST_TRANSITION p q (APPEND GPr FPr)
  #|thm EXIST_TRANSITION_thm9 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q (APPEND FPr GPr) ==> EXIST_TRANSITION p q (APPEND FPr (CONS st GPr))
  #|thm EXIST_TRANSITION_thm10 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), EXIST_TRANSITION p q Pr ==> EXIST_TRANSITION p q (CONS st Pr)
  #|thm EXIST_TRANSITION_thm11 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), EXIST_TRANSITION p q (APPEND (CONS st NIL['A -> 'A]) Pr) <=> EXIST_TRANSITION p q (APPEND Pr (CONS st NIL['A -> 'A]))
  #|thm EXIST_TRANSITION_thm12a = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q (APPEND FPr GPr) ==> EXIST_TRANSITION p q (APPEND GPr FPr)
  #|thm EXIST_TRANSITION_thm12b = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q (APPEND GPr FPr) ==> EXIST_TRANSITION p q (APPEND FPr GPr)
  #|thm EXIST_TRANSITION_thm12 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), EXIST_TRANSITION p q (APPEND GPr FPr) <=> EXIST_TRANSITION p q (APPEND FPr GPr)
  #|thm ENSURES_thm0 = |- ∀ p q : 'A -> bool, ENSURES p q NIL['A -> 'A] <=> F
  #|thm ENSURES_thm1 = |- ∀ p : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ENSURES p p (CONS st Pr)
  #|thm ENSURES_thm2 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr ∧ (∀ s : 'A, q s ==> r s) ==> ENSURES p r Pr
  #|thm ENSURES_thm3 = |- ∀ p : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p False['A] Pr ==> (∀ s : 'A, Not p s)
  #|thm ENSURES_thm4 = |- ∀ p q p' q' : 'A -> bool, ∀ Pr : list('A -> 'A), UNLESS p q Pr ∧ ENSURES p' q' Pr ==> ENSURES (`/\\*` p p') (`\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q')) Pr
  #|thm ENSURES_thm5 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr ==> ENSURES (`\\/*` p r) (`\\/*` q r) Pr
  #|thm ENSURES_cor1 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), (∀ s : 'A, p s ==> q s) ==> ENSURES p q (CONS st Pr)
  #|thm ENSURES_cor2 = |- ∀ p q : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr ==> UNLESS p q Pr
  #|thm ENSURES_cor3 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES (`\\/*` p q) r Pr ==> ENSURES p (`\\/*` q r) Pr
  #|thm ENSURES_cor4 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p (`\\/*` q r) Pr ==> ENSURES (`/\\*` p (Not q)) (`\\/*` q r) Pr
  #|thm ENSURES_cor5 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr ==> ENSURES p (`\\/*` q r) Pr
  #|thm ENSURES_cor6 = |- ∀ p : 'A -> bool, ∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ENSURES False['A] p (CONS st Pr)
  #|thm ENSURES_cor7 = |- ∀ p q r : 'A -> bool, ∀ Pr : list('A -> 'A), ENSURES p q Pr ∧ STABLE r Pr ==> ENSURES (`/\\*` p r) (`/\\*` q r) Pr
  #|
  #|state pair_def (|- EXIST_TRANSITION['A] = `@` (λ EXIST_TRANSITION : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), (∀ p q : 'A -> bool, EXIST_TRANSITION _v1 p q NIL['A -> 'A] <=> F) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, EXIST_TRANSITION _v1 p q (CONS st Pr) <=> (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∨ EXIST_TRANSITION _v1 p q Pr)) (69, 88, 73, 83, 84, 95, 84, 82, 65, 78, 83, 73, 84, 73, 79, 78))
  #|state pair_def ENSURES
  #|state pair_def ENSURES_STMT
  #|state spec ["EXIST_TRANSITION"] (|- ∃ EXIST_TRANSITION : ('A -> bool) -> ('A -> bool) -> list('A -> 'A) -> bool, (∀ p q : 'A -> bool, EXIST_TRANSITION p q NIL['A -> 'A] <=> F) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, EXIST_TRANSITION p q (CONS st Pr) <=> (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∨ EXIST_TRANSITION p q Pr)) => (|- (∀ p q : 'A -> bool, EXIST_TRANSITION p q NIL['A -> 'A] <=> F) ∧ (∀ st : 'A -> 'A, ∀ Pr : list('A -> 'A), ∀ p q : 'A -> bool, EXIST_TRANSITION p q (CONS st Pr) <=> (∀ s : 'A, p s ∧ ¬q s ==> q (st s)) ∨ EXIST_TRANSITION p q Pr))

///|
fn init {
  @theory.register_interface("Unity/mk_ensures", theory_interface)
}
