// Checked-in human-readable theory interface for Unity/mk_comp_unity.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/mk_comp_unity`.

///|
pub let theory_interface : String =
  #|theory "Unity/mk_comp_unity"
  #|
  #|thm COMP_UNLESS_thm1_lemma_1 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q (APPEND FPr GPr) ==> UNLESS p q FPr ∧ UNLESS p q GPr
  #|thm COMP_UNLESS_thm1_lemma_2 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q FPr ∧ UNLESS p q GPr ==> UNLESS p q (APPEND FPr GPr)
  #|thm COMP_UNLESS_thm1 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q (APPEND FPr GPr) <=> UNLESS p q FPr ∧ UNLESS p q GPr
  #|thm COMP_ENSURES_thm1_lemma_1 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q (APPEND FPr GPr) ==> ENSURES p q FPr ∧ UNLESS p q GPr ∨ ENSURES p q GPr ∧ UNLESS p q FPr
  #|thm COMP_ENSURES_thm1_lemma_2 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q FPr ∧ UNLESS p q GPr ∨ ENSURES p q GPr ∧ UNLESS p q FPr ==> ENSURES p q (APPEND FPr GPr)
  #|thm COMP_ENSURES_thm1 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q (APPEND FPr GPr) <=> ENSURES p q FPr ∧ UNLESS p q GPr ∨ ENSURES p q GPr ∧ UNLESS p q FPr
  #|thm COMP_ENSURES_cor0 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q FPr ∧ UNLESS p q GPr ==> ENSURES p q (APPEND FPr GPr)
  #|thm COMP_ENSURES_cor1 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q GPr ∧ UNLESS p q FPr ==> ENSURES p q (APPEND FPr GPr)
  #|thm COMP_UNITY_cor0 = |- ∀ p0 p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), INVARIANT p (p0, APPEND FPr GPr) <=> INVARIANT p (p0, FPr) ∧ INVARIANT p (p0, GPr)
  #|thm COMP_UNITY_cor1 = |- ∀ p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), STABLE p (APPEND FPr GPr) <=> STABLE p FPr ∧ STABLE p GPr
  #|thm COMP_UNITY_cor2 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q FPr ∧ STABLE p GPr ==> UNLESS p q (APPEND FPr GPr)
  #|thm COMP_UNITY_cor3 = |- ∀ p0 p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), INVARIANT p (p0, FPr) ∧ STABLE p GPr ==> INVARIANT p (p0, APPEND FPr GPr)
  #|thm COMP_UNITY_cor4 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q FPr ∧ STABLE p GPr ==> ENSURES p q (APPEND FPr GPr)
  #|thm COMP_UNITY_cor5 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q (APPEND FPr GPr) ==> UNLESS p q GPr
  #|thm COMP_UNITY_cor6 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q (APPEND FPr GPr) ==> UNLESS p q FPr
  #|thm COMP_UNITY_cor7 = |- ∀ p q : 'A -> bool, ∀ st : 'A -> 'A, ∀ FPr : list('A -> 'A), UNLESS p q (CONS st FPr) ==> UNLESS p q FPr
  #|thm COMP_UNITY_cor8 = |- ∀ p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p (Not p) FPr ==> ENSURES p (Not p) (APPEND FPr GPr)
  #|thm COMP_UNITY_cor9 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), STABLE p FPr ∧ UNLESS p q GPr ==> UNLESS p q (APPEND FPr GPr)
  #|thm COMP_UNITY_cor10 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), UNLESS p q (APPEND FPr GPr) <=> UNLESS p q (APPEND GPr FPr)
  #|thm COMP_UNITY_cor11 = |- ∀ p q : 'A -> bool, ∀ FPr GPr : list('A -> 'A), ENSURES p q (APPEND FPr GPr) <=> ENSURES p q (APPEND GPr FPr)
  #|thm COMP_UNITY_cor12_lemma00 = [p : 'A -> bool, q : 'A -> bool, Pr2 : list('A -> 'A), Pr1 : list('A -> 'A)] |- (∀ p q : 'A -> bool, (ENSURES p q (APPEND Pr1 Pr2) ==> LEADSTO p q (APPEND Pr2 Pr1)) ∧ (∀ r : 'A -> bool, LEADSTO p r (APPEND Pr1 Pr2) ∧ LEADSTO p r (APPEND Pr2 Pr1) ∧ LEADSTO r q (APPEND Pr1 Pr2) ∧ LEADSTO r q (APPEND Pr2 Pr1) ==> LEADSTO p q (APPEND Pr2 Pr1)) ∧ (∀ P : ('A -> bool) -> bool, (∀ p : 'A -> bool, In p P ==> LEADSTO p q (APPEND Pr1 Pr2)) ∧ (∀ p : 'A -> bool, In p P ==> LEADSTO p q (APPEND Pr2 Pr1)) ==> LEADSTO (LUB P) q (APPEND Pr2 Pr1))) ==> LEADSTO p q (APPEND Pr1 Pr2) ==> LEADSTO p q (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor12_lemma01 = |- ∀ p' q' : 'A -> bool, ∀ Pr1 Pr2 : list('A -> 'A), ENSURES p' q' (APPEND Pr1 Pr2) ==> LEADSTO p' q' (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor12_lemma02 = |- ∀ p' q' : 'A -> bool, ∀ Pr1 Pr2 : list('A -> 'A), ∀ r : 'A -> bool, LEADSTO p' r (APPEND Pr1 Pr2) ∧ LEADSTO p' r (APPEND Pr2 Pr1) ∧ LEADSTO r q' (APPEND Pr1 Pr2) ∧ LEADSTO r q' (APPEND Pr2 Pr1) ==> LEADSTO p' q' (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor12_lemma03 = |- ∀ p' q' : 'A -> bool, ∀ Pr1 Pr2 : list('A -> 'A), ∀ P : ('A -> bool) -> bool, (∀ p'' : 'A -> bool, In p'' P ==> LEADSTO p'' q' (APPEND Pr1 Pr2)) ∧ (∀ p'' : 'A -> bool, In p'' P ==> LEADSTO p'' q' (APPEND Pr2 Pr1)) ==> LEADSTO (LUB P) q' (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor12_lemma04 = |- ∀ p q : 'A -> bool, ∀ Pr2 Pr1 : list('A -> 'A), LEADSTO p q (APPEND Pr1 Pr2) ==> LEADSTO p q (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor12 = |- ∀ p q : 'A -> bool, ∀ Pr1 Pr2 : list('A -> 'A), LEADSTO p q (APPEND Pr1 Pr2) <=> LEADSTO p q (APPEND Pr2 Pr1)
  #|thm COMP_UNITY_cor13 = |- ∀ p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), STABLE p (APPEND FPr GPr) <=> STABLE p (APPEND GPr FPr)
  #|thm COMP_UNITY_cor14 = |- ∀ p0 p : 'A -> bool, ∀ FPr GPr : list('A -> 'A), INVARIANT p (p0, APPEND FPr GPr) <=> INVARIANT p (p0, APPEND GPr FPr)

///|
fn init {
  @theory.register_interface("Unity/mk_comp_unity", theory_interface)
}
