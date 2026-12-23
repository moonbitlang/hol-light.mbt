// Checked-in human-readable theory interface for GL/k4lr.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/gl/k4lr`.

///|
pub let theory_interface : String =
  #|theory "GL/k4lr"
  #|
  #|const K4LRaxiom : form -> bool
  #|const `|~` : form -> bool
  #|
  #|def K4LRaxiom = (λ a : form, ∀ K4LRaxiom' : form -> bool, (∀ a : form, (∃ p q : form, a = `-->` p (`-->` q p)) ∨ (∃ p q r : form, a = `-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r))) ∨ (∃ p : form, a = `-->` (`-->` (`-->` p False) False) p) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` p q)) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` q p)) ∨ (∃ p q : form, a = `-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q))) ∨ a = `<->` True (`-->` False False) ∨ (∃ p : form, a = `<->` (Not p) (`-->` p False)) ∨ (∃ p q : form, a = `<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False)) ∨ (∃ p q : form, a = `<->` (`||` p q) (Not (`&&` (Not p) (Not q)))) ∨ (∃ p q : form, a = `-->` (Box (`-->` p q)) (`-->` (Box p) (Box q))) ∨ (∃ p : form, a = `-->` (Box p) (Box (Box p))) ==> K4LRaxiom' a) ==> K4LRaxiom' a)
  #|def `|~` = (λ a : form, ∀ `|~'` : form -> bool, (∀ a : form, K4LRaxiom a ∨ (∃ p : form, `|~'` (`-->` p a) ∧ `|~'` p) ∨ (∃ p : form, a = Box p ∧ `|~'` p) ∨ `|~'` (`-->` (Box a) a) ==> `|~'` a) ==> `|~'` a)
  #|
  #|thm K4LRaxiom_RULES = |- (∀ p q : form, K4LRaxiom (`-->` p (`-->` q p))) ∧ (∀ p q r : form, K4LRaxiom (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))) ∧ (∀ p : form, K4LRaxiom (`-->` (`-->` (`-->` p False) False) p)) ∧ (∀ p q : form, K4LRaxiom (`-->` (`<->` p q) (`-->` p q))) ∧ (∀ p q : form, K4LRaxiom (`-->` (`<->` p q) (`-->` q p))) ∧ (∀ p q : form, K4LRaxiom (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))) ∧ K4LRaxiom (`<->` True (`-->` False False)) ∧ (∀ p : form, K4LRaxiom (`<->` (Not p) (`-->` p False))) ∧ (∀ p q : form, K4LRaxiom (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))) ∧ (∀ p q : form, K4LRaxiom (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))) ∧ (∀ p q : form, K4LRaxiom (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))) ∧ (∀ p : form, K4LRaxiom (`-->` (Box p) (Box (Box p))))
  #|thm K4LRaxiom_INDUCT = |- ∀ K4LRaxiom' : form -> bool, (∀ p q : form, K4LRaxiom' (`-->` p (`-->` q p))) ∧ (∀ p q r : form, K4LRaxiom' (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))) ∧ (∀ p : form, K4LRaxiom' (`-->` (`-->` (`-->` p False) False) p)) ∧ (∀ p q : form, K4LRaxiom' (`-->` (`<->` p q) (`-->` p q))) ∧ (∀ p q : form, K4LRaxiom' (`-->` (`<->` p q) (`-->` q p))) ∧ (∀ p q : form, K4LRaxiom' (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))) ∧ K4LRaxiom' (`<->` True (`-->` False False)) ∧ (∀ p : form, K4LRaxiom' (`<->` (Not p) (`-->` p False))) ∧ (∀ p q : form, K4LRaxiom' (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))) ∧ (∀ p q : form, K4LRaxiom' (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))) ∧ (∀ p q : form, K4LRaxiom' (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))) ∧ (∀ p : form, K4LRaxiom' (`-->` (Box p) (Box (Box p)))) ==> (∀ a : form, K4LRaxiom a ==> K4LRaxiom' a)
  #|thm K4LRaxiom_CASES = |- ∀ a : form, K4LRaxiom a <=> (∃ p q : form, a = `-->` p (`-->` q p)) ∨ (∃ p q r : form, a = `-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r))) ∨ (∃ p : form, a = `-->` (`-->` (`-->` p False) False) p) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` p q)) ∨ (∃ p q : form, a = `-->` (`<->` p q) (`-->` q p)) ∨ (∃ p q : form, a = `-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q))) ∨ a = `<->` True (`-->` False False) ∨ (∃ p : form, a = `<->` (Not p) (`-->` p False)) ∨ (∃ p q : form, a = `<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False)) ∨ (∃ p q : form, a = `<->` (`||` p q) (Not (`&&` (Not p) (Not q)))) ∨ (∃ p q : form, a = `-->` (Box (`-->` p q)) (`-->` (Box p) (Box q))) ∨ (∃ p : form, a = `-->` (Box p) (Box (Box p)))
  #|thm K4LRproves_RULES = |- (∀ p : form, K4LRaxiom p ==> `|~` p) ∧ (∀ p q : form, `|~` (`-->` p q) ∧ `|~` p ==> `|~` q) ∧ (∀ p : form, `|~` p ==> `|~` (Box p)) ∧ (∀ p : form, `|~` (`-->` (Box p) p) ==> `|~` p)
  #|thm K4LRproves_INDUCT = |- ∀ `|~'` : form -> bool, (∀ p : form, K4LRaxiom p ==> `|~'` p) ∧ (∀ p q : form, `|~'` (`-->` p q) ∧ `|~'` p ==> `|~'` q) ∧ (∀ p : form, `|~'` p ==> `|~'` (Box p)) ∧ (∀ p : form, `|~'` (`-->` (Box p) p) ==> `|~'` p) ==> (∀ a : form, `|~` a ==> `|~'` a)
  #|thm K4LRproves_CASES = |- ∀ a : form, `|~` a <=> K4LRaxiom a ∨ (∃ p : form, `|~` (`-->` p a) ∧ `|~` p) ∨ (∃ p : form, a = Box p ∧ `|~` p) ∨ `|~` (`-->` (Box a) a)
  #|thm K4LR_axiom_addimp = |- ∀ p q : form, `|~` (`-->` p (`-->` q p))
  #|thm K4LR_axiom_distribimp = |- ∀ p q r : form, `|~` (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))
  #|thm K4LR_axiom_doubleneg = |- ∀ p : form, `|~` (`-->` (`-->` (`-->` p False) False) p)
  #|thm K4LR_axiom_iffimp1 = |- ∀ p q : form, `|~` (`-->` (`<->` p q) (`-->` p q))
  #|thm K4LR_axiom_iffimp2 = |- ∀ p q : form, `|~` (`-->` (`<->` p q) (`-->` q p))
  #|thm K4LR_axiom_impiff = |- ∀ p q : form, `|~` (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))
  #|thm K4LR_axiom_true = |- `|~` (`<->` True (`-->` False False))
  #|thm K4LR_axiom_not = |- ∀ p : form, `|~` (`<->` (Not p) (`-->` p False))
  #|thm K4LR_axiom_and = |- ∀ p q : form, `|~` (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))
  #|thm K4LR_axiom_or = |- ∀ p q : form, `|~` (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))
  #|thm K4LR_axiom_boximp = |- ∀ p q : form, `|~` (`-->` (Box (`-->` p q)) (`-->` (Box p) (Box q)))
  #|thm K4LR_axiom_4 = |- ∀ p : form, `|~` (`-->` (Box p) (Box (Box p)))
  #|thm K4LR_modusponens = [q : form] |- ∀ p : form, `|~` (`-->` p q) ∧ `|~` p ==> `|~` q
  #|thm K4LR_necessitation = |- ∀ p : form, `|~` p ==> `|~` (Box p)
  #|thm K4LR_lobrule = |- ∀ p : form, `|~` (`-->` (Box p) p) ==> `|~` p
  #|thm K4LR_iff_imp1 = |- ∀ p q : form, `|~` (`<->` p q) ==> `|~` (`-->` p q)
  #|thm K4LR_iff_imp2 = |- ∀ p q : form, `|~` (`<->` p q) ==> `|~` (`-->` q p)
  #|thm K4LR_imp_antisym = |- ∀ p q : form, `|~` (`-->` p q) ∧ `|~` (`-->` q p) ==> `|~` (`<->` p q)
  #|thm K4LR_add_assum = |- ∀ p q : form, `|~` q ==> `|~` (`-->` p q)
  #|thm K4LR_imp_refl_th = |- ∀ p : form, `|~` (`-->` p p)
  #|thm K4LR_imp_add_assum = |- ∀ p q r : form, `|~` (`-->` q r) ==> `|~` (`-->` (`-->` p q) (`-->` p r))
  #|thm K4LR_imp_unduplicate = |- ∀ p q : form, `|~` (`-->` p (`-->` p q)) ==> `|~` (`-->` p q)
  #|thm K4LR_imp_trans = [r : form] |- ∀ p q : form, `|~` (`-->` p q) ∧ `|~` (`-->` q r) ==> `|~` (`-->` p r)
  #|thm K4LR_imp_swap = |- ∀ p q r : form, `|~` (`-->` p (`-->` q r)) ==> `|~` (`-->` q (`-->` p r))
  #|thm K4LR_imp_trans_chain_2 = |- ∀ p q1 q2 r : form, `|~` (`-->` p q1) ∧ `|~` (`-->` p q2) ∧ `|~` (`-->` q1 (`-->` q2 r)) ==> `|~` (`-->` p r)
  #|thm K4LR_imp_trans_th = |- ∀ p q r : form, `|~` (`-->` (`-->` q r) (`-->` (`-->` p q) (`-->` p r)))
  #|thm K4LR_imp_add_concl = |- ∀ p q r : form, `|~` (`-->` p q) ==> `|~` (`-->` (`-->` q r) (`-->` p r))
  #|thm K4LR_imp_trans2 = |- ∀ p q r s : form, `|~` (`-->` p (`-->` q r)) ∧ `|~` (`-->` r s) ==> `|~` (`-->` p (`-->` q s))
  #|thm K4LR_imp_swap_th = |- ∀ p q r : form, `|~` (`-->` (`-->` p (`-->` q r)) (`-->` q (`-->` p r)))
  #|thm K4LR_contrapos = |- ∀ p q : form, `|~` (`-->` p q) ==> `|~` (`-->` (Not q) (Not p))
  #|thm K4LR_imp_truefalse_th = |- ∀ p q : form, `|~` (`-->` (`-->` q False) (`-->` p (`-->` (`-->` p q) False)))
  #|thm K4LR_imp_insert = |- ∀ p q r : form, `|~` (`-->` p r) ==> `|~` (`-->` p (`-->` q r))
  #|thm `K4LR_imp_mono_th#v1` = [p : form, q : form, p' : form, q' : form] |- `|~` (`-->` (`-->` p' p) (`-->` (`-->` q q') (`-->` (`-->` p q) (`-->` p' q'))))
  #|thm K4LR_ex_falso_th = |- ∀ p : form, `|~` (`-->` False p)
  #|thm K4LR_ex_falso = |- ∀ p : form, `|~` False ==> `|~` p
  #|thm K4LR_imp_contr_th = |- ∀ p q : form, `|~` (`-->` (`-->` p False) (`-->` p q))
  #|thm K4LR_contrad = |- ∀ p : form, `|~` (`-->` (`-->` p False) p) ==> `|~` p
  #|thm K4LR_bool_cases = |- ∀ p q : form, `|~` (`-->` p q) ∧ `|~` (`-->` (`-->` p False) q) ==> `|~` q
  #|thm K4LR_imp_false_rule = |- ∀ p q r : form, `|~` (`-->` (`-->` q False) (`-->` p r)) ==> `|~` (`-->` (`-->` (`-->` p q) False) r)
  #|thm K4LR_imp_true_rule = |- ∀ p q r : form, `|~` (`-->` (`-->` p False) r) ∧ `|~` (`-->` q r) ==> `|~` (`-->` (`-->` p q) r)
  #|thm K4LR_truth_th = |- `|~` True
  #|thm K4LR_and_left_th = |- ∀ p q : form, `|~` (`-->` (`&&` p q) p)
  #|thm K4LR_and_right_th = |- ∀ p q : form, `|~` (`-->` (`&&` p q) q)
  #|thm K4LR_and_pair_th = |- ∀ p q : form, `|~` (`-->` p (`-->` q (`&&` p q)))
  #|thm K4LR_and = |- ∀ p q : form, `|~` (`&&` p q) <=> `|~` p ∧ `|~` q
  #|thm K4LR_and_elim = |- ∀ p q r : form, `|~` (`-->` r (`&&` p q)) ==> `|~` (`-->` r q) ∧ `|~` (`-->` r p)
  #|thm K4LR_shunt = |- ∀ p q r : form, `|~` (`-->` (`&&` p q) r) ==> `|~` (`-->` p (`-->` q r))
  #|thm K4LR_ante_conj = |- ∀ p q r : form, `|~` (`-->` p (`-->` q r)) ==> `|~` (`-->` (`&&` p q) r)
  #|thm K4LR_modusponens_th = |- ∀ p q : form, `|~` (`-->` (`&&` (`-->` p q) p) q)
  #|thm K4LR_not_not_false_th = |- ∀ p : form, `|~` (`<->` (`-->` (`-->` p False) False) p)
  #|thm K4LR_iff_sym = |- ∀ p q : form, `|~` (`<->` p q) <=> `|~` (`<->` q p)
  #|thm K4LR_iff_trans = |- ∀ p q r : form, `|~` (`<->` p q) ∧ `|~` (`<->` q r) ==> `|~` (`<->` p r)
  #|thm K4LR_not_not_th = |- ∀ p : form, `|~` (`<->` (Not (Not p)) p)
  #|thm K4LR_contrapos_eq = |- ∀ p q : form, `|~` (`-->` (Not p) (Not q)) <=> `|~` (`-->` q p)
  #|thm K4LR_or_left_th = |- ∀ p q : form, `|~` (`-->` q (`||` p q))
  #|thm K4LR_or_right_th = |- ∀ p q : form, `|~` (`-->` p (`||` p q))
  #|thm K4LR_ante_disj = |- ∀ p q r : form, `|~` (`-->` p r) ∧ `|~` (`-->` q r) ==> `|~` (`-->` (`||` p q) r)
  #|thm K4LR_iff_def_th = |- ∀ p q : form, `|~` (`<->` (`<->` p q) (`&&` (`-->` p q) (`-->` q p)))
  #|thm K4LR_iff_refl_th = |- ∀ p : form, `|~` (`<->` p p)
  #|thm K4LR_imp_box = |- ∀ p q : form, `|~` (`-->` p q) ==> `|~` (`-->` (Box p) (Box q))
  #|thm K4LR_box_moduspones = |- ∀ p q : form, `|~` (`-->` p q) ∧ `|~` (Box p) ==> `|~` (Box q)
  #|thm K4LR_box_and = |- ∀ p q : form, `|~` (Box (`&&` p q)) ==> `|~` (`&&` (Box p) (Box q))
  #|thm K4LR_box_and_inv = |- ∀ p q : form, `|~` (`&&` (Box p) (Box q)) ==> `|~` (Box (`&&` p q))
  #|thm K4LR_and_comm = |- ∀ p q : form, `|~` (`&&` p q) <=> `|~` (`&&` q p)
  #|thm K4LR_and_assoc = |- ∀ p q r : form, `|~` (`&&` (`&&` p q) r) <=> `|~` (`&&` p (`&&` q r))
  #|thm K4LR_disj_imp = |- ∀ p q r : form, `|~` (`-->` (`||` p q) r) <=> `|~` (`-->` p r) ∧ `|~` (`-->` q r)
  #|thm K4LR_or_elim = |- ∀ p q r : form, `|~` (`||` p q) ∧ `|~` (`-->` p r) ∧ `|~` (`-->` q r) ==> `|~` r
  #|thm K4LR_or_comm = |- ∀ p q : form, `|~` (`||` p q) <=> `|~` (`||` q p)
  #|thm K4LR_or_assoc = |- ∀ p q r : form, `|~` (`||` (`||` p q) r) <=> `|~` (`||` p (`||` q r))
  #|thm K4LR_or_intror = |- ∀ p q : form, `|~` q ==> `|~` (`||` p q)
  #|thm K4LR_or_introl = |- ∀ p q : form, `|~` p ==> `|~` (`||` p q)
  #|thm K4LR_or_transl = |- ∀ p q r : form, `|~` (`-->` p q) ==> `|~` (`-->` p (`||` q r))
  #|thm K4LR_or_transr = |- ∀ p q r : form, `|~` (`-->` p r) ==> `|~` (`-->` p (`||` q r))
  #|thm K4LR_frege = |- ∀ p q r : form, `|~` (`-->` p (`-->` q r)) ∧ `|~` (`-->` p q) ==> `|~` (`-->` p r)
  #|thm K4LR_and_intro = |- ∀ p q r : form, `|~` (`-->` p q) ∧ `|~` (`-->` p r) ==> `|~` (`-->` p (`&&` q r))
  #|thm K4LR_not_def = |- ∀ p : form, `|~` (Not p) <=> `|~` (`-->` p False)
  #|thm K4LR_NC = |- ∀ p : form, `|~` (`&&` p (Not p)) <=> `|~` False
  #|thm K4LR_nc_th = |- ∀ p : form, `|~` (`-->` (`&&` p (Not p)) False)
  #|thm K4LR_imp_clauses = |- (∀ p : form, `|~` (`-->` p True)) ∧ (∀ p : form, `|~` (`-->` p False) <=> `|~` (Not p)) ∧ (∀ p : form, `|~` (`-->` True p) <=> `|~` p) ∧ (∀ p : form, `|~` (`-->` False p))
  #|thm K4LR_and_left_true_th = |- ∀ p : form, `|~` (`<->` (`&&` True p) p)
  #|thm K4LR_or_and_distr = |- ∀ p q r : form, `|~` (`&&` (`||` p q) r) ==> `|~` (`||` (`&&` p r) (`&&` q r))
  #|thm K4LR_and_or_distr = |- ∀ p q r : form, `|~` (`||` (`&&` p q) r) ==> `|~` (`&&` (`||` p r) (`||` q r))
  #|thm K4LR_or_and_distr_inv = |- ∀ p q r : form, `|~` (`||` (`&&` p r) (`&&` q r)) ==> `|~` (`&&` (`||` p q) r)
  #|thm K4LR_or_and_distr_equiv = |- ∀ p q r : form, `|~` (`&&` (`||` p q) r) <=> `|~` (`||` (`&&` p r) (`&&` q r))
  #|thm K4LR_and_or_distr_inv_prelim = |- ∀ p q r : form, `|~` (`&&` (`||` p r) (`||` q r)) ==> `|~` (`-->` q (`||` (`&&` p q) r))
  #|thm K4LR_and_or_distr_inv = |- ∀ p q r : form, `|~` (`&&` (`||` p r) (`||` q r)) ==> `|~` (`||` (`&&` p q) r)
  #|thm K4LR_and_or_distr_equiv = |- ∀ p q r : form, `|~` (`||` (`&&` p q) r) <=> `|~` (`&&` (`||` p r) (`||` q r))
  #|thm K4LR_DOUBLENEG_CL = |- ∀ p : form, `|~` (Not (Not p)) ==> `|~` p
  #|thm K4LR_DOUBLENEG = |- ∀ p : form, `|~` p ==> `|~` (Not (Not p))
  #|thm K4LR_and_eq_or = |- ∀ p q : form, `|~` (`||` p q) <=> `|~` (Not (`&&` (Not p) (Not q)))
  #|thm K4LR_tnd_th = |- ∀ p : form, `|~` (`||` p (Not p))
  #|thm K4LR_iff_mp = |- ∀ p q : form, `|~` (`<->` p q) ∧ `|~` p ==> `|~` q
  #|thm K4LR_and_subst = |- ∀ p p' q q' : form, `|~` (`<->` p p') ∧ `|~` (`<->` q q') ==> (`|~` (`&&` p q) <=> `|~` (`&&` p' q'))
  #|thm K4LR_imp_mono_th = |- ∀ p p' q q' : form, `|~` (`-->` (`&&` (`-->` p' p) (`-->` q q')) (`-->` (`-->` p q) (`-->` p' q')))
  #|thm K4LR_imp_mono = |- ∀ p p' q q' : form, `|~` (`-->` p' p) ∧ `|~` (`-->` q q') ==> `|~` (`-->` (`-->` p q) (`-->` p' q'))
  #|thm K4LR_iff = |- ∀ p q : form, `|~` (`<->` p q) ==> (`|~` p <=> `|~` q)
  #|thm K4LR_iff_def = |- ∀ p q : form, `|~` (`<->` p q) <=> `|~` (`-->` p q) ∧ `|~` (`-->` q p)
  #|thm K4LR_not_subst = |- ∀ p q : form, `|~` (`<->` p q) ==> `|~` (`<->` (Not p) (Not q))
  #|thm K4LR_and_rigth_true_th = |- ∀ p : form, `|~` (`<->` (`&&` p True) p)
  #|thm K4LR_and_comm_th = |- ∀ p q : form, `|~` (`<->` (`&&` p q) (`&&` q p))
  #|thm K4LR_and_assoc_th = |- ∀ p q r : form, `|~` (`<->` (`&&` (`&&` p q) r) (`&&` p (`&&` q r)))
  #|thm K4LR_and_subst_th = |- ∀ p p' q q' : form, `|~` (`<->` p p') ∧ `|~` (`<->` q q') ==> `|~` (`<->` (`&&` p q) (`&&` p' q'))
  #|thm K4LR_imp_subst = |- ∀ p p' q q' : form, `|~` (`<->` p p') ∧ `|~` (`<->` q q') ==> `|~` (`<->` (`-->` p q) (`-->` p' q'))
  #|thm K4LR_de_morgan_and_th = |- ∀ p q : form, `|~` (`<->` (Not (`&&` p q)) (`||` (Not p) (Not q)))
  #|thm `K4LR_iff_sym_th#v1` = |- ∀ p q : form, `|~` (`<->` (`<->` p q) (`<->` q p))
  #|thm K4LR_iff_true_th = |- (∀ p : form, `|~` (`<->` (`<->` p True) p)) ∧ (∀ p : form, `|~` (`<->` (`<->` True p) p))
  #|thm K4LR_or_subst_th = |- ∀ p p' q q' : form, `|~` (`<->` p p') ∧ `|~` (`<->` q q') ==> `|~` (`<->` (`||` p q) (`||` p' q'))
  #|thm K4LR_or_subst_right = |- ∀ p q1 q2 : form, `|~` (`<->` q1 q2) ==> `|~` (`<->` (`||` p q1) (`||` p q2))
  #|thm K4LR_or_rid_th = |- ∀ p : form, `|~` (`<->` (`||` p False) p)
  #|thm K4LR_or_lid_th = |- ∀ p : form, `|~` (`<->` (`||` False p) p)
  #|thm K4LR_or_assoc_left_th = |- ∀ p q r : form, `|~` (`-->` (`||` p (`||` q r)) (`||` (`||` p q) r))
  #|thm K4LR_or_assoc_right_th = |- ∀ p q r : form, `|~` (`-->` (`||` (`||` p q) r) (`||` p (`||` q r)))
  #|thm K4LR_or_assoc_th = |- ∀ p q r : form, `|~` (`<->` (`||` p (`||` q r)) (`||` (`||` p q) r))
  #|thm K4LR_and_or_ldistrib_th = |- ∀ p q r : form, `|~` (`<->` (`&&` p (`||` q r)) (`||` (`&&` p q) (`&&` p r)))
  #|thm K4LR_not_true_th = |- `|~` (`<->` (Not True) False)
  #|thm K4LR_and_subst_right_th = |- ∀ p q1 q2 : form, `|~` (`-->` (`<->` q1 q2) (`<->` (`&&` p q1) (`&&` p q2)))
  #|thm K4LR_and_subst_left_th = |- ∀ p1 p2 q : form, `|~` (`-->` (`<->` p1 p2) (`<->` (`&&` p1 q) (`&&` p2 q)))
  #|thm K4LR_contrapos_th = |- ∀ p q : form, `|~` (`-->` (`-->` p q) (`-->` (Not q) (Not p)))
  #|thm K4LR_contrapos_eq_th = |- ∀ p q : form, `|~` (`<->` (`-->` p q) (`-->` (Not q) (Not p)))
  #|thm K4LR_iff_sym_th = |- ∀ p q : form, `|~` (`-->` (`<->` p q) (`<->` q p))
  #|thm K4LR_de_morgan_or_th = |- ∀ p q : form, `|~` (`<->` (Not (`||` p q)) (`&&` (Not p) (Not q)))
  #|thm K4LR_crysippus_th = |- ∀ p q : form, `|~` (`<->` (Not (`-->` p q)) (`&&` p (Not q)))
  #|thm K4LR_frege_th = |- ∀ p q r : form, `|~` (`-->` p (`-->` q r)) ==> `|~` (`-->` (`-->` p q) (`-->` p r))
  #|thm GL_proves_K4LRaxioms = |- ∀ p : form, K4LRaxiom p ==> `|--` p
  #|thm GL_proves_Lob_rule = |- ∀ p : form, `|--` (`-->` (Box p) p) ==> `|--` p
  #|thm K4LRproves_subset_GLproves = |- ∀ p : form, `|~` p ==> `|--` p
  #|thm K4LR_proves_Lob_axiom = |- ∀ p : form, `|~` (`-->` (Box (`-->` (Box p) p)) (Box p))
  #|thm K4LR_proves_GLaxioms = |- ∀ p : form, GLaxiom p ==> `|~` p
  #|thm GLproves_subset_K4LRproves = |- ∀ p : form, `|--` p ==> `|~` p
  #|thm GL_equiv_K4LR = |- ∀ p : form, `|--` p <=> `|~` p
  #|
  #|state ind_def K4LRaxiom_RULES K4LRaxiom_INDUCT K4LRaxiom_CASES
  #|state ind_def K4LRproves_RULES K4LRproves_INDUCT K4LRproves_CASES

///|
fn init {
  @theory.register_interface("GL/k4lr", theory_interface)
}
