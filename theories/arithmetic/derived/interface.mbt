// Checked-in human-readable theory interface for Arithmetic/derived.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/arithmetic/derived`.

///|
pub let theory_interface : String =
  #|theory "Arithmetic/derived"
  #|
  #|const negativef : form -> bool
  #|const negatef : form -> form
  #|const complexity : form -> num
  #|const VARS : form -> num -> bool
  #|
  #|def negativef = (λ _v1 : form, ∃ q : form, _v1 = `-->` q False)
  #|def negatef = (λ _v1 : form, COND (negativef _v1) (`@` (λ q : form, _v1 = `-->` q False)) (`-->` _v1 False))
  #|def complexity = `@` (λ complexity : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> form -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), complexity _v1 False = 1 ∧ complexity _v1 True = 1 ∧ (∀ s t : term, complexity _v1 (`===` s t) = 1) ∧ (∀ s t : term, complexity _v1 (`<<` s t) = 1) ∧ (∀ s t : term, complexity _v1 (`<<=` s t) = 1) ∧ (∀ p : form, complexity _v1 (Not p) = complexity _v1 p + 3) ∧ (∀ p q : form, complexity _v1 (`&&` p q) = complexity _v1 p + (complexity _v1 q + 6)) ∧ (∀ p q : form, complexity _v1 (`||` p q) = complexity _v1 p + (complexity _v1 q + 16)) ∧ (∀ p q : form, complexity _v1 (`-->` p q) = complexity _v1 p + (complexity _v1 q + 1)) ∧ (∀ p q : form, complexity _v1 (`<->` p q) = 2 * (complexity _v1 p + complexity _v1 q) + 9) ∧ (∀ x : num, ∀ p : form, complexity _v1 (`!!` x p) = complexity _v1 p + 1) ∧ (∀ x : num, ∀ p : form, complexity _v1 (`??` x p) = complexity _v1 p + 8)) (99, 111, 109, 112, 108, 101, 120, 105, 116, 121)
  #|def VARS = `@` (λ VARS : prod(num, prod(num, prod(num, num))) -> form -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), VARS _v1 False = EMPTY[num] ∧ VARS _v1 True = EMPTY[num] ∧ (∀ s t : term, VARS _v1 (`===` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS _v1 (`<<` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS _v1 (`<<=` s t) = UNION (FVT s) (FVT t)) ∧ (∀ p : form, VARS _v1 (Not p) = VARS _v1 p) ∧ (∀ p q : form, VARS _v1 (`&&` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`||` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`-->` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`<->` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ x : num, ∀ p : form, VARS _v1 (`!!` x p) = INSERT x (VARS _v1 p)) ∧ (∀ x : num, ∀ p : form, VARS _v1 (`??` x p) = INSERT x (VARS _v1 p))) (86, 65, 82, 83)
  #|
  #|thm negativef = |- ∀ p : form, negativef p <=> (∃ q : form, p = `-->` q False)
  #|thm negatef = |- ∀ p : form, negatef p = COND (negativef p) (`@` (λ q : form, p = `-->` q False)) (`-->` p False)
  #|thm axiom_addimp = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p (`-->` q p))
  #|thm axiom_distribimp = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` (`-->` p (`-->` q r)) (`-->` (`-->` p q) (`-->` p r)))
  #|thm axiom_doubleneg = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`-->` (`-->` (`-->` p False) False) p)
  #|thm axiom_allimp = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`-->` (`!!` x (`-->` p q)) (`-->` (`!!` x p) (`!!` x q)))
  #|thm axiom_impall = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, ¬IN x (FV p) ==> `|--` A (`-->` p (`!!` x p))
  #|thm axiom_existseq = |- ∀ A : form -> bool, ∀ x : num, ∀ t : term, ¬IN x (FVT t) ==> `|--` A (`??` x (`===` (V x) t))
  #|thm axiom_eqrefl = |- ∀ A : form -> bool, ∀ t : term, `|--` A (`===` t t)
  #|thm axiom_funcong = |- (∀ A : form -> bool, ∀ s t : term, `|--` A (`-->` (`===` s t) (`===` (Suc s) (Suc t)))) ∧ (∀ A : form -> bool, ∀ s t u v : term, `|--` A (`-->` (`===` s t) (`-->` (`===` u v) (`===` (`++` s u) (`++` t v))))) ∧ (∀ A : form -> bool, ∀ s t u v : term, `|--` A (`-->` (`===` s t) (`-->` (`===` u v) (`===` (`**` s u) (`**` t v)))))
  #|thm axiom_predcong = |- (∀ A : form -> bool, ∀ s t u v : term, `|--` A (`-->` (`===` s t) (`-->` (`===` u v) (`-->` (`===` s u) (`===` t v))))) ∧ (∀ A : form -> bool, ∀ s t u v : term, `|--` A (`-->` (`===` s t) (`-->` (`===` u v) (`-->` (`<<` s u) (`<<` t v))))) ∧ (∀ A : form -> bool, ∀ s t u v : term, `|--` A (`-->` (`===` s t) (`-->` (`===` u v) (`-->` (`<<=` s u) (`<<=` t v)))))
  #|thm axiom_iffimp1 = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (`<->` p q) (`-->` p q))
  #|thm axiom_iffimp2 = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (`<->` p q) (`-->` q p))
  #|thm axiom_impiff = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (`-->` p q) (`-->` (`-->` q p) (`<->` p q)))
  #|thm axiom_true = [A : form -> bool] |- `|--` A (`<->` True (`-->` False False))
  #|thm axiom_not = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`<->` (Not p) (`-->` p False))
  #|thm axiom_and = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` (`&&` p q) (`-->` (`-->` p (`-->` q False)) False))
  #|thm axiom_or = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` (`||` p q) (Not (`&&` (Not p) (Not q))))
  #|thm axiom_exists = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, `|--` A (`<->` (`??` x p) (Not (`!!` x (Not p))))
  #|thm assume = |- ∀ A : form -> bool, ∀ p : form, IN p A ==> `|--` A p
  #|thm modusponens = [q : form] |- ∀ A : form -> bool, ∀ p : form, `|--` A (`-->` p q) ∧ `|--` A p ==> `|--` A q
  #|thm gen = |- ∀ A : form -> bool, ∀ p : form, ∀ x : num, `|--` A p ==> `|--` A (`!!` x p)
  #|thm iff_imp1 = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` p q) ==> `|--` A (`-->` p q)
  #|thm iff_imp2 = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` p q) ==> `|--` A (`-->` q p)
  #|thm imp_antisym = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p q) ∧ `|--` A (`-->` q p) ==> `|--` A (`<->` p q)
  #|thm add_assum = |- ∀ A : form -> bool, ∀ p q : form, `|--` A q ==> `|--` A (`-->` p q)
  #|thm imp_refl = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`-->` p p)
  #|thm imp_add_assum = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` q r) ==> `|--` A (`-->` (`-->` p q) (`-->` p r))
  #|thm imp_unduplicate = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p (`-->` p q)) ==> `|--` A (`-->` p q)
  #|thm imp_trans = [r : form] |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p q) ∧ `|--` A (`-->` q r) ==> `|--` A (`-->` p r)
  #|thm imp_swap = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` p (`-->` q r)) ==> `|--` A (`-->` q (`-->` p r))
  #|thm imp_trans_chain_2 = |- ∀ A : form -> bool, ∀ p q1 q2 r : form, `|--` A (`-->` p q1) ∧ `|--` A (`-->` p q2) ∧ `|--` A (`-->` q1 (`-->` q2 r)) ==> `|--` A (`-->` p r)
  #|thm imp_trans_th = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` (`-->` q r) (`-->` (`-->` p q) (`-->` p r)))
  #|thm imp_add_concl = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` p q) ==> `|--` A (`-->` (`-->` q r) (`-->` p r))
  #|thm imp_trans2 = |- ∀ A : form -> bool, ∀ p q r s : form, `|--` A (`-->` p (`-->` q r)) ∧ `|--` A (`-->` r s) ==> `|--` A (`-->` p (`-->` q s))
  #|thm imp_swap_th = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` (`-->` p (`-->` q r)) (`-->` q (`-->` p r)))
  #|thm contrapos = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p q) ==> `|--` A (`-->` (Not q) (Not p))
  #|thm imp_truefalse = [A : form -> bool] |- ∀ p q : form, `|--` A (`-->` (`-->` q False) (`-->` p (`-->` (`-->` p q) False)))
  #|thm imp_insert = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` p r) ==> `|--` A (`-->` p (`-->` q r))
  #|thm imp_mono_th = [A : form -> bool, p : form, q : form, p' : form, q' : form] |- `|--` A (`-->` (`-->` p' p) (`-->` (`-->` q q') (`-->` (`-->` p q) (`-->` p' q'))))
  #|thm ex_falso = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`-->` False p)
  #|thm imp_contr = [r : form] |- ∀ A : form -> bool, ∀ p : form, ∀ q : '?1, `|--` A (`-->` (`-->` p False) (`-->` p r))
  #|thm imp_contrf = |- ∀ A : form -> bool, ∀ p r : form, `|--` A (`-->` p (`-->` (negatef p) r))
  #|thm contrad = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`-->` (`-->` p False) p) ==> `|--` A p
  #|thm bool_cases = [A : form -> bool] |- ∀ p q : form, `|--` A (`-->` p q) ∧ `|--` A (`-->` (`-->` p False) q) ==> `|--` A q
  #|thm imp_false_rule = [A : form -> bool] |- ∀ p q r : form, `|--` A (`-->` (`-->` q False) (`-->` p r)) ==> `|--` A (`-->` (`-->` (`-->` p q) False) r)
  #|thm imp_true_rule = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` (`-->` p False) r) ∧ `|--` A (`-->` q r) ==> `|--` A (`-->` (`-->` p q) r)
  #|thm truth = |- ∀ A : form -> bool, `|--` A True
  #|thm and_left = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (`&&` p q) p)
  #|thm and_right = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (`&&` p q) q)
  #|thm and_pair = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p (`-->` q (`&&` p q)))
  #|thm META_AND = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`&&` p q) <=> `|--` A p ∧ `|--` A q
  #|thm shunt = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` (`&&` p q) r) ==> `|--` A (`-->` p (`-->` q r))
  #|thm ante_conj = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` p (`-->` q r)) ==> `|--` A (`-->` (`&&` p q) r)
  #|thm not_not_false = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`<->` (`-->` (`-->` p False) False) p)
  #|thm iff_sym = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` p q) <=> `|--` A (`<->` q p)
  #|thm iff_trans = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`<->` p q) ∧ `|--` A (`<->` q r) ==> `|--` A (`<->` p r)
  #|thm not_not = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`<->` (Not (Not p)) p)
  #|thm contrapos_eq = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` (Not p) (Not q)) <=> `|--` A (`-->` q p)
  #|thm or_left = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` q (`||` p q))
  #|thm or_right = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`-->` p (`||` p q))
  #|thm ante_disj = |- ∀ A : form -> bool, ∀ p q r : form, `|--` A (`-->` p r) ∧ `|--` A (`-->` q r) ==> `|--` A (`-->` (`||` p q) r)
  #|thm iff_def = |- ∀ A : form -> bool, ∀ p q : form, `|--` A (`<->` (`<->` p q) (`&&` (`-->` p q) (`-->` q p)))
  #|thm iff_refl = |- ∀ A : form -> bool, ∀ p : form, `|--` A (`<->` p p)
  #|thm eq_sym = |- ∀ A : form -> bool, ∀ s t : term, `|--` A (`-->` (`===` s t) (`===` t s))
  #|thm icongruence_general = [v : num -> term] |- ∀ A : form -> bool, ∀ p : '?1, ∀ x : num, ∀ s t tm : term, `|--` A (`-->` (`===` s t) (`===` (termsubst (`|->` x s v) tm) (termsubst (`|->` x t v) tm)))
  #|thm icongruence = |- ∀ A : form -> bool, ∀ x : num, ∀ s t tm : term, `|--` A (`-->` (`===` s t) (`===` (termsubst (`|=>` x s) tm) (termsubst (`|=>` x t) tm)))
  #|thm icongruence_var = |- ∀ A : form -> bool, ∀ x : num, ∀ t tm : term, `|--` A (`-->` (`===` (V x) t) (`===` tm (termsubst (`|=>` x t) tm)))
  #|thm gen_right = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, ¬IN x (FV p) ∧ `|--` A (`-->` p q) ==> `|--` A (`-->` p (`!!` x q))
  #|thm genimp = [A : form -> bool] |- ∀ x : num, ∀ p q : form, `|--` A (`-->` p q) ==> `|--` A (`-->` (`!!` x p) (`!!` x q))
  #|thm eximp = [A : form -> bool] |- ∀ x : num, ∀ p q : form, `|--` A (`-->` p q) ==> `|--` A (`-->` (`??` x p) (`??` x q))
  #|thm exists_imp = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`??` x (`-->` p q)) ∧ ¬IN x (FV q) ==> `|--` A (`-->` (`!!` x p) q)
  #|thm subspec = |- ∀ A : form -> bool, ∀ x : num, ∀ t : term, ∀ p q : form, ¬IN x (FVT t) ∧ ¬IN x (FV q) ∧ `|--` A (`-->` (`===` (V x) t) (`-->` p q)) ==> `|--` A (`-->` (`!!` x p) q)
  #|thm subalpha = |- ∀ A : form -> bool, ∀ x y : num, ∀ p q : form, (x = y ∨ ¬IN x (FV q) ∧ ¬IN y (FV p)) ∧ `|--` A (`-->` (`===` (V x) (V y)) (`-->` p q)) ==> `|--` A (`-->` (`!!` x p) (`!!` y q))
  #|thm complexity = |- complexity False = 1 ∧ complexity True = 1 ∧ (∀ s t : term, complexity (`===` s t) = 1) ∧ (∀ s t : term, complexity (`<<` s t) = 1) ∧ (∀ s t : term, complexity (`<<=` s t) = 1) ∧ (∀ p : form, complexity (Not p) = complexity p + 3) ∧ (∀ p q : form, complexity (`&&` p q) = complexity p + (complexity q + 6)) ∧ (∀ p q : form, complexity (`||` p q) = complexity p + (complexity q + 16)) ∧ (∀ p q : form, complexity (`-->` p q) = complexity p + (complexity q + 1)) ∧ (∀ p q : form, complexity (`<->` p q) = 2 * (complexity p + complexity q) + 9) ∧ (∀ x : num, ∀ p : form, complexity (`!!` x p) = complexity p + 1) ∧ (∀ x : num, ∀ p : form, complexity (`??` x p) = complexity p + 8)
  #|thm COMPLEXITY_FORMSUBST = |- ∀ p : form, ∀ i : num -> term, complexity (formsubst i p) = complexity p
  #|thm isubst_general = |- ∀ A : form -> bool, ∀ p : form, ∀ x : num, ∀ v : num -> term, ∀ s t : term, `|--` A (`-->` (`===` s t) (`-->` (formsubst (`|->` x s v) p) (formsubst (`|->` x t v) p)))
  #|thm isubst = |- ∀ A : form -> bool, ∀ p : form, ∀ x : num, ∀ s t : term, `|--` A (`-->` (`===` s t) (`-->` (formsubst (`|=>` x s) p) (formsubst (`|=>` x t) p)))
  #|thm isubst_var = |- ∀ A : form -> bool, ∀ p : form, ∀ x : num, ∀ t : term, `|--` A (`-->` (`===` (V x) t) (`-->` p (formsubst (`|=>` x t) p)))
  #|thm alpha = |- ∀ A : form -> bool, ∀ x z : num, ∀ p : form, ¬IN z (FV p) ==> `|--` A (`-->` (`!!` x p) (`!!` z (formsubst (`|=>` x (V z)) p)))
  #|thm VARS = [s : term, t : term, q : form, x : num, p : form] |- VARS False = EMPTY[num] ∧ VARS True = EMPTY[num] ∧ VARS (`===` s t) = UNION (FVT s) (FVT t) ∧ VARS (`<<` s t) = UNION (FVT s) (FVT t) ∧ VARS (`<<=` s t) = UNION (FVT s) (FVT t) ∧ VARS (Not p) = VARS p ∧ VARS (`&&` p q) = UNION (VARS p) (VARS q) ∧ VARS (`||` p q) = UNION (VARS p) (VARS q) ∧ VARS (`-->` p q) = UNION (VARS p) (VARS q) ∧ VARS (`<->` p q) = UNION (VARS p) (VARS q) ∧ VARS (`!!` x p) = INSERT x (VARS p) ∧ VARS (`??` x p) = INSERT x (VARS p)
  #|thm VARS_FINITE = |- ∀ p : form, FINITE (VARS p)
  #|thm FV_SUBSET_VARS = |- ∀ p : form, SUBSET (FV p) (VARS p)
  #|thm TERMSUBST_TWICE_GENERAL = |- ∀ x z : num, ∀ t : term, ∀ v : num -> term, ∀ s : term, ¬IN z (FVT s) ==> termsubst (`|->` x t v) s = termsubst (`|->` z t v) (termsubst (`|=>` x (V z)) s)
  #|thm TERMSUBST_TWICE = |- ∀ x z : num, ∀ t s : term, ¬IN z (FVT s) ==> termsubst (`|=>` x t) s = termsubst (`|=>` z t) (termsubst (`|=>` x (V z)) s)
  #|thm FORMSUBST_TWICE_GENERAL = |- ∀ p : form, ∀ i j : num -> term, (∀ x : num, IN x (VARS p) ==> safe_for x i) ==> formsubst j (formsubst i p) = formsubst (o (termsubst j) i) p
  #|thm FORMSUBST_TWICE = |- ∀ z : num, ∀ p : form, ∀ x : num, ∀ t : term, ¬IN z (VARS p) ==> formsubst (`|=>` z t) (formsubst (`|=>` x (V z)) p) = formsubst (`|=>` x t) p
  #|thm ispec_lemma = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, ∀ t : term, ¬IN x (FVT t) ==> `|--` A (`-->` (`!!` x p) (formsubst (`|=>` x t) p))
  #|thm ispec = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, ∀ t : term, `|--` A (`-->` (`!!` x p) (formsubst (`|=>` x t) p))
  #|thm spec = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, ∀ t : term, `|--` A (`!!` x p) ==> `|--` A (formsubst (`|=>` x t) p)
  #|thm spec_var = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, `|--` A (`!!` x p) ==> `|--` A p
  #|thm instantiation = |- ∀ A : form -> bool, ∀ v : num -> term, ∀ p : form, `|--` A p ==> `|--` A (formsubst v p)
  #|thm PROVES_MONO = |- ∀ A B : form -> bool, ∀ p : form, SUBSET A B ∧ `|--` A p ==> `|--` B p
  #|thm DEDUCTION_LEMMA = |- ∀ A : form -> bool, ∀ p q : form, `|--` (INSERT p A) q ∧ closed p ==> `|--` A (`-->` p q)
  #|thm DEDUCTION = |- ∀ A : form -> bool, ∀ p q : form, closed p ==> (`|--` A (`-->` p q) <=> `|--` (INSERT p A) q)
  #|thm eq_trans = |- ∀ A : form -> bool, ∀ s t u : term, `|--` A (`-->` (`===` s t) (`-->` (`===` t u) (`===` s u)))
  #|thm spec_right = [t : term] |- ∀ A : form -> bool, ∀ p q : form, ∀ x : num, `|--` A (`-->` p (`!!` x q)) ==> `|--` A (`-->` p (formsubst (`|=>` x t) q))
  #|thm eq_trans_rule = |- ∀ A : form -> bool, ∀ s t u : term, `|--` A (`===` s t) ∧ `|--` A (`===` t u) ==> `|--` A (`===` s u)
  #|thm eq_sym_rule = |- ∀ A : form -> bool, ∀ s t : term, `|--` A (`===` s t) <=> `|--` A (`===` t s)
  #|thm allimp = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`-->` p q) ==> `|--` A (`-->` (`!!` x p) (`!!` x q))
  #|thm alliff = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`<->` p q) ==> `|--` A (`<->` (`!!` x p) (`!!` x q))
  #|thm exiff = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`<->` p q) ==> `|--` A (`<->` (`??` x p) (`??` x q))
  #|thm cong_suc = |- ∀ A : form -> bool, ∀ s t : term, `|--` A (`===` s t) ==> `|--` A (`===` (Suc s) (Suc t))
  #|thm cong_add = |- ∀ A : form -> bool, ∀ s t u v : term, `|--` A (`===` s t) ∧ `|--` A (`===` u v) ==> `|--` A (`===` (`++` s u) (`++` t v))
  #|thm cong_mul = |- ∀ A : form -> bool, ∀ s t u v : term, `|--` A (`===` s t) ∧ `|--` A (`===` u v) ==> `|--` A (`===` (`**` s u) (`**` t v))
  #|thm cong_eq = |- ∀ A : form -> bool, ∀ s t u v : term, `|--` A (`===` s t) ∧ `|--` A (`===` u v) ==> `|--` A (`<->` (`===` s u) (`===` t v))
  #|thm cong_le = |- ∀ A : form -> bool, ∀ s t u v : term, `|--` A (`===` s t) ∧ `|--` A (`===` u v) ==> `|--` A (`<->` (`<<=` s u) (`<<=` t v))
  #|thm cong_lt = |- ∀ A : form -> bool, ∀ s t u v : term, `|--` A (`===` s t) ∧ `|--` A (`===` u v) ==> `|--` A (`<->` (`<<` s u) (`<<` t v))
  #|thm iexists = |- ∀ A : form -> bool, ∀ x : num, ∀ t : term, ∀ p : form, `|--` A (`-->` (formsubst (`|=>` x t) p) (`??` x p))
  #|thm exists_intro = |- ∀ A : form -> bool, ∀ x : num, ∀ t : term, ∀ p : form, `|--` A (formsubst (`|=>` x t) p) ==> `|--` A (`??` x p)
  #|thm impex = |- ∀ A : form -> bool, ∀ x : num, ∀ p : form, ¬IN x (FV p) ==> `|--` A (`-->` (`??` x p) p)
  #|thm ichoose = |- ∀ A : form -> bool, ∀ x : num, ∀ p q : form, `|--` A (`!!` x (`-->` p q)) ∧ ¬IN x (FV q) ==> `|--` A (`-->` (`??` x p) q)
  #|thm eq_trans_imp = [A : form -> bool, s : term, t : term, s' : term, t' : term] |- `|--` A (`===` s s') ∧ `|--` A (`===` t t') ==> `|--` A (`-->` (`===` s t) (`===` s' t'))
  #|thm TERMSUBST_NUMERAL = |- ∀ v : num -> term, ∀ n : num, termsubst v (numeral n) = numeral n
  #|
  #|state pair_def negativef
  #|state pair_def negatef
  #|state pair_def (|- complexity = `@` (λ complexity : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> form -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), complexity _v1 False = 1 ∧ complexity _v1 True = 1 ∧ (∀ s t : term, complexity _v1 (`===` s t) = 1) ∧ (∀ s t : term, complexity _v1 (`<<` s t) = 1) ∧ (∀ s t : term, complexity _v1 (`<<=` s t) = 1) ∧ (∀ p : form, complexity _v1 (Not p) = complexity _v1 p + 3) ∧ (∀ p q : form, complexity _v1 (`&&` p q) = complexity _v1 p + (complexity _v1 q + 6)) ∧ (∀ p q : form, complexity _v1 (`||` p q) = complexity _v1 p + (complexity _v1 q + 16)) ∧ (∀ p q : form, complexity _v1 (`-->` p q) = complexity _v1 p + (complexity _v1 q + 1)) ∧ (∀ p q : form, complexity _v1 (`<->` p q) = 2 * (complexity _v1 p + complexity _v1 q) + 9) ∧ (∀ x : num, ∀ p : form, complexity _v1 (`!!` x p) = complexity _v1 p + 1) ∧ (∀ x : num, ∀ p : form, complexity _v1 (`??` x p) = complexity _v1 p + 8)) (99, 111, 109, 112, 108, 101, 120, 105, 116, 121))
  #|state pair_def (|- VARS = `@` (λ VARS : prod(num, prod(num, prod(num, num))) -> form -> num -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), VARS _v1 False = EMPTY[num] ∧ VARS _v1 True = EMPTY[num] ∧ (∀ s t : term, VARS _v1 (`===` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS _v1 (`<<` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS _v1 (`<<=` s t) = UNION (FVT s) (FVT t)) ∧ (∀ p : form, VARS _v1 (Not p) = VARS _v1 p) ∧ (∀ p q : form, VARS _v1 (`&&` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`||` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`-->` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ p q : form, VARS _v1 (`<->` p q) = UNION (VARS _v1 p) (VARS _v1 q)) ∧ (∀ x : num, ∀ p : form, VARS _v1 (`!!` x p) = INSERT x (VARS _v1 p)) ∧ (∀ x : num, ∀ p : form, VARS _v1 (`??` x p) = INSERT x (VARS _v1 p))) (86, 65, 82, 83))
  #|state spec ["complexity"] (|- ∃ complexity : form -> num, complexity False = 1 ∧ complexity True = 1 ∧ (∀ s t : term, complexity (`===` s t) = 1) ∧ (∀ s t : term, complexity (`<<` s t) = 1) ∧ (∀ s t : term, complexity (`<<=` s t) = 1) ∧ (∀ p : form, complexity (Not p) = complexity p + 3) ∧ (∀ p q : form, complexity (`&&` p q) = complexity p + (complexity q + 6)) ∧ (∀ p q : form, complexity (`||` p q) = complexity p + (complexity q + 16)) ∧ (∀ p q : form, complexity (`-->` p q) = complexity p + (complexity q + 1)) ∧ (∀ p q : form, complexity (`<->` p q) = 2 * (complexity p + complexity q) + 9) ∧ (∀ x : num, ∀ p : form, complexity (`!!` x p) = complexity p + 1) ∧ (∀ x : num, ∀ p : form, complexity (`??` x p) = complexity p + 8)) => complexity
  #|state spec ["VARS"] (|- ∃ VARS : form -> num -> bool, VARS False = EMPTY[num] ∧ VARS True = EMPTY[num] ∧ (∀ s t : term, VARS (`===` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS (`<<` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS (`<<=` s t) = UNION (FVT s) (FVT t)) ∧ (∀ p : form, VARS (Not p) = VARS p) ∧ (∀ p q : form, VARS (`&&` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`||` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`-->` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`<->` p q) = UNION (VARS p) (VARS q)) ∧ (∀ x : num, ∀ p : form, VARS (`!!` x p) = INSERT x (VARS p)) ∧ (∀ x : num, ∀ p : form, VARS (`??` x p) = INSERT x (VARS p))) => (|- VARS False = EMPTY[num] ∧ VARS True = EMPTY[num] ∧ (∀ s t : term, VARS (`===` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS (`<<` s t) = UNION (FVT s) (FVT t)) ∧ (∀ s t : term, VARS (`<<=` s t) = UNION (FVT s) (FVT t)) ∧ (∀ p : form, VARS (Not p) = VARS p) ∧ (∀ p q : form, VARS (`&&` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`||` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`-->` p q) = UNION (VARS p) (VARS q)) ∧ (∀ p q : form, VARS (`<->` p q) = UNION (VARS p) (VARS q)) ∧ (∀ x : num, ∀ p : form, VARS (`!!` x p) = INSERT x (VARS p)) ∧ (∀ x : num, ∀ p : form, VARS (`??` x p) = INSERT x (VARS p)))

///|
fn init {
  @theory.register_interface("Arithmetic/derived", theory_interface)
}
