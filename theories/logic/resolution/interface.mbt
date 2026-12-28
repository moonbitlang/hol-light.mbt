// Checked-in human-readable theory interface for Logic/resolution.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/resolution`.

///|
pub let theory_interface : String =
  #|theory "Logic/resolution"
  #|
  #|const atom : form -> bool
  #|const literal : form -> bool
  #|const clause : (form -> bool) -> bool
  #|const negative : form -> bool
  #|const positive : form -> bool
  #|const `~~` : form -> form
  #|const resolve : form -> (form -> bool) -> (form -> bool) -> form -> bool
  #|const presproof : ((form -> bool) -> bool) -> (form -> bool) -> bool
  #|const interp : (form -> bool) -> form
  #|const instance_of : (form -> bool) -> (form -> bool) -> bool
  #|const FVS : (form -> bool) -> num -> bool
  #|const rename : (form -> bool) -> (num -> bool) -> num -> term
  #|const resproof : ((form -> bool) -> bool) -> (form -> bool) -> bool
  #|const isaresolvent : (form -> bool) -> prod(form -> bool, form -> bool) -> bool
  #|
  #|def atom = `@` (λ atom : prod(num, prod(num, prod(num, num))) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (atom _v1 False <=> F) ∧ (∀ p : num, ∀ l : list(term), atom _v1 (Atom p l) <=> T) ∧ (∀ q r : form, atom _v1 (`-->` q r) <=> F) ∧ (∀ x : num, ∀ q : form, atom _v1 (`!!` x q) <=> F)) (97, 116, 111, 109)
  #|def literal = (λ _v1 : form, atom _v1 ∨ (∃ q : form, atom q ∧ _v1 = Not q))
  #|def clause = (λ _v1 : form -> bool, FINITE _v1 ∧ (∀ p : form, IN p _v1 ==> literal p))
  #|def negative = (λ _v1 : form, ∃ q : form, _v1 = Not q)
  #|def positive = (λ _v1 : form, ¬negative _v1)
  #|def `~~` = (λ _v1 : form, COND (negative _v1) (`@` (λ q : form, Not q = _v1)) (Not _v1))
  #|def resolve = (λ _v1 : form, λ _v2 _v3 : form -> bool, UNION (DELETE _v2 _v1) (DELETE _v3 (`~~` _v1)))
  #|def presproof = (λ hyps : (form -> bool) -> bool, λ a : form -> bool, ∀ presproof' : (form -> bool) -> bool, (∀ a : form -> bool, IN a hyps ∨ (∃ p : form, ∃ cl1 cl2 : form -> bool, a = resolve p cl1 cl2 ∧ presproof' cl1 ∧ presproof' cl2 ∧ IN p cl1 ∧ IN (`~~` p) cl2) ==> presproof' a) ==> presproof' a)
  #|def interp = (λ _v1 : form -> bool, ITLIST `||` (list_of_set _v1) False)
  #|def instance_of = (λ _v1 _v2 : form -> bool, ∃ i : num -> term, _v1 = IMAGE (formsubst i) _v2)
  #|def FVS = (λ _v1 : form -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p _v1) (FV p))))
  #|def rename = `@` (λ i : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> (form -> bool) -> (num -> bool) -> num -> term, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ cl : form -> bool, ∀ s : num -> bool, FINITE s ∧ clause cl ==> renaming (i _v1 cl s) ∧ INTER (FVS (IMAGE (formsubst (i _v1 cl s)) cl)) s = EMPTY[num]) (114, 101, 110, 97, 109, 101)
  #|def resproof = (λ hyps : (form -> bool) -> bool, λ a : form -> bool, ∀ resproof' : (form -> bool) -> bool, (∀ a : form -> bool, IN a hyps ∨ (∃ cl1 cl2 cl2' ps1 ps2 : form -> bool, ∃ i : num -> term, a = IMAGE (formsubst i) (UNION (DIFF cl1 ps1) (DIFF cl2' ps2)) ∧ resproof' cl1 ∧ resproof' cl2 ∧ IMAGE (formsubst (rename cl2 (FVS cl1))) cl2 = cl2' ∧ SUBSET ps1 cl1 ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p)))) = i) ==> resproof' a) ==> resproof' a)
  #|def isaresolvent = (λ _v1 : form -> bool, λ _v2 : prod(form -> bool, form -> bool), LET (λ cl2' : form -> bool, LET_END (∃ ps1 ps2 : form -> bool, SUBSET ps1 (FST _v2) ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ LET (λ i : num -> term, LET_END (_v1 = IMAGE (formsubst i) (UNION (DIFF (FST _v2) ps1) (DIFF cl2' ps2)))) (mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p))))))) (IMAGE (formsubst (rename (SND _v2) (FVS (FST _v2)))) (SND _v2)))
  #|
  #|thm atom = [p : num, l : list(term), r : form, x : num, q : form] |- (atom False <=> F) ∧ (atom (Atom p l) <=> T) ∧ (atom (`-->` q r) <=> F) ∧ (atom (`!!` x q) <=> F)
  #|thm literal = |- ∀ p : form, literal p <=> atom p ∨ (∃ q : form, atom q ∧ p = Not q)
  #|thm clause = |- ∀ cl : form -> bool, clause cl <=> FINITE cl ∧ (∀ p : form, IN p cl ==> literal p)
  #|thm LITERAL = [r : num, args : list(term)] |- literal (Atom r args) ∧ literal (Not (Atom r args))
  #|thm ATOM = [p : form] |- atom p <=> (∃ q : num, ∃ l : list(term), p = Atom q l)
  #|thm negative = |- ∀ p : form, negative p <=> (∃ q : form, p = Not q)
  #|thm positive = |- ∀ p : form, positive p <=> ¬negative p
  #|thm negate = |- ∀ p : form, `~~` p = COND (negative p) (`@` (λ q : form, Not q = p)) (Not p)
  #|thm PHOLDS_NEGATE = [d : form -> bool, p : form] |- pholds d (`~~` p) <=> ¬pholds d p
  #|thm HOLDS_NEGATE = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1, p : form] |- holds M v (`~~` p) <=> ¬holds M v p
  #|thm NEGATE_NEG = [p : form] |- `~~` (Not p) = p
  #|thm NEGATE_ATOM = |- ∀ p : form, atom p ==> `~~` p = Not p
  #|thm NEGATE_REFL = |- ∀ p : form, ¬(`~~` p = p)
  #|thm PHOLDS_ATOM = |- ∀ p : form, ∀ d : form -> bool, atom p ==> (pholds d p <=> d p)
  #|thm NEGATE_NEGATE = |- ∀ p : form, literal p ==> `~~` (`~~` p) = p
  #|thm resolve = |- ∀ cl1 cl2 : form -> bool, ∀ p : form, resolve p cl1 cl2 = UNION (DELETE cl1 p) (DELETE cl2 (`~~` p))
  #|thm presproof_RULES = |- ∀ hyps : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> presproof hyps cl) ∧ (∀ p : form, ∀ cl1 cl2 : form -> bool, presproof hyps cl1 ∧ presproof hyps cl2 ∧ IN p cl1 ∧ IN (`~~` p) cl2 ==> presproof hyps (resolve p cl1 cl2))
  #|thm presproof_INDUCT = |- ∀ hyps presproof' : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> presproof' cl) ∧ (∀ p : form, ∀ cl1 cl2 : form -> bool, presproof' cl1 ∧ presproof' cl2 ∧ IN p cl1 ∧ IN (`~~` p) cl2 ==> presproof' (resolve p cl1 cl2)) ==> (∀ a : form -> bool, presproof hyps a ==> presproof' a)
  #|thm presproof_CASES = |- ∀ hyps : (form -> bool) -> bool, ∀ a : form -> bool, presproof hyps a <=> IN a hyps ∨ (∃ p : form, ∃ cl1 cl2 : form -> bool, a = resolve p cl1 cl2 ∧ presproof hyps cl1 ∧ presproof hyps cl2 ∧ IN p cl1 ∧ IN (`~~` p) cl2)
  #|thm interp = |- ∀ cl : form -> bool, interp cl = ITLIST `||` (list_of_set cl) False
  #|thm UNPSATISFIABLE_FINITE_SUBSET = |- ∀ s : form -> bool, ¬psatisfiable s ==> (∃ t : form -> bool, FINITE t ∧ SUBSET t s ∧ ¬psatisfiable t)
  #|thm PRESPROOF_MONO = |- ∀ hyps1 hyps2 : (form -> bool) -> bool, ∀ c : form -> bool, presproof hyps1 c ∧ SUBSET hyps1 hyps2 ==> presproof hyps2 c
  #|thm PRESPROOF_TRANS = |- ∀ hyps hyps' : (form -> bool) -> bool, ∀ c : form -> bool, (∀ c' : form -> bool, IN c' hyps' ==> presproof hyps c') ∧ presproof hyps' c ==> presproof hyps c
  #|thm IMAGE_CLAUSE = [hyps : (form -> bool) -> bool] |- GSPEC (λ `GEN%PVAR%1` : form, ∃ cl : form -> bool, SETSPEC `GEN%PVAR%1` (IN cl hyps) (interp cl)) = IMAGE interp hyps
  #|thm PHOLDS_INTERP = |- ∀ cl d : form -> bool, FINITE cl ==> (pholds d (interp cl) <=> (∃ p : form, IN p cl ∧ pholds d p))
  #|thm HOLDS_INTERP = |- ∀ cl : form -> bool, ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, FINITE cl ==> (holds M v (interp cl) <=> (∃ p : form, IN p cl ∧ holds M v p))
  #|thm PRESPROOF_REFUTATION_COMPLETE_FINITE = [hyps : (form -> bool) -> bool] |- FINITE hyps ∧ (∀ cl : form -> bool, IN cl hyps ==> clause cl) ∧ ¬psatisfiable (GSPEC (λ `GEN%PVAR%1` : form, ∃ cl : form -> bool, SETSPEC `GEN%PVAR%1` (IN cl hyps) (interp cl))) ==> presproof hyps EMPTY[form]
  #|thm PRESPROOF_REFUTATION_COMPLETE = [hyps : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl hyps ==> clause cl) ∧ ¬psatisfiable (GSPEC (λ `GEN%PVAR%1` : form, ∃ cl : form -> bool, SETSPEC `GEN%PVAR%1` (IN cl hyps) (interp cl))) ==> presproof hyps EMPTY[form]
  #|thm instance_of = |- ∀ cl1 cl2 : form -> bool, instance_of cl1 cl2 <=> (∃ i : num -> term, cl1 = IMAGE (formsubst i) cl2)
  #|thm FVS = |- ∀ cl : form -> bool, FVS cl = UNIONS (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p cl) (FV p)))
  #|thm NEGATIVE_FORMSUBST = [i : num -> term] |- ∀ p : form, negative (formsubst i p) <=> negative p
  #|thm FORMSUBST_NEGATE = |- ∀ p : form, ∀ i : num -> term, formsubst i (`~~` p) = `~~` (formsubst i p)
  #|thm FORMSUBST_ATOM = |- ∀ p : form, ∀ i : num -> term, atom (formsubst i p) <=> atom p
  #|thm FORMSUBST_NOT = |- ∀ i : num -> term, ∀ p : form, formsubst i (Not p) = Not (formsubst i p)
  #|thm NOT_NOT_ATOM = |- ∀ p : form, ¬atom (Not p)
  #|thm FORMSUBST_LITERAL = |- ∀ p : form, ∀ i : num -> term, literal (formsubst i p) <=> literal p
  #|thm QFREE_NOT = |- ∀ p : form, qfree (Not p) <=> qfree p
  #|thm QFREE_ATOM = |- ∀ p : form, atom p ==> qfree p
  #|thm QFREE_LITERAL = |- ∀ p : form, literal p ==> qfree p
  #|thm QFREE_NEGATE = |- ∀ p : form, qfree (`~~` p) <=> qfree p
  #|thm LIFTING_LEMMA = |- ∀ A B A' B' C' : form -> bool, ∀ p : form, clause A ∧ clause B ∧ INTER (FVS A) (FVS B) = EMPTY[num] ∧ instance_of A' A ∧ instance_of B' B ∧ IN p A' ∧ IN (`~~` p) B' ∧ C' = resolve p A' B' ==> (∃ A1 B1 : form -> bool, SUBSET A1 A ∧ SUBSET B1 B ∧ ¬(A1 = EMPTY[form]) ∧ ¬(B1 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION A1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ l : form, SETSPEC `GEN%PVAR%1` (IN l B1) (`~~` l))))) ∧ (∀ j : num -> term, ismgu (UNION A1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ l : form, SETSPEC `GEN%PVAR%2` (IN l B1) (`~~` l)))) j ==> instance_of C' (IMAGE (formsubst j) (UNION (DIFF A A1) (DIFF B B1)))))
  #|thm FVS_CLAUSE_FINITE = |- ∀ cl : form -> bool, clause cl ==> FINITE (FVS cl)
  #|thm RENAME_AWAY = |- ∀ cl : form -> bool, ∀ s : num -> bool, FINITE s ∧ clause cl ==> (∃ i : num -> term, renaming i ∧ INTER (FVS (IMAGE (formsubst i) cl)) s = EMPTY[num])
  #|thm rename = |- ∀ cl : form -> bool, ∀ s : num -> bool, FINITE s ∧ clause cl ==> renaming (rename cl s) ∧ INTER (FVS (IMAGE (formsubst (rename cl s)) cl)) s = EMPTY[num]
  #|thm resproof_RULES = |- ∀ hyps : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> resproof hyps cl) ∧ (∀ cl1 cl2 cl2' ps1 ps2 : form -> bool, ∀ i : num -> term, resproof hyps cl1 ∧ resproof hyps cl2 ∧ IMAGE (formsubst (rename cl2 (FVS cl1))) cl2 = cl2' ∧ SUBSET ps1 cl1 ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p)))) = i ==> resproof hyps (IMAGE (formsubst i) (UNION (DIFF cl1 ps1) (DIFF cl2' ps2))))
  #|thm resproof_INDUCT = |- ∀ hyps resproof' : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> resproof' cl) ∧ (∀ cl1 cl2 cl2' ps1 ps2 : form -> bool, ∀ i : num -> term, resproof' cl1 ∧ resproof' cl2 ∧ IMAGE (formsubst (rename cl2 (FVS cl1))) cl2 = cl2' ∧ SUBSET ps1 cl1 ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p)))) = i ==> resproof' (IMAGE (formsubst i) (UNION (DIFF cl1 ps1) (DIFF cl2' ps2)))) ==> (∀ a : form -> bool, resproof hyps a ==> resproof' a)
  #|thm resproof_CASES = |- ∀ hyps : (form -> bool) -> bool, ∀ a : form -> bool, resproof hyps a <=> IN a hyps ∨ (∃ cl1 cl2 cl2' ps1 ps2 : form -> bool, ∃ i : num -> term, a = IMAGE (formsubst i) (UNION (DIFF cl1 ps1) (DIFF cl2' ps2)) ∧ resproof hyps cl1 ∧ resproof hyps cl2 ∧ IMAGE (formsubst (rename cl2 (FVS cl1))) cl2 = cl2' ∧ SUBSET ps1 cl1 ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p)))) = i)
  #|thm PHOLDS_FORMSUBST = |- ∀ p : form, ∀ i : num -> term, ∀ d : form -> bool, qfree p ==> (pholds d (formsubst i p) <=> pholds (o d (formsubst i)) p)
  #|thm QFREE_INTERP = |- ∀ cl : form -> bool, clause cl ==> qfree (interp cl)
  #|thm PHOLDS_INTERP_IMAGE = |- ∀ cl : form -> bool, ∀ v : num -> term, ∀ d : form -> bool, clause cl ==> (pholds d (interp (IMAGE (formsubst v) cl)) <=> pholds d (formsubst v (interp cl)))
  #|thm IMAGE_FORMSUBST_CLAUSE = |- ∀ v : num -> term, ∀ cl : form -> bool, clause cl ==> clause (IMAGE (formsubst v) cl)
  #|thm INSTANCE_OF_EMPTY = |- ∀ cl : form -> bool, instance_of EMPTY[form] cl ==> cl = EMPTY[form]
  #|thm RESPROOF_CLAUSE = [hyps : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl hyps ==> clause cl) ==> (∀ cl : form -> bool, resproof hyps cl ==> clause cl)
  #|thm RESOLUTION_COMPLETE = [hyps : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl hyps ==> clause cl) ∧ ¬(∃ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language (IMAGE interp hyps)) M ∧ ¬(Dom M = EMPTY[term]) ∧ satisfies M (IMAGE interp hyps)) ==> resproof hyps EMPTY[form]
  #|thm isaresolvent = |- ∀ cl cl1 cl2 : form -> bool, isaresolvent cl (cl1, cl2) <=> LET (λ cl2' : form -> bool, LET_END (∃ ps1 ps2 : form -> bool, SUBSET ps1 cl1 ∧ SUBSET ps2 cl2' ∧ ¬(ps1 = EMPTY[form]) ∧ ¬(ps2 = EMPTY[form]) ∧ (∃ i : num -> term, Unifies i (UNION ps1 (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p ps2) (`~~` p))))) ∧ LET (λ i : num -> term, LET_END (cl = IMAGE (formsubst i) (UNION (DIFF cl1 ps1) (DIFF cl2' ps2)))) (mgu (UNION ps1 (GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p ps2) (`~~` p))))))) (IMAGE (formsubst (rename cl2 (FVS cl1))) cl2)
  #|thm RESPROOF_RULES = |- ∀ hyps : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> resproof hyps cl) ∧ (∀ cl1 cl2 cl : form -> bool, resproof hyps cl1 ∧ resproof hyps cl2 ∧ isaresolvent cl (cl1, cl2) ==> resproof hyps cl)
  #|
  #|state pair_def (|- atom = `@` (λ atom : prod(num, prod(num, prod(num, num))) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (atom _v1 False <=> F) ∧ (∀ p : num, ∀ l : list(term), atom _v1 (Atom p l) <=> T) ∧ (∀ q r : form, atom _v1 (`-->` q r) <=> F) ∧ (∀ x : num, ∀ q : form, atom _v1 (`!!` x q) <=> F)) (97, 116, 111, 109))
  #|state pair_def literal
  #|state pair_def clause
  #|state pair_def negative
  #|state pair_def positive
  #|state pair_def negate
  #|state pair_def resolve
  #|state pair_def interp
  #|state pair_def instance_of
  #|state pair_def FVS
  #|state pair_def (|- rename = `@` (λ i : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> (form -> bool) -> (num -> bool) -> num -> term, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), ∀ cl : form -> bool, ∀ s : num -> bool, FINITE s ∧ clause cl ==> renaming (i _v1 cl s) ∧ INTER (FVS (IMAGE (formsubst (i _v1 cl s)) cl)) s = EMPTY[num]) (114, 101, 110, 97, 109, 101))
  #|state pair_def isaresolvent
  #|state spec ["atom"] (|- ∃ atom : form -> bool, (atom False <=> F) ∧ (∀ p : num, ∀ l : list(term), atom (Atom p l) <=> T) ∧ (∀ q r : form, atom (`-->` q r) <=> F) ∧ (∀ x : num, ∀ q : form, atom (`!!` x q) <=> F)) => (|- (atom False <=> F) ∧ (∀ p : num, ∀ l : list(term), atom (Atom p l) <=> T) ∧ (∀ q r : form, atom (`-->` q r) <=> F) ∧ (∀ x : num, ∀ q : form, atom (`!!` x q) <=> F))
  #|state spec ["rename"] (|- ∃ i : (form -> bool) -> (num -> bool) -> num -> term, ∀ cl : form -> bool, ∀ s : num -> bool, FINITE s ∧ clause cl ==> renaming (i cl s) ∧ INTER (FVS (IMAGE (formsubst (i cl s)) cl)) s = EMPTY[num]) => rename
  #|state ind_def presproof_RULES presproof_INDUCT presproof_CASES
  #|state ind_def resproof_RULES resproof_INDUCT resproof_CASES

///|
fn init {
  @theory.register_interface("Logic/resolution", theory_interface)
}
