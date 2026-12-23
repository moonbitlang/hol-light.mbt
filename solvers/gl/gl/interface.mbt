// Checked-in human-readable theory interface for GL/gl.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/gl/gl`.

///|
pub let theory_interface : String =
  #|theory "GL/gl"
  #|
  #|const GLaxiom : form -> bool
  #|const `|--` : form -> bool
  #|const ITF : prod('W -> bool, 'W -> 'W -> bool) -> bool
  #|const SUBST : (list(char) -> form) -> form -> form
  #|
  #|def GLaxiom = (λ a : form, ∀ GLaxiom' : form -> bool, (∀ a : form, (∃ p q : form, a = `-->` p (`-->` q p)) ∨ (∃ p q r : form, a = `-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r))) ∨ (∃ p : form, a = `-->` (`-->` (`-->` p False) False) p) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` p q)) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` q p)) ∨ (∃ p q : form, a = `-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q))) ∨ a = `<->` True (`-->` False False) ∨ (∃ p : form, a = `<->` (Not p) (`-->` p False)) ∨ (∃ p q : form, a = `<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False)) ∨ (∃ p q : form, a = `<->` (`||` p q) (Not (`&&` (Not p) (Not q)))) ∨ (∃ p q : form, a = `-->` (Box (`-->` p q)) (`-->` (Box p) (Box q))) ∨ (∃ p : form, a = `-->` (Box (`-->` (Box p) p)) (Box p)) ==> GLaxiom' a) ==> GLaxiom' a)
  #|def `|--` = (λ a : form, ∀ `|--'` : form -> bool, (∀ a : form, GLaxiom a ∨ (∃ p : form, `|--'` (`-->` p a) ∧ `|--'` p) ∨ (∃ p : form, a = Box p ∧ `|--'` p) ==> `|--'` a) ==> `|--'` a)
  #|def ITF['W] = (λ _v1 : prod('W -> bool, 'W -> 'W -> bool), ¬(FST _v1 = EMPTY['W]) ∧ (∀ x y : 'W, SND _v1 x y ==> IN x (FST _v1) ∧ IN y (FST _v1)) ∧ FINITE (FST _v1) ∧ (∀ x : 'W, IN x (FST _v1) ==> ¬SND _v1 x x) ∧ (∀ x y z : 'W, IN x (FST _v1) ∧ IN y (FST _v1) ∧ IN z (FST _v1) ∧ SND _v1 x y ∧ SND _v1 y z ==> SND _v1 x z))
  #|def SUBST = `@` (λ SUBST : prod(num, prod(num, prod(num, prod(num, num)))) -> (list(char) -> form) -> form -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ f : list(char) -> form, SUBST _v1 f True = True) ∧ (∀ f : list(char) -> form, SUBST _v1 f False = False) ∧ (∀ f : list(char) -> form, ∀ a : list(char), SUBST _v1 f (Atom a) = f a) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST _v1 f (Not p) = Not (SUBST _v1 f p)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`&&` p q) = `&&` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`||` p q) = `||` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`-->` p q) = `-->` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`<->` p q) = `<->` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST _v1 f (Box p) = Box (SUBST _v1 f p))) (83, 85, 66, 83, 84)
  #|
  #|thm GLaxiom_RULES = |- (∀ p q : form, GLaxiom (`-->` p (`-->` q p))) ∧ (∀ p q r : form, GLaxiom (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))) ∧ (∀ p : form, GLaxiom (`-->` (`-->` (`-->` p False) False) p)) ∧ (∀ p q : form, GLaxiom (`-->` (`<->` p q) (`-->` p q))) ∧ (∀ p q : form, GLaxiom (`-->` (`<->` p q) (`-->` q p))) ∧ (∀ p q : form, GLaxiom (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))) ∧ GLaxiom (`<->` True (`-->` False False)) ∧ (∀ p : form, GLaxiom (`<->` (Not p) (`-->` p False))) ∧ (∀ p q : form, GLaxiom (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))) ∧ (∀ p q : form, GLaxiom (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))) ∧ (∀ p q : form, GLaxiom (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))) ∧ (∀ p : form, GLaxiom (`-->` (Box (`-->` (Box p) p)) (Box p)))
  #|thm GLaxiom_INDUCT = |- ∀ GLaxiom' : form -> bool, (∀ p q : form, GLaxiom' (`-->` p (`-->` q p))) ∧ (∀ p q r : form, GLaxiom' (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))) ∧ (∀ p : form, GLaxiom' (`-->` (`-->` (`-->` p False) False) p)) ∧ (∀ p q : form, GLaxiom' (`-->` (`<->` p q) (`-->` p q))) ∧ (∀ p q : form, GLaxiom' (`-->` (`<->` p q) (`-->` q p))) ∧ (∀ p q : form, GLaxiom' (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))) ∧ GLaxiom' (`<->` True (`-->` False False)) ∧ (∀ p : form, GLaxiom' (`<->` (Not p) (`-->` p False))) ∧ (∀ p q : form, GLaxiom' (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))) ∧ (∀ p q : form, GLaxiom' (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))) ∧ (∀ p q : form, GLaxiom' (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))) ∧ (∀ p : form, GLaxiom' (`-->` (Box (`-->` (Box p) p)) (Box p))) ==> (∀ a : form, GLaxiom a ==> GLaxiom' a)
  #|thm GLaxiom_CASES = |- ∀ a : form, GLaxiom a <=> (∃ p q : form, a = `-->` p (`-->` q p)) ∨ (∃ p q r : form, a = `-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r))) ∨ (∃ p : form, a = `-->` (`-->` (`-->` p False) False) p) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` p q)) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` q p)) ∨ (∃ p q : form, a = `-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q))) ∨ a = `<->` True (`-->` False False) ∨ (∃ p : form, a = `<->` (Not p) (`-->` p False)) ∨ (∃ p q : form, a = `<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False)) ∨ (∃ p q : form, a = `<->` (`||` p q) (Not (`&&` (Not p) (Not q)))) ∨ (∃ p q : form, a = `-->` (Box (`-->` p q)) (`-->` (Box p) (Box q))) ∨ (∃ p : form, a = `-->` (Box (`-->` (Box p) p)) (Box p))
  #|thm GLproves_RULES = |- (∀ p : form, GLaxiom p ==> `|--` p) ∧ (∀ p q : form, `|--` (`-->` p q) ∧ `|--` p ==> `|--` q) ∧ (∀ p : form, `|--` p ==> `|--` (Box p))
  #|thm GLproves_INDUCT = |- ∀ `|--'` : form -> bool, (∀ p : form, GLaxiom p ==> `|--'` p) ∧ (∀ p q : form, `|--'` (`-->` p q) ∧ `|--'` p ==> `|--'` q) ∧ (∀ p : form, `|--'` p ==> `|--'` (Box p)) ==> (∀ a : form, `|--` a ==> `|--'` a)
  #|thm GLproves_CASES = |- ∀ a : form, `|--` a <=> GLaxiom a ∨ (∃ p : form, `|--` (`-->` p a) ∧ `|--` p) ∨ (∃ p : form, a = Box p ∧ `|--` p)
  #|thm GL_axiom_addimp = |- ∀ p q : form, `|--` (`-->` p (`-->` q p))
  #|thm GL_axiom_distribimp = |- ∀ p q r : form, `|--` (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))
  #|thm GL_axiom_doubleneg = |- ∀ p : form, `|--` (`-->` (`-->` (`-->` p False) False) p)
  #|thm GL_axiom_iffimp1 = |- ∀ p q : form, `|--` (`-->` (`<->` p q) (`-->` p q))
  #|thm GL_axiom_iffimp2 = |- ∀ p q : form, `|--` (`-->` (`<->` p q) (`-->` q p))
  #|thm GL_axiom_impiff = |- ∀ p q : form, `|--` (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))
  #|thm GL_axiom_true = |- `|--` (`<->` True (`-->` False False))
  #|thm GL_axiom_not = |- ∀ p : form, `|--` (`<->` (Not p) (`-->` p False))
  #|thm GL_axiom_and = |- ∀ p q : form, `|--` (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))
  #|thm GL_axiom_or = |- ∀ p q : form, `|--` (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))
  #|thm GL_axiom_boximp = |- ∀ p q : form, `|--` (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))
  #|thm GL_axiom_lob = |- ∀ p : form, `|--` (`-->` (Box (`-->` (Box p) p)) (Box p))
  #|thm GL_modusponens = [q : form] |- ∀ p : form, `|--` (`-->` p q) ∧ `|--` p ==> `|--` q
  #|thm GL_necessitation = |- ∀ p : form, `|--` p ==> `|--` (Box p)
  #|thm LOB_IMP_TRANSNT = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ x y : 'W, R x y ==> IN x W ∧ IN y W) ∧ (∀ p : form, holds_in (W, R) (`-->` (Box (`-->` (Box p) p)) (Box p))) ==> (∀ x y z : 'W, IN x W ∧ IN y W ∧ IN z W ∧ R x y ∧ R y z ==> R x z) ∧ WF (λ x y : 'W, R y x)
  #|thm TRANSNT_IMP_LOB = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ x y : 'W, R x y ==> IN x W ∧ IN y W) ∧ (∀ x y z : 'W, IN x W ∧ IN y W ∧ IN z W ∧ R x y ∧ R y z ==> R x z) ∧ WF (λ x y : 'W, R y x) ==> (∀ p : form, holds_in (W, R) (`-->` (Box (`-->` (Box p) p)) (Box p)))
  #|thm TRANSNT_EQ_LOB = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, (∀ x y : 'W, R x y ==> IN x W ∧ IN y W) ==> ((∀ x y z : 'W, IN x W ∧ IN y W ∧ IN z W ∧ R x y ∧ R y z ==> R x z) ∧ WF (λ x y : 'W, R y x) <=> (∀ p : form, holds_in (W, R) (`-->` (Box (`-->` (Box p) p)) (Box p))))
  #|thm GLAXIOMS_TRANSNT_VALID = |- ∀ p : form, GLaxiom p ==> `|=` TRANSNT['W] p
  #|thm GL_TRANSNT_VALID = |- ∀ p : form, `|--` p ==> `|=` TRANSNT['W] p
  #|thm ITF = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, ITF (W, R) <=> ¬(W = EMPTY['W]) ∧ (∀ x y : 'W, R x y ==> IN x W ∧ IN y W) ∧ FINITE W ∧ (∀ x : 'W, IN x W ==> ¬R x x) ∧ (∀ x y z : 'W, IN x W ∧ IN y W ∧ IN z W ∧ R x y ∧ R y z ==> R x z)
  #|thm ITF_NT = |- ∀ W : 'W -> bool, ∀ R : 'W -> 'W -> bool, ITF (W, R) ==> TRANSNT (W, R)
  #|thm GL_ITF_VALID = |- ∀ p : form, `|--` p ==> `|=` ITF['W] p
  #|thm GL_consistent = |- ¬`|--` False
  #|thm GL_iff_imp1 = |- ∀ p q : form, `|--` (`<->` p q) ==> `|--` (`-->` p q)
  #|thm GL_iff_imp2 = |- ∀ p q : form, `|--` (`<->` p q) ==> `|--` (`-->` q p)
  #|thm GL_imp_antisym = |- ∀ p q : form, `|--` (`-->` p q) ∧ `|--` (`-->` q p) ==> `|--` (`<->` p q)
  #|thm GL_add_assum = |- ∀ p q : form, `|--` q ==> `|--` (`-->` p q)
  #|thm GL_imp_refl_th = |- ∀ p : form, `|--` (`-->` p p)
  #|thm GL_imp_add_assum = |- ∀ p q r : form, `|--` (`-->` q r) ==> `|--` (`-->` (`-->` p q) (`-->` p r))
  #|thm GL_imp_unduplicate = |- ∀ p q : form, `|--` (`-->` p (`-->` p q)) ==> `|--` (`-->` p q)
  #|thm GL_imp_trans = [r : form] |- ∀ p q : form, `|--` (`-->` p q) ∧ `|--` (`-->` q r) ==> `|--` (`-->` p r)
  #|thm GL_imp_swap = |- ∀ p q r : form, `|--` (`-->` p (`-->` q r)) ==> `|--` (`-->` q (`-->` p r))
  #|thm GL_imp_trans_chain_2 = |- ∀ p q1 q2 r : form, `|--` (`-->` p q1) ∧ `|--` (`-->` p q2) ∧ `|--` (`-->` q1 (`-->` q2 r)) ==> `|--` (`-->` p r)
  #|thm GL_imp_trans_th = |- ∀ p q r : form, `|--` (`-->` (`-->` q r) (`-->` (`-->` p q) (`-->` p r)))
  #|thm GLimp_add_concl = |- ∀ p q r : form, `|--` (`-->` p q) ==> `|--` (`-->` (`-->` q r) (`-->` p r))
  #|thm GL_imp_trans2 = |- ∀ p q r s : form, `|--` (`-->` p (`-->` q r)) ∧ `|--` (`-->` r s) ==> `|--` (`-->` p (`-->` q s))
  #|thm GL_imp_swap_th = |- ∀ p q r : form, `|--` (`-->` (`-->` p (`-->` q r)) (`-->` q (`-->` p r)))
  #|thm GL_contrapos = |- ∀ p q : form, `|--` (`-->` p q) ==> `|--` (`-->` (Not q) (Not p))
  #|thm GL_imp_truefalse_th = |- ∀ p q : form, `|--` (`-->` (`-->` q False) (`-->` p (`-->` (`-->` p q) False)))
  #|thm GL_imp_insert = |- ∀ p q r : form, `|--` (`-->` p r) ==> `|--` (`-->` p (`-->` q r))
  #|thm `GL_imp_mono_th#v1` = [p : form, q : form, p' : form, q' : form] |- `|--` (`-->` (`-->` p' p) (`-->` (`-->` q q') (`-->` (`-->` p q) (`-->` p' q'))))
  #|thm GL_ex_falso_th = |- ∀ p : form, `|--` (`-->` False p)
  #|thm GL_ex_falso = |- ∀ p : form, `|--` False ==> `|--` p
  #|thm GL_imp_contr_th = |- ∀ p q : form, `|--` (`-->` (`-->` p False) (`-->` p q))
  #|thm GL_contrad = |- ∀ p : form, `|--` (`-->` (`-->` p False) p) ==> `|--` p
  #|thm GL_bool_cases = |- ∀ p q : form, `|--` (`-->` p q) ∧ `|--` (`-->` (`-->` p False) q) ==> `|--` q
  #|thm GL_imp_false_rule = |- ∀ p q r : form, `|--` (`-->` (`-->` q False) (`-->` p r)) ==> `|--` (`-->` (`-->` (`-->` p q) False) r)
  #|thm GL_imp_true_rule = |- ∀ p q r : form, `|--` (`-->` (`-->` p False) r) ∧ `|--` (`-->` q r) ==> `|--` (`-->` (`-->` p q) r)
  #|thm GL_truth_th = |- `|--` True
  #|thm GL_and_left_th = |- ∀ p q : form, `|--` (`-->` (`&&` p q) p)
  #|thm GL_and_right_th = |- ∀ p q : form, `|--` (`-->` (`&&` p q) q)
  #|thm GL_and_pair_th = |- ∀ p q : form, `|--` (`-->` p (`-->` q (`&&` p q)))
  #|thm GL_and = |- ∀ p q : form, `|--` (`&&` p q) <=> `|--` p ∧ `|--` q
  #|thm GL_and_elim = |- ∀ p q r : form, `|--` (`-->` r (`&&` p q)) ==> `|--` (`-->` r q) ∧ `|--` (`-->` r p)
  #|thm GL_shunt = |- ∀ p q r : form, `|--` (`-->` (`&&` p q) r) ==> `|--` (`-->` p (`-->` q r))
  #|thm GL_ante_conj = |- ∀ p q r : form, `|--` (`-->` p (`-->` q r)) ==> `|--` (`-->` (`&&` p q) r)
  #|thm GL_modusponens_th = |- ∀ p q : form, `|--` (`-->` (`&&` (`-->` p q) p) q)
  #|thm GL_not_not_false_th = |- ∀ p : form, `|--` (`<->` (`-->` (`-->` p False) False) p)
  #|thm GL_iff_sym = |- ∀ p q : form, `|--` (`<->` p q) <=> `|--` (`<->` q p)
  #|thm GL_iff_trans = |- ∀ p q r : form, `|--` (`<->` p q) ∧ `|--` (`<->` q r) ==> `|--` (`<->` p r)
  #|thm GL_not_not_th = |- ∀ p : form, `|--` (`<->` (Not (Not p)) p)
  #|thm GL_contrapos_eq = |- ∀ p q : form, `|--` (`-->` (Not p) (Not q)) <=> `|--` (`-->` q p)
  #|thm GL_or_left_th = |- ∀ p q : form, `|--` (`-->` q (`||` p q))
  #|thm GL_or_right_th = |- ∀ p q : form, `|--` (`-->` p (`||` p q))
  #|thm GL_ante_disj = |- ∀ p q r : form, `|--` (`-->` p r) ∧ `|--` (`-->` q r) ==> `|--` (`-->` (`||` p q) r)
  #|thm GL_iff_def_th = |- ∀ p q : form, `|--` (`<->` (`<->` p q) (`&&` (`-->` p q) (`-->` q p)))
  #|thm GL_iff_refl_th = |- ∀ p : form, `|--` (`<->` p p)
  #|thm GL_imp_box = |- ∀ p q : form, `|--` (`-->` p q) ==> `|--` (`-->` (Box p) (Box q))
  #|thm GL_box_moduspones = |- ∀ p q : form, `|--` (`-->` p q) ∧ `|--` (Box p) ==> `|--` (Box q)
  #|thm GL_box_and = |- ∀ p q : form, `|--` (Box (`&&` p q)) ==> `|--` (`&&` (Box p) (Box q))
  #|thm GL_box_and_inv = |- ∀ p q : form, `|--` (`&&` (Box p) (Box q)) ==> `|--` (Box (`&&` p q))
  #|thm GL_and_comm = |- ∀ p q : form, `|--` (`&&` p q) <=> `|--` (`&&` q p)
  #|thm GL_and_assoc = |- ∀ p q r : form, `|--` (`&&` (`&&` p q) r) <=> `|--` (`&&` p (`&&` q r))
  #|thm GL_disj_imp = |- ∀ p q r : form, `|--` (`-->` (`||` p q) r) <=> `|--` (`-->` p r) ∧ `|--` (`-->` q r)
  #|thm GL_or_elim = |- ∀ p q r : form, `|--` (`||` p q) ∧ `|--` (`-->` p r) ∧ `|--` (`-->` q r) ==> `|--` r
  #|thm GL_or_comm = |- ∀ p q : form, `|--` (`||` p q) <=> `|--` (`||` q p)
  #|thm GL_or_assoc = |- ∀ p q r : form, `|--` (`||` (`||` p q) r) <=> `|--` (`||` p (`||` q r))
  #|thm GL_or_intror = |- ∀ p q : form, `|--` q ==> `|--` (`||` p q)
  #|thm GL_or_introl = |- ∀ p q : form, `|--` p ==> `|--` (`||` p q)
  #|thm GL_or_transl = |- ∀ p q r : form, `|--` (`-->` p q) ==> `|--` (`-->` p (`||` q r))
  #|thm GL_or_transr = |- ∀ p q r : form, `|--` (`-->` p r) ==> `|--` (`-->` p (`||` q r))
  #|thm GL_frege = |- ∀ p q r : form, `|--` (`-->` p (`-->` q r)) ∧ `|--` (`-->` p q) ==> `|--` (`-->` p r)
  #|thm GL_and_intro = |- ∀ p q r : form, `|--` (`-->` p q) ∧ `|--` (`-->` p r) ==> `|--` (`-->` p (`&&` q r))
  #|thm GL_not_def = |- ∀ p : form, `|--` (Not p) <=> `|--` (`-->` p False)
  #|thm GL_NC = |- ∀ p : form, `|--` (`&&` p (Not p)) <=> `|--` False
  #|thm GL_nc_th = |- ∀ p : form, `|--` (`-->` (`&&` p (Not p)) False)
  #|thm GL_imp_clauses = |- (∀ p : form, `|--` (`-->` p True)) ∧ (∀ p : form, `|--` (`-->` p False) <=> `|--` (Not p)) ∧ (∀ p : form, `|--` (`-->` True p) <=> `|--` p) ∧ (∀ p : form, `|--` (`-->` False p))
  #|thm GL_and_left_true_th = |- ∀ p : form, `|--` (`<->` (`&&` True p) p)
  #|thm GL_or_and_distr = |- ∀ p q r : form, `|--` (`&&` (`||` p q) r) ==> `|--` (`||` (`&&` p r) (`&&` q r))
  #|thm GL_and_or_distr = |- ∀ p q r : form, `|--` (`||` (`&&` p q) r) ==> `|--` (`&&` (`||` p r) (`||` q r))
  #|thm GL_or_and_distr_inv = |- ∀ p q r : form, `|--` (`||` (`&&` p r) (`&&` q r)) ==> `|--` (`&&` (`||` p q) r)
  #|thm GL_or_and_distr_equiv = |- ∀ p q r : form, `|--` (`&&` (`||` p q) r) <=> `|--` (`||` (`&&` p r) (`&&` q r))
  #|thm GL_and_or_distr_inv_prelim = |- ∀ p q r : form, `|--` (`&&` (`||` p r) (`||` q r)) ==> `|--` (`-->` q (`||` (`&&` p q) r))
  #|thm GL_and_or_distr_inv = |- ∀ p q r : form, `|--` (`&&` (`||` p r) (`||` q r)) ==> `|--` (`||` (`&&` p q) r)
  #|thm GL_and_or_distr_equiv = |- ∀ p q r : form, `|--` (`||` (`&&` p q) r) <=> `|--` (`&&` (`||` p r) (`||` q r))
  #|thm GL_DOUBLENEG_CL = |- ∀ p : form, `|--` (Not (Not p)) ==> `|--` p
  #|thm GL_DOUBLENEG = |- ∀ p : form, `|--` p ==> `|--` (Not (Not p))
  #|thm GL_and_eq_or = |- ∀ p q : form, `|--` (`||` p q) <=> `|--` (Not (`&&` (Not p) (Not q)))
  #|thm GL_tnd_th = |- ∀ p : form, `|--` (`||` p (Not p))
  #|thm GL_iff_mp = |- ∀ p q : form, `|--` (`<->` p q) ∧ `|--` p ==> `|--` q
  #|thm GL_and_subst = |- ∀ p p' q q' : form, `|--` (`<->` p p') ∧ `|--` (`<->` q q') ==> (`|--` (`&&` p q) <=> `|--` (`&&` p' q'))
  #|thm GL_imp_mono_th = |- ∀ p p' q q' : form, `|--` (`-->` (`&&` (`-->` p' p) (`-->` q q')) (`-->` (`-->` p q) (`-->` p' q')))
  #|thm GL_imp_mono = |- ∀ p p' q q' : form, `|--` (`-->` p' p) ∧ `|--` (`-->` q q') ==> `|--` (`-->` (`-->` p q) (`-->` p' q'))
  #|thm GL_iff = |- ∀ p q : form, `|--` (`<->` p q) ==> (`|--` p <=> `|--` q)
  #|thm GL_iff_def = |- ∀ p q : form, `|--` (`<->` p q) <=> `|--` (`-->` p q) ∧ `|--` (`-->` q p)
  #|thm GL_not_subst = |- ∀ p q : form, `|--` (`<->` p q) ==> `|--` (`<->` (Not p) (Not q))
  #|thm GL_and_rigth_true_th = |- ∀ p : form, `|--` (`<->` (`&&` p True) p)
  #|thm GL_and_comm_th = |- ∀ p q : form, `|--` (`<->` (`&&` p q) (`&&` q p))
  #|thm GL_and_assoc_th = |- ∀ p q r : form, `|--` (`<->` (`&&` (`&&` p q) r) (`&&` p (`&&` q r)))
  #|thm GL_and_subst_th = |- ∀ p p' q q' : form, `|--` (`<->` p p') ∧ `|--` (`<->` q q') ==> `|--` (`<->` (`&&` p q) (`&&` p' q'))
  #|thm GL_imp_subst = |- ∀ p p' q q' : form, `|--` (`<->` p p') ∧ `|--` (`<->` q q') ==> `|--` (`<->` (`-->` p q) (`-->` p' q'))
  #|thm GL_de_morgan_and_th = |- ∀ p q : form, `|--` (`<->` (Not (`&&` p q)) (`||` (Not p) (Not q)))
  #|thm `GL_iff_sym_th#v1` = |- ∀ p q : form, `|--` (`<->` (`<->` p q) (`<->` q p))
  #|thm GL_iff_true_th = |- (∀ p : form, `|--` (`<->` (`<->` p True) p)) ∧ (∀ p : form, `|--` (`<->` (`<->` True p) p))
  #|thm GL_or_subst_th = |- ∀ p p' q q' : form, `|--` (`<->` p p') ∧ `|--` (`<->` q q') ==> `|--` (`<->` (`||` p q) (`||` p' q'))
  #|thm GL_or_subst_right = |- ∀ p q1 q2 : form, `|--` (`<->` q1 q2) ==> `|--` (`<->` (`||` p q1) (`||` p q2))
  #|thm GL_or_rid_th = |- ∀ p : form, `|--` (`<->` (`||` p False) p)
  #|thm GL_or_lid_th = |- ∀ p : form, `|--` (`<->` (`||` False p) p)
  #|thm GL_or_assoc_left_th = |- ∀ p q r : form, `|--` (`-->` (`||` p (`||` q r)) (`||` (`||` p q) r))
  #|thm GL_or_assoc_right_th = |- ∀ p q r : form, `|--` (`-->` (`||` (`||` p q) r) (`||` p (`||` q r)))
  #|thm GL_or_assoc_th = |- ∀ p q r : form, `|--` (`<->` (`||` p (`||` q r)) (`||` (`||` p q) r))
  #|thm GL_and_or_ldistrib_th = |- ∀ p q r : form, `|--` (`<->` (`&&` p (`||` q r)) (`||` (`&&` p q) (`&&` p r)))
  #|thm GL_not_true_th = |- `|--` (`<->` (Not True) False)
  #|thm GL_and_subst_right_th = |- ∀ p q1 q2 : form, `|--` (`-->` (`<->` q1 q2) (`<->` (`&&` p q1) (`&&` p q2)))
  #|thm GL_and_subst_left_th = |- ∀ p1 p2 q : form, `|--` (`-->` (`<->` p1 p2) (`<->` (`&&` p1 q) (`&&` p2 q)))
  #|thm GL_contrapos_th = |- ∀ p q : form, `|--` (`-->` (`-->` p q) (`-->` (Not q) (Not p)))
  #|thm GL_contrapos_eq_th = |- ∀ p q : form, `|--` (`<->` (`-->` p q) (`-->` (Not q) (Not p)))
  #|thm GL_iff_sym_th = |- ∀ p q : form, `|--` (`-->` (`<->` p q) (`<->` q p))
  #|thm GL_de_morgan_or_th = |- ∀ p q : form, `|--` (`<->` (Not (`||` p q)) (`&&` (Not p) (Not q)))
  #|thm GL_crysippus_th = |- ∀ p q : form, `|--` (`<->` (Not (`-->` p q)) (`&&` p (Not q)))
  #|thm SUBST = |- (∀ f : list(char) -> form, SUBST f True = True) ∧ (∀ f : list(char) -> form, SUBST f False = False) ∧ (∀ f : list(char) -> form, ∀ a : list(char), SUBST f (Atom a) = f a) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST f (Not p) = Not (SUBST f p)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`&&` p q) = `&&` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`||` p q) = `||` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`-->` p q) = `-->` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`<->` p q) = `<->` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST f (Box p) = Box (SUBST f p))
  #|thm SUBST_IMP = |- ∀ f : list(char) -> form, ∀ p : form, `|--` p ==> `|--` (SUBST f p)
  #|thm SUBSTITUTION_LEMMA = |- ∀ f : list(char) -> form, ∀ p q : form, `|--` (`<->` p q) ==> `|--` (`<->` (SUBST f p) (SUBST f q))
  #|thm GL_iff_subst = |- ∀ p p' q q' : form, `|--` (`<->` p p') ∧ `|--` (`<->` q q') ==> `|--` (`<->` (`<->` p q) (`<->` p' q'))
  #|thm GL_box_iff_th = |- ∀ p q : form, `|--` (`-->` (Box (`<->` p q)) (`<->` (Box p) (Box q)))
  #|thm GL_box_iff = |- ∀ p q : form, `|--` (Box (`<->` p q)) ==> `|--` (`<->` (Box p) (Box q))
  #|thm GL_box_subst = |- ∀ p q : form, `|--` (`<->` p q) ==> `|--` (`<->` (Box p) (Box q))
  #|thm SUBST_IFF = |- ∀ f g : list(char) -> form, ∀ p : form, (∀ a : list(char), `|--` (`<->` (f a) (g a))) ==> `|--` (`<->` (SUBST f p) (SUBST g p))
  #|thm GL_box_and_th = |- ∀ p q : form, `|--` (`-->` (Box (`&&` p q)) (`&&` (Box p) (Box q)))
  #|thm GL_box_and_inv_th = |- ∀ p q : form, `|--` (`-->` (`&&` (Box p) (Box q)) (Box (`&&` p q)))
  #|thm GL_schema_4 = |- ∀ p : form, `|--` (`-->` (Box p) (Box (Box p)))
  #|thm GL_dot_box = |- ∀ p : form, `|--` (`-->` (Box p) (`&&` (Box p) (Box (Box p))))
  #|
  #|state pair_def ITF
  #|state pair_def (|- SUBST = `@` (λ SUBST : prod(num, prod(num, prod(num, prod(num, num)))) -> (list(char) -> form) -> form -> form, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ f : list(char) -> form, SUBST _v1 f True = True) ∧ (∀ f : list(char) -> form, SUBST _v1 f False = False) ∧ (∀ f : list(char) -> form, ∀ a : list(char), SUBST _v1 f (Atom a) = f a) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST _v1 f (Not p) = Not (SUBST _v1 f p)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`&&` p q) = `&&` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`||` p q) = `||` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`-->` p q) = `-->` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST _v1 f (`<->` p q) = `<->` (SUBST _v1 f p) (SUBST _v1 f q)) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST _v1 f (Box p) = Box (SUBST _v1 f p))) (83, 85, 66, 83, 84))
  #|state spec ["SUBST"] (|- ∃ SUBST : (list(char) -> form) -> form -> form, (∀ f : list(char) -> form, SUBST f True = True) ∧ (∀ f : list(char) -> form, SUBST f False = False) ∧ (∀ f : list(char) -> form, ∀ a : list(char), SUBST f (Atom a) = f a) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST f (Not p) = Not (SUBST f p)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`&&` p q) = `&&` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`||` p q) = `||` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`-->` p q) = `-->` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p q : form, SUBST f (`<->` p q) = `<->` (SUBST f p) (SUBST f q)) ∧ (∀ f : list(char) -> form, ∀ p : form, SUBST f (Box p) = Box (SUBST f p))) => SUBST
  #|state ind_def GLaxiom_RULES GLaxiom_INDUCT GLaxiom_CASES
  #|state ind_def GLproves_RULES GLproves_INDUCT GLproves_CASES

///|
fn init {
  @theory.register_interface("GL/gl", theory_interface)
}
