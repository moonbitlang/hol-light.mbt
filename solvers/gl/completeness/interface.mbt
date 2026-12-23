// Checked-in human-readable theory interface for GL/completeness.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/gl/completeness`.

///|
pub let theory_interface : String =
  #|theory "GL/completeness"
  #|
  #|const CONJLIST : list(form) -> form
  #|const CONSISTENT : list(form) -> bool
  #|const MAXIMAL_CONSISTENT : form -> list(form) -> bool
  #|const SUBSENTENCE : form -> form -> bool
  #|const GL_STANDARD_FRAME : form -> prod(list(form) -> bool, list(form) -> list(form) -> bool) -> bool
  #|const GL_STANDARD_MODEL : form -> prod(list(form) -> bool, list(form) -> list(form) -> bool) -> (list(char) -> list(form) -> bool) -> bool
  #|const GL_STANDARD_REL : form -> list(form) -> list(form) -> bool
  #|const GL_STDWORLDS : form -> (form -> bool) -> bool
  #|const GL_STDREL : form -> (form -> bool) -> (form -> bool) -> bool
  #|
  #|def CONJLIST = `@` (λ CONJLIST : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(form) -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), CONJLIST _v1 NIL[form] = True ∧ (∀ p : form, ∀ X : list(form), CONJLIST _v1 (CONS p X) = COND (X = NIL[form]) p (`&&` p (CONJLIST _v1 X)))) (67, 79, 78, 74, 76, 73, 83, 84)
  #|def CONSISTENT = (λ _v1 : list(form), ¬`|--` (Not (CONJLIST _v1)))
  #|def MAXIMAL_CONSISTENT = (λ _v1 : form, λ _v2 : list(form), CONSISTENT _v2 ∧ NOREPETITION _v2 ∧ (∀ q : form, SUBFORMULA q _v1 ==> MEM q _v2 ∨ MEM (Not q) _v2))
  #|def SUBSENTENCE = (λ a0 a1 : form, ∀ SUBSENTENCE' : form -> form -> bool, (∀ a0 a1 : form, SUBFORMULA a0 a1 ∨ (∃ p : form, a0 = Not p ∧ SUBFORMULA p a1) ==> SUBSENTENCE' a0 a1) ==> SUBSENTENCE' a0 a1)
  #|def GL_STANDARD_FRAME = (λ _v1 : form, λ _v2 : prod(list(form) -> bool, list(form) -> list(form) -> bool), FST _v2 = GSPEC (λ `GEN%PVAR%1` : list(form), ∃ w : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT _v1 w ∧ (∀ q : form, MEM q w ==> SUBSENTENCE q _v1)) w) ∧ ITF (FST _v2, SND _v2) ∧ (∀ q : form, ∀ w : list(form), SUBFORMULA (Box q) _v1 ∧ IN w (FST _v2) ==> (MEM (Box q) w <=> (∀ x : list(form), SND _v2 w x ==> MEM q x))))
  #|def GL_STANDARD_MODEL = (λ _v1 : form, λ _v2 : prod(list(form) -> bool, list(form) -> list(form) -> bool), λ _v3 : list(char) -> list(form) -> bool, GL_STANDARD_FRAME _v1 (FST _v2, SND _v2) ∧ (∀ a : list(char), ∀ w : list(form), IN w (FST _v2) ==> (_v3 a w <=> MEM (Atom a) w ∧ SUBFORMULA (Atom a) _v1)))
  #|def GL_STANDARD_REL = (λ _v1 : form, λ _v2 _v3 : list(form), MAXIMAL_CONSISTENT _v1 _v2 ∧ (∀ q : form, MEM q _v2 ==> SUBSENTENCE q _v1) ∧ MAXIMAL_CONSISTENT _v1 _v3 ∧ (∀ q : form, MEM q _v3 ==> SUBSENTENCE q _v1) ∧ (∀ B : form, MEM (Box B) _v2 ==> MEM (Box B) _v3 ∧ MEM B _v3) ∧ (∃ E : form, MEM (Box E) _v3 ∧ MEM (Not (Box E)) _v2))
  #|def GL_STDWORLDS = (λ p : form, λ a : form -> bool, ∀ GL_STDWORLDS' : (form -> bool) -> bool, (∀ a : form -> bool, (∃ M : list(form), a = set_of_list M ∧ MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)) ==> GL_STDWORLDS' a) ==> GL_STDWORLDS' a)
  #|def GL_STDREL = (λ p : form, λ a0 a1 : form -> bool, ∀ GL_STDREL' : (form -> bool) -> (form -> bool) -> bool, (∀ a0 a1 : form -> bool, (∃ w1 w2 : list(form), a0 = set_of_list w1 ∧ a1 = set_of_list w2 ∧ GL_STANDARD_REL p w1 w2) ==> GL_STDREL' a0 a1) ==> GL_STDREL' a0 a1)
  #|
  #|thm CONJLIST = |- CONJLIST NIL[form] = True ∧ (∀ p : form, ∀ X : list(form), CONJLIST (CONS p X) = COND (X = NIL[form]) p (`&&` p (CONJLIST X)))
  #|thm CONJLIST_IMP_MEM = |- ∀ p : form, ∀ X : list(form), MEM p X ==> `|--` (`-->` (CONJLIST X) p)
  #|thm CONJLIST_MONO = |- ∀ X Y : list(form), (∀ p : form, MEM p Y ==> MEM p X) ==> `|--` (`-->` (CONJLIST X) (CONJLIST Y))
  #|thm CONJLIST_CONS = |- ∀ p : form, ∀ X : list(form), `|--` (`<->` (CONJLIST (CONS p X)) (`&&` p (CONJLIST X)))
  #|thm CONJLIST_IMP_HEAD = |- ∀ p : form, ∀ X : list(form), `|--` (`-->` (CONJLIST (CONS p X)) p)
  #|thm CONJLIST_IMP_TAIL = |- ∀ p : form, ∀ X : list(form), `|--` (`-->` (CONJLIST (CONS p X)) (CONJLIST X))
  #|thm HEAD_TAIL_IMP_CONJLIST = |- ∀ p h : form, ∀ t : list(form), `|--` (`-->` p h) ∧ `|--` (`-->` p (CONJLIST t)) ==> `|--` (`-->` p (CONJLIST (CONS h t)))
  #|thm IMP_CONJLIST = |- ∀ p : form, ∀ X : list(form), `|--` (`-->` p (CONJLIST X)) <=> (∀ q : form, MEM q X ==> `|--` (`-->` p q))
  #|thm CONJLIST_IMP_SUBLIST = |- ∀ X Y : list(form), SUBLIST Y X ==> `|--` (`-->` (CONJLIST X) (CONJLIST Y))
  #|thm CONJLIST_IMP = |- ∀ l m : list(form), (∀ p : form, MEM p m ==> (∃ q : form, MEM q l ∧ `|--` (`-->` q p))) ==> `|--` (`-->` (CONJLIST l) (CONJLIST m))
  #|thm CONJLIST_APPEND = |- ∀ l m : list(form), `|--` (`<->` (CONJLIST (APPEND l m)) (`&&` (CONJLIST l) (CONJLIST m)))
  #|thm FALSE_NOT_CONJLIST = |- ∀ X : list(form), MEM False X ==> `|--` (Not (CONJLIST X))
  #|thm CONJLIST_MAP_BOX = |- ∀ l : list(form), `|--` (`<->` (CONJLIST (MAP Box l)) (Box (CONJLIST l)))
  #|thm CONSISTENT = |- ∀ l : list(form), CONSISTENT l <=> ¬`|--` (Not (CONJLIST l))
  #|thm CONSISTENT_SING = |- ∀ p : form, CONSISTENT (CONS p NIL[form]) <=> ¬`|--` (Not p)
  #|thm CONSISTENT_LEMMA = |- ∀ X : list(form), ∀ p : form, MEM p X ∧ MEM (Not p) X ==> `|--` (Not (CONJLIST X))
  #|thm CONSISTENT_SUBLIST = |- ∀ X Y : list(form), CONSISTENT X ∧ SUBLIST Y X ==> CONSISTENT Y
  #|thm CONSISTENT_CONS = |- ∀ h : form, ∀ t : list(form), CONSISTENT (CONS h t) <=> ¬`|--` (`||` (Not h) (Not (CONJLIST t)))
  #|thm CONSISTENT_NC = |- ∀ X : list(form), ∀ p : form, MEM p X ∧ MEM (Not p) X ==> ¬CONSISTENT X
  #|thm CONSISTENT_EM = |- ∀ h : form, ∀ t : list(form), CONSISTENT t ==> CONSISTENT (CONS h t) ∨ CONSISTENT (CONS (Not h) t)
  #|thm FALSE_IMP_NOT_CONSISTENT = |- ∀ X : list(form), MEM False X ==> ¬CONSISTENT X
  #|thm MAXIMAL_CONSISTENT = |- ∀ p : form, ∀ X : list(form), MAXIMAL_CONSISTENT p X <=> CONSISTENT X ∧ NOREPETITION X ∧ (∀ q : form, SUBFORMULA q p ==> MEM q X ∨ MEM (Not q) X)
  #|thm MAXIMAL_CONSISTENT_LEMMA = |- ∀ p : form, ∀ X A : list(form), ∀ b : form, MAXIMAL_CONSISTENT p X ∧ (∀ q : form, MEM q A ==> MEM q X) ∧ SUBFORMULA b p ∧ `|--` (`-->` (CONJLIST A) b) ==> MEM b X
  #|thm MAXIMAL_CONSISTENT_MEM_NOT = |- ∀ X : list(form), ∀ p q : form, MAXIMAL_CONSISTENT p X ∧ SUBFORMULA q p ==> (MEM (Not q) X <=> ¬MEM q X)
  #|thm MAXIMAL_CONSISTENT_MEM_CASES = |- ∀ X : list(form), ∀ p q : form, MAXIMAL_CONSISTENT p X ∧ SUBFORMULA q p ==> MEM q X ∨ MEM (Not q) X
  #|thm MAXIMAL_CONSISTENT_SUBFORMULA_MEM_EQ_DERIVABLE = |- ∀ p : form, ∀ w : list(form), ∀ q : form, MAXIMAL_CONSISTENT p w ∧ SUBFORMULA q p ==> (MEM q w <=> `|--` (`-->` (CONJLIST w) q))
  #|thm MAXIMAL_CONSISTENT_SUBFORMULA_MEM_NEG_EQ_DERIVABLE = |- ∀ p : form, ∀ w : list(form), ∀ q : form, MAXIMAL_CONSISTENT p w ∧ SUBFORMULA q p ==> (MEM (Not q) w <=> `|--` (`-->` (CONJLIST w) (Not q)))
  #|thm SUBSENTENCE_RULES = |- (∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE p q) ∧ (∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE (Not p) q)
  #|thm SUBSENTENCE_INDUCT = |- ∀ SUBSENTENCE' : form -> form -> bool, (∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE' p q) ∧ (∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE' (Not p) q) ==> (∀ a0 a1 : form, SUBSENTENCE a0 a1 ==> SUBSENTENCE' a0 a1)
  #|thm SUBSENTENCE_CASES = |- ∀ a0 a1 : form, SUBSENTENCE a0 a1 <=> SUBFORMULA a0 a1 ∨ (∃ p : form, a0 = Not p ∧ SUBFORMULA p a1)
  #|thm GL_STANDARD_FRAME = |- ∀ p : form, ∀ W : list(form) -> bool, ∀ R : list(form) -> list(form) -> bool, GL_STANDARD_FRAME p (W, R) <=> W = GSPEC (λ `GEN%PVAR%1` : list(form), ∃ w : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT p w ∧ (∀ q : form, MEM q w ==> SUBSENTENCE q p)) w) ∧ ITF (W, R) ∧ (∀ q : form, ∀ w : list(form), SUBFORMULA (Box q) p ∧ IN w W ==> (MEM (Box q) w <=> (∀ x : list(form), R w x ==> MEM q x)))
  #|thm SUBFORMULA_IMP_SUBSENTENCE = |- ∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE p q
  #|thm SUBFORMULA_IMP_NEG_SUBSENTENCE = |- ∀ p q : form, SUBFORMULA p q ==> SUBSENTENCE (Not p) q
  #|thm GL_STANDARD_MODEL = |- ∀ R : list(form) -> list(form) -> bool, ∀ W : list(form) -> bool, ∀ V : list(char) -> list(form) -> bool, ∀ p : form, GL_STANDARD_MODEL p (W, R) V <=> GL_STANDARD_FRAME p (W, R) ∧ (∀ a : list(char), ∀ w : list(form), IN w W ==> (V a w <=> MEM (Atom a) w ∧ SUBFORMULA (Atom a) p))
  #|thm GL_truth_lemma = |- ∀ W : list(form) -> bool, ∀ R : list(form) -> list(form) -> bool, ∀ p : form, ∀ V : list(char) -> list(form) -> bool, ∀ q : form, ¬`|--` p ∧ GL_STANDARD_MODEL p (W, R) V ∧ SUBFORMULA q p ==> (∀ w : list(form), IN w W ==> (MEM q w <=> holds (W, R) V q w))
  #|thm EXTEND_MAXIMAL_CONSISTENT = |- ∀ p : form, ∀ X : list(form), CONSISTENT X ∧ (∀ q : form, MEM q X ==> SUBSENTENCE q p) ==> (∃ M : list(form), MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ∧ SUBLIST X M)
  #|thm NONEMPTY_MAXIMAL_CONSISTENT = |- ∀ p : form, ¬`|--` p ==> (∃ M : list(form), MAXIMAL_CONSISTENT p M ∧ MEM (Not p) M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p))
  #|thm GL_STANDARD_REL = |- ∀ p : form, ∀ x w : list(form), GL_STANDARD_REL p w x <=> MAXIMAL_CONSISTENT p w ∧ (∀ q : form, MEM q w ==> SUBSENTENCE q p) ∧ MAXIMAL_CONSISTENT p x ∧ (∀ q : form, MEM q x ==> SUBSENTENCE q p) ∧ (∀ B : form, MEM (Box B) w ==> MEM (Box B) x ∧ MEM B x) ∧ (∃ E : form, MEM (Box E) x ∧ MEM (Not (Box E)) w)
  #|thm ITF_MAXIMAL_CONSISTENT = |- ∀ p : form, ¬`|--` p ==> ITF (GSPEC (λ `GEN%PVAR%1` : list(form), ∃ M : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)) M), GL_STANDARD_REL p)
  #|thm ACCESSIBILITY_LEMMA = |- ∀ p : form, ∀ M w : list(form), ∀ q : form, ¬`|--` p ∧ MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ∧ MAXIMAL_CONSISTENT p w ∧ (∀ q : form, MEM q w ==> SUBSENTENCE q p) ∧ MEM (Not p) M ∧ SUBFORMULA (Box q) p ∧ (∀ x : list(form), GL_STANDARD_REL p w x ==> MEM q x) ==> MEM (Box q) w
  #|thm GL_COUNTERMODEL = |- ∀ M : list(form), ∀ p : form, ¬`|--` p ∧ MAXIMAL_CONSISTENT p M ∧ MEM (Not p) M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ==> ¬holds (GSPEC (λ `GEN%PVAR%1` : list(form), ∃ M : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)) M), GL_STANDARD_REL p) (λ a : list(char), λ w : list(form), SUBFORMULA (Atom a) p ∧ MEM (Atom a) w) p M
  #|thm GL_COUNTERMODEL_ALT = |- ∀ p : form, ¬`|--` p ==> ¬holds_in (GSPEC (λ `GEN%PVAR%1` : list(form), ∃ M : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)) M), GL_STANDARD_REL p) p
  #|thm COMPLETENESS_THEOREM = |- ∀ p : form, `|=` ITF[list(form)] p ==> `|--` p
  #|thm COMPLETENESS_THEOREM_GEN = |- ∀ p : form, INFINITE UNIV['A] ∧ `|=` ITF['A] p ==> `|--` p
  #|thm SET_OF_LIST_EQ_IMP_MEM = |- ∀ l m : list('A), ∀ x : 'A, set_of_list l = set_of_list m ∧ MEM x l ==> MEM x m
  #|thm SET_OF_LIST_EQ_CONJLIST = |- ∀ X Y : list(form), set_of_list X = set_of_list Y ==> `|--` (`-->` (CONJLIST X) (CONJLIST Y))
  #|thm SET_OF_LIST_EQ_CONJLIST_EQ = |- ∀ X Y : list(form), set_of_list X = set_of_list Y ==> `|--` (`<->` (CONJLIST X) (CONJLIST Y))
  #|thm SET_OF_LIST_EQ_CONSISTENT = |- ∀ X Y : list(form), set_of_list X = set_of_list Y ∧ CONSISTENT X ==> CONSISTENT Y
  #|thm SET_OF_LIST_EQ_MAXIMAL_CONSISTENT = |- ∀ p : form, ∀ X Y : list(form), set_of_list X = set_of_list Y ∧ NOREPETITION Y ∧ MAXIMAL_CONSISTENT p X ==> MAXIMAL_CONSISTENT p Y
  #|thm SET_OF_LIST_EQ_GL_STANDARD_REL = |- ∀ p : form, ∀ u1 u2 w1 w2 : list(form), set_of_list u1 = set_of_list w1 ∧ NOREPETITION w1 ∧ set_of_list u2 = set_of_list w2 ∧ NOREPETITION w2 ∧ GL_STANDARD_REL p u1 u2 ==> GL_STANDARD_REL p w1 w2
  #|thm GL_STDWORLDS_RULES = |- ∀ p : form, ∀ M : list(form), MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ==> IN (set_of_list M) (GL_STDWORLDS p)
  #|thm GL_STDWORLDS_INDUCT = |- ∀ p : form, ∀ GL_STDWORLDS' : (form -> bool) -> bool, (∀ M : list(form), MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ==> GL_STDWORLDS' (set_of_list M)) ==> (∀ a : form -> bool, IN a (GL_STDWORLDS p) ==> GL_STDWORLDS' a)
  #|thm GL_STDWORLDS_CASES = |- ∀ p : form, ∀ a : form -> bool, IN a (GL_STDWORLDS p) <=> (∃ M : list(form), a = set_of_list M ∧ MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p))
  #|thm GL_STDREL_RULES = |- ∀ p : form, ∀ w1 w2 : list(form), GL_STANDARD_REL p w1 w2 ==> GL_STDREL p (set_of_list w1) (set_of_list w2)
  #|thm GL_STDREL_INDUCT = |- ∀ p : form, ∀ GL_STDREL' : (form -> bool) -> (form -> bool) -> bool, (∀ w1 w2 : list(form), GL_STANDARD_REL p w1 w2 ==> GL_STDREL' (set_of_list w1) (set_of_list w2)) ==> (∀ a0 a1 : form -> bool, GL_STDREL p a0 a1 ==> GL_STDREL' a0 a1)
  #|thm GL_STDREL_CASES = |- ∀ p : form, ∀ a0 a1 : form -> bool, GL_STDREL p a0 a1 <=> (∃ w1 w2 : list(form), a0 = set_of_list w1 ∧ a1 = set_of_list w2 ∧ GL_STANDARD_REL p w1 w2)
  #|thm GL_STDREL_IMP_GL_STDWORLDS = |- ∀ p : form, ∀ w1 w2 : form -> bool, GL_STDREL p w1 w2 ==> IN w1 (GL_STDWORLDS p) ∧ IN w2 (GL_STDWORLDS p)
  #|thm BISIMIMULATION_SET_OF_LIST = |- ∀ p : form, BISIMIMULATION (GSPEC (λ `GEN%PVAR%1` : list(form), ∃ M : list(form), SETSPEC `GEN%PVAR%1` (MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)) M), GL_STANDARD_REL p, λ a : list(char), λ w : list(form), SUBFORMULA (Atom a) p ∧ MEM (Atom a) w) (GL_STDWORLDS p, GL_STDREL p, λ a : list(char), λ w : form -> bool, SUBFORMULA (Atom a) p ∧ IN (Atom a) w) (λ w1 : list(form), λ w2 : form -> bool, MAXIMAL_CONSISTENT p w1 ∧ (∀ q : form, MEM q w1 ==> SUBSENTENCE q p) ∧ IN w2 (GL_STDWORLDS p) ∧ set_of_list w1 = w2)
  #|thm GL_COUNTERMODEL_FINITE_SETS = |- ∀ p : form, ¬`|--` p ==> ¬holds_in (GL_STDWORLDS p, GL_STDREL p) p
  #|
  #|state pair_def (|- CONJLIST = `@` (λ CONJLIST : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(form) -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), CONJLIST _v1 NIL[form] = True ∧ (∀ p : form, ∀ X : list(form), CONJLIST _v1 (CONS p X) = COND (X = NIL[form]) p (`&&` p (CONJLIST _v1 X)))) (67, 79, 78, 74, 76, 73, 83, 84))
  #|state pair_def CONSISTENT
  #|state pair_def MAXIMAL_CONSISTENT
  #|state pair_def GL_STANDARD_FRAME
  #|state pair_def GL_STANDARD_MODEL
  #|state pair_def GL_STANDARD_REL
  #|state spec ["CONJLIST"] (|- ∃ CONJLIST : list(form) -> form, CONJLIST NIL[form] = True ∧ (∀ p : form, ∀ X : list(form), CONJLIST (CONS p X) = COND (X = NIL[form]) p (`&&` p (CONJLIST X)))) => CONJLIST
  #|state ind_def SUBSENTENCE_RULES SUBSENTENCE_INDUCT SUBSENTENCE_CASES
  #|state ind_def (|- ∀ p : form, ∀ M : list(form), MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ==> GL_STDWORLDS p (set_of_list M)) (|- ∀ p : form, ∀ GL_STDWORLDS' : (form -> bool) -> bool, (∀ M : list(form), MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p) ==> GL_STDWORLDS' (set_of_list M)) ==> (∀ a : form -> bool, GL_STDWORLDS p a ==> GL_STDWORLDS' a)) (|- ∀ p : form, ∀ a : form -> bool, GL_STDWORLDS p a <=> (∃ M : list(form), a = set_of_list M ∧ MAXIMAL_CONSISTENT p M ∧ (∀ q : form, MEM q M ==> SUBSENTENCE q p)))
  #|state ind_def GL_STDREL_RULES GL_STDREL_INDUCT GL_STDREL_CASES

///|
fn init {
  @theory.register_interface("GL/completeness", theory_interface)
}
