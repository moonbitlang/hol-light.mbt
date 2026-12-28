// Checked-in human-readable theory interface for Logic/linear.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/linear`.

///|
pub let theory_interface : String =
  #|theory "Logic/linear"
  #|
  #|const ppresproof : ((form -> bool) -> bool) -> (form -> bool) -> bool
  #|const lpresproof : ((form -> bool) -> bool) -> list(form -> bool) -> bool
  #|const suffix : list('?1) -> list('?1) -> bool
  #|const lresproof : ((form -> bool) -> bool) -> list(form -> bool) -> bool
  #|
  #|def ppresproof = (λ a0 : (form -> bool) -> bool, λ a1 : form -> bool, ∀ ppresproof' : ((form -> bool) -> bool) -> (form -> bool) -> bool, (∀ a0 : (form -> bool) -> bool, ∀ a1 : form -> bool, a0 = INSERT a1 EMPTY[form -> bool] ∧ clause a1 ∨ (∃ p : form, ∃ asm1 asm2 : (form -> bool) -> bool, ∃ c1 c2 : form -> bool, a0 = UNION asm1 asm2 ∧ a1 = resolve p c1 c2 ∧ ppresproof' asm1 c1 ∧ ppresproof' asm2 c2 ∧ IN p c1 ∧ IN (`~~` p) c2) ==> ppresproof' a0 a1) ==> ppresproof' a0 a1)
  #|def lpresproof = (λ hyps : (form -> bool) -> bool, λ a : list(form -> bool), ∀ lpresproof' : list(form -> bool) -> bool, (∀ a : list(form -> bool), (∃ cl : form -> bool, a = CONS cl NIL[form -> bool] ∧ IN cl hyps) ∨ (∃ c1 c2 : form -> bool, ∃ lis : list(form -> bool), ∃ p : form, a = CONS (resolve p c1 c2) (CONS c1 lis) ∧ lpresproof' (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ IN p c1 ∧ IN (`~~` p) c2) ==> lpresproof' a) ==> lpresproof' a)
  #|def suffix['?1] = `@` (λ suffix : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> list('?1) -> list('?1) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ lis : list('?1), suffix _v1 lis NIL['?1] <=> lis = NIL['?1]) ∧ (∀ s : '?1, ∀ lis cs : list('?1), suffix _v1 lis (CONS s cs) <=> lis = CONS s cs ∨ suffix _v1 lis cs)) (115, 117, 102, 102, 105, 120)
  #|def lresproof = (λ hyps : (form -> bool) -> bool, λ a : list(form -> bool), ∀ lresproof' : list(form -> bool) -> bool, (∀ a : list(form -> bool), (∃ cl : form -> bool, a = CONS cl NIL[form -> bool] ∧ IN cl hyps) ∨ (∃ c1 c2 : form -> bool, ∃ lis : list(form -> bool), ∃ cl : form -> bool, a = CONS cl (CONS c1 lis) ∧ lresproof' (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ isaresolvent cl (c1, c2)) ==> lresproof' a) ==> lresproof' a)
  #|
  #|thm RESOLVE_CLAUSE = |- ∀ c1 c2 : form -> bool, ∀ p : form, clause c1 ∧ clause c2 ==> clause (resolve p c1 c2)
  #|thm PRESPROOF_CLAUSE = |- ∀ hyps : (form -> bool) -> bool, ∀ cl : form -> bool, (∀ c : form -> bool, IN c hyps ==> clause c) ∧ presproof hyps cl ==> clause cl
  #|thm RESOLVE_MONO = |- ∀ c1 c2 c1' c2' : form -> bool, ∀ p : form, SUBSET c1 c1' ∧ SUBSET c2 c2' ==> SUBSET (resolve p c1 c2) (resolve p c1' c2')
  #|thm ppresproof_RULES = |- (∀ c : form -> bool, clause c ==> ppresproof (INSERT c EMPTY[form -> bool]) c) ∧ (∀ p : form, ∀ asm1 asm2 : (form -> bool) -> bool, ∀ c1 c2 : form -> bool, ppresproof asm1 c1 ∧ ppresproof asm2 c2 ∧ IN p c1 ∧ IN (`~~` p) c2 ==> ppresproof (UNION asm1 asm2) (resolve p c1 c2))
  #|thm ppresproof_INDUCT = |- ∀ ppresproof' : ((form -> bool) -> bool) -> (form -> bool) -> bool, (∀ c : form -> bool, clause c ==> ppresproof' (INSERT c EMPTY[form -> bool]) c) ∧ (∀ p : form, ∀ asm1 asm2 : (form -> bool) -> bool, ∀ c1 c2 : form -> bool, ppresproof' asm1 c1 ∧ ppresproof' asm2 c2 ∧ IN p c1 ∧ IN (`~~` p) c2 ==> ppresproof' (UNION asm1 asm2) (resolve p c1 c2)) ==> (∀ a0 : (form -> bool) -> bool, ∀ a1 : form -> bool, ppresproof a0 a1 ==> ppresproof' a0 a1)
  #|thm ppresproof_CASES = |- ∀ a0 : (form -> bool) -> bool, ∀ a1 : form -> bool, ppresproof a0 a1 <=> a0 = INSERT a1 EMPTY[form -> bool] ∧ clause a1 ∨ (∃ p : form, ∃ asm1 asm2 : (form -> bool) -> bool, ∃ c1 c2 : form -> bool, a0 = UNION asm1 asm2 ∧ a1 = resolve p c1 c2 ∧ ppresproof asm1 c1 ∧ ppresproof asm2 c2 ∧ IN p c1 ∧ IN (`~~` p) c2)
  #|thm PPRESPROOF = |- ∀ hyps : (form -> bool) -> bool, (∀ c : form -> bool, IN c hyps ==> clause c) ==> (∀ c : form -> bool, presproof hyps c <=> (∃ asm : (form -> bool) -> bool, SUBSET asm hyps ∧ ppresproof asm c))
  #|thm PPRESPROOF_CLAUSE = |- ∀ asm : (form -> bool) -> bool, ∀ cl : form -> bool, ppresproof asm cl ==> clause cl ∧ (∀ c : form -> bool, IN c asm ==> clause c)
  #|thm PPRESPROOF_CONSEQUENCE = |- ∀ asm : (form -> bool) -> bool, ∀ cl : form -> bool, ppresproof asm cl ==> (∀ d : form -> bool, psatisfies d (IMAGE interp asm) ==> pholds d (interp cl))
  #|thm PPRESPROOF_SOUND = |- ∀ asm : (form -> bool) -> bool, ppresproof asm EMPTY[form] ==> ¬psatisfiable (IMAGE interp asm)
  #|thm PPRESPROOF_ALLNEGATIVE = |- ∀ asm : (form -> bool) -> bool, ppresproof asm EMPTY[form] ==> (∃ c : form -> bool, IN c asm ∧ (∀ p : form, IN p c ==> negative p))
  #|thm lpresproof_RULES = |- ∀ hyps : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> lpresproof hyps (CONS cl NIL[form -> bool])) ∧ (∀ c1 c2 : form -> bool, ∀ lis : list(form -> bool), ∀ p : form, lpresproof hyps (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ IN p c1 ∧ IN (`~~` p) c2 ==> lpresproof hyps (CONS (resolve p c1 c2) (CONS c1 lis)))
  #|thm lpresproof_INDUCT = |- ∀ hyps : (form -> bool) -> bool, ∀ lpresproof' : list(form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> lpresproof' (CONS cl NIL[form -> bool])) ∧ (∀ c1 c2 : form -> bool, ∀ lis : list(form -> bool), ∀ p : form, lpresproof' (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ IN p c1 ∧ IN (`~~` p) c2 ==> lpresproof' (CONS (resolve p c1 c2) (CONS c1 lis))) ==> (∀ a : list(form -> bool), lpresproof hyps a ==> lpresproof' a)
  #|thm lpresproof_CASES = |- ∀ hyps : (form -> bool) -> bool, ∀ a : list(form -> bool), lpresproof hyps a <=> (∃ cl : form -> bool, a = CONS cl NIL[form -> bool] ∧ IN cl hyps) ∨ (∃ c1 c2 : form -> bool, ∃ lis : list(form -> bool), ∃ p : form, a = CONS (resolve p c1 c2) (CONS c1 lis) ∧ lpresproof hyps (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ IN p c1 ∧ IN (`~~` p) c2)
  #|thm LPRESPROOF_MONO = |- ∀ hyps hyps' : (form -> bool) -> bool, ∀ c : list(form -> bool), SUBSET hyps hyps' ∧ lpresproof hyps c ==> lpresproof hyps' c
  #|thm RESOLVE_SYM = |- ∀ c1 c2 : form -> bool, ∀ p : form, literal p ==> resolve (`~~` p) c1 c2 = resolve p c2 c1
  #|thm RESOLVE_TAUT_L = |- ∀ c1 c2 : form -> bool, ∀ p : form, clause c1 ∧ tautologous c1 ==> tautologous (resolve p c1 c2) ∨ SUBSET c2 (resolve p c1 c2)
  #|thm RESOLVE_TAUT_R = |- ∀ c1 c2 : form -> bool, ∀ p : form, clause c2 ∧ tautologous c2 ∧ literal p ==> tautologous (resolve p c1 c2) ∨ SUBSET c1 (resolve p c1 c2)
  #|thm SUBSET_TAUT = |- ∀ c1 c2 : form -> bool, tautologous c1 ∧ SUBSET c1 c2 ==> tautologous c2
  #|thm suffix = [s : '?1, lis : list('?1), cs : list('?1)] |- (suffix lis NIL['?1] <=> lis = NIL['?1]) ∧ (suffix lis (CONS s cs) <=> lis = CONS s cs ∨ suffix lis cs)
  #|thm SUFFIX_REFL = |- ∀ lis : list('?1), suffix lis lis
  #|thm SUFFIX_BUTLAST = |- ∀ l1 l2 : list('A), suffix l1 l2 ∧ ¬(l1 = NIL['A]) ==> LAST l1 = LAST l2
  #|thm SUFFIX_TRANS = |- ∀ l1 l2 l3 : list('?1), suffix l1 l2 ∧ suffix l2 l3 ==> suffix l1 l3
  #|thm SUFFIX_MEM = |- ∀ x : 'A, ∀ l lis : list('A), suffix (CONS x l) lis ==> MEM x lis
  #|thm SUFFIX_CONS = |- ∀ x : '?1, ∀ l1 l2 : list('?1), suffix l1 l2 ==> suffix l1 (CONS x l2)
  #|thm SUFFIX_LENGTH = |- ∀ l1 l2 : list('?1), suffix l1 l2 ==> LENGTH l1 <= LENGTH l2
  #|thm NOT_SUFFIX_TAIL = |- ∀ x : '?1, ∀ l : list('?1), ¬suffix (CONS x l) l
  #|thm SUFFIX_ANTISYM = |- ∀ l1 l2 : list('?1), suffix l1 l2 ∧ suffix l2 l1 ==> l1 = l2
  #|thm NEGATE_LITERAL = |- ∀ q : form, literal q ==> literal (`~~` q)
  #|thm SYMMETRY_LEMMA_1 = [Q : form -> ('?1 -> bool) -> '?2 -> ('?1 -> bool) -> '?2 -> bool, P : form -> ('?1 -> bool) -> '?2 -> ('?1 -> bool) -> '?2 -> '?1 -> bool] |- (∀ q : form, ∀ basm : '?1 -> bool, ∀ B : '?2, ∀ casm : '?1 -> bool, ∀ C : '?2, ∀ c : '?1, literal q ==> (P q basm B casm C c <=> P (`~~` q) casm C basm B c)) ∧ (∀ q : form, ∀ basm : '?1 -> bool, ∀ B : '?2, ∀ casm : '?1 -> bool, ∀ C : '?2, literal q ==> (Q q basm B casm C <=> Q (`~~` q) casm C basm B)) ∧ (∀ q : form, ∀ basm : '?1 -> bool, ∀ B : '?2, ∀ casm : '?1 -> bool, ∀ C : '?2, Q q basm B casm C ==> literal q ==> (∀ c : '?1, IN c basm ==> P q basm B casm C c)) ==> (∀ q : form, ∀ basm : '?1 -> bool, ∀ B : '?2, ∀ casm : '?1 -> bool, ∀ C : '?2, Q q basm B casm C ==> literal q ==> (∀ c : '?1, IN c (UNION basm casm) ==> P q basm B casm C c))
  #|thm SYMMETRY_LEMMA_2 = [P : form -> form -> '?1 -> (form -> bool) -> '?1 -> (form -> bool) -> '?2 -> '?3 -> '?4 -> bool] |- (∀ p q : form, ∀ basm : '?1, ∀ B : form -> bool, ∀ casm : '?1, ∀ C : form -> bool, ∀ main : '?2, ∀ aasm : '?3, ∀ A : '?4, literal q ==> (P p q basm B casm C main aasm A <=> P p (`~~` q) casm C basm B main aasm A)) ∧ (∀ p q : form, ∀ basm : '?1, ∀ B : form -> bool, ∀ casm : '?1, ∀ C : form -> bool, ∀ main : '?2, ∀ aasm : '?3, ∀ A : '?4, IN (`~~` p) B ==> literal q ==> P p q basm B casm C main aasm A) ==> (∀ p q : form, ∀ basm : '?1, ∀ B : form -> bool, ∀ casm : '?1, ∀ C : form -> bool, ∀ main : '?2, ∀ aasm : '?3, ∀ A : '?4, IN (`~~` p) B ∨ IN (`~~` p) C ==> literal q ==> P p q basm B casm C main aasm A)
  #|thm LINEARIZATION = |- ∀ asm : (form -> bool) -> bool, ∀ cl : form -> bool, ppresproof asm cl ==> (∀ c : form -> bool, IN c asm ==> (∃ cl' : form -> bool, ∃ lis : list(form -> bool), lpresproof asm (CONS cl' lis) ∧ SUBSET cl' cl ∧ LAST (CONS cl' lis) = c))
  #|thm lresproof_RULES = |- ∀ hyps : (form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> lresproof hyps (CONS cl NIL[form -> bool])) ∧ (∀ c1 c2 : form -> bool, ∀ lis : list(form -> bool), ∀ cl : form -> bool, lresproof hyps (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ isaresolvent cl (c1, c2) ==> lresproof hyps (CONS cl (CONS c1 lis)))
  #|thm lresproof_INDUCT = |- ∀ hyps : (form -> bool) -> bool, ∀ lresproof' : list(form -> bool) -> bool, (∀ cl : form -> bool, IN cl hyps ==> lresproof' (CONS cl NIL[form -> bool])) ∧ (∀ c1 c2 : form -> bool, ∀ lis : list(form -> bool), ∀ cl : form -> bool, lresproof' (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ isaresolvent cl (c1, c2) ==> lresproof' (CONS cl (CONS c1 lis))) ==> (∀ a : list(form -> bool), lresproof hyps a ==> lresproof' a)
  #|thm lresproof_CASES = |- ∀ hyps : (form -> bool) -> bool, ∀ a : list(form -> bool), lresproof hyps a <=> (∃ cl : form -> bool, a = CONS cl NIL[form -> bool] ∧ IN cl hyps) ∨ (∃ c1 c2 : form -> bool, ∃ lis : list(form -> bool), ∃ cl : form -> bool, a = CONS cl (CONS c1 lis) ∧ lresproof hyps (CONS c1 lis) ∧ (IN c2 hyps ∨ MEM c2 lis) ∧ isaresolvent cl (c1, c2))
  #|thm ALL2_BUTLAST = |- ∀ P : 'A -> 'A -> bool, ∀ l1 l2 : list('A), ¬(l1 = NIL['A]) ∧ ALL2 P l1 l2 ==> P (LAST l1) (LAST l2)
  #|thm ALL2_MEM = [P : '?1 -> '?2 -> bool, x : '?1] |- ∀ l1 : list('?1), ∀ l2 : list('?2), ALL2 P l1 l2 ∧ MEM x l1 ==> (∃ y : '?2, MEM y l2 ∧ P x y)
  #|thm LRESPROOF_CLAUSE = |- ∀ hyps : (form -> bool) -> bool, (∀ c : form -> bool, IN c hyps ==> clause c) ==> (∀ lis : list(form -> bool), lresproof hyps lis ==> ALL clause lis)
  #|thm LINEAR_RESOLUTION_COMPLETE = [hyps : (form -> bool) -> bool] |- (∀ cl : form -> bool, IN cl hyps ==> clause cl) ∧ ¬(∃ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language (IMAGE interp hyps)) M ∧ ¬(Dom M = EMPTY[term]) ∧ satisfies M (IMAGE interp hyps)) ==> (∃ lis : list(form -> bool), lresproof hyps (CONS EMPTY[form] lis) ∧ (∀ p : form, IN p (LAST (CONS EMPTY[form] lis)) ==> negative p))
  #|
  #|state pair_def (|- suffix['?1] = `@` (λ suffix : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> list('?1) -> list('?1) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ lis : list('?1), suffix _v1 lis NIL['?1] <=> lis = NIL['?1]) ∧ (∀ s : '?1, ∀ lis cs : list('?1), suffix _v1 lis (CONS s cs) <=> lis = CONS s cs ∨ suffix _v1 lis cs)) (115, 117, 102, 102, 105, 120))
  #|state spec ["suffix"] (|- ∃ suffix : list('?1) -> list('?1) -> bool, (∀ lis : list('?1), suffix lis NIL['?1] <=> lis = NIL['?1]) ∧ (∀ s : '?1, ∀ lis cs : list('?1), suffix lis (CONS s cs) <=> lis = CONS s cs ∨ suffix lis cs)) => (|- (∀ lis : list('?1), suffix lis NIL['?1] <=> lis = NIL['?1]) ∧ (∀ s : '?1, ∀ lis cs : list('?1), suffix lis (CONS s cs) <=> lis = CONS s cs ∨ suffix lis cs))
  #|state ind_def ppresproof_RULES ppresproof_INDUCT ppresproof_CASES
  #|state ind_def lpresproof_RULES lpresproof_INDUCT lpresproof_CASES
  #|state ind_def lresproof_RULES lresproof_INDUCT lresproof_CASES

///|
fn init {
  @theory.register_interface("Logic/linear", theory_interface)
}
