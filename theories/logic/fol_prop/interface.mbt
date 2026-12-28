// Checked-in human-readable theory interface for Logic/fol_prop.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/fol_prop`.

///|
pub let theory_interface : String =
  #|theory "Logic/fol_prop"
  #|
  #|const pholds : (form -> bool) -> form -> bool
  #|const psatisfies : (form -> bool) -> (form -> bool) -> bool
  #|const psatisfiable : (form -> bool) -> bool
  #|const finsat : (form -> bool) -> bool
  #|
  #|def pholds = `@` (λ pholds : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> (form -> bool) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ v : form -> bool, pholds _v1 v False <=> F) ∧ (∀ v : form -> bool, ∀ p : num, ∀ l : list(term), pholds _v1 v (Atom p l) <=> v (Atom p l)) ∧ (∀ q : form, ∀ v : form -> bool, ∀ r : form, pholds _v1 v (`-->` q r) <=> pholds _v1 v q ==> pholds _v1 v r) ∧ (∀ v : form -> bool, ∀ x : num, ∀ q : form, pholds _v1 v (`!!` x q) <=> v (`!!` x q))) (112, 104, 111, 108, 100, 115)
  #|def psatisfies = (λ _v1 _v2 : form -> bool, ∀ p : form, IN p _v2 ==> pholds _v1 p)
  #|def psatisfiable = (λ _v1 : form -> bool, ∃ v : form -> bool, ∀ p : form, IN p _v1 ==> pholds v p)
  #|def finsat = (λ _v1 : form -> bool, ∀ B : form -> bool, SUBSET B _v1 ∧ FINITE B ==> psatisfiable B)
  #|
  #|thm pholds = [p : num, l : list(term), r : form, v : form -> bool, x : num, q : form] |- (pholds v False <=> F) ∧ (pholds v (Atom p l) <=> v (Atom p l)) ∧ (pholds v (`-->` q r) <=> pholds v q ==> pholds v r) ∧ (pholds v (`!!` x q) <=> v (`!!` x q))
  #|thm PHOLDS = [p : num, l : list(term), q : form, v : form -> bool, r : form] |- (pholds v False <=> F) ∧ (pholds v True <=> T) ∧ (pholds v (Atom p l) <=> v (Atom p l)) ∧ (pholds v (Not q) <=> ¬pholds v q) ∧ (pholds v (`||` q r) <=> pholds v q ∨ pholds v r) ∧ (pholds v (`&&` q r) <=> pholds v q ∧ pholds v r) ∧ (pholds v (`-->` q r) <=> pholds v q ==> pholds v r) ∧ (pholds v (`<->` q r) <=> pholds v q <=> pholds v r)
  #|thm psatisfies = |- ∀ s v : form -> bool, psatisfies v s <=> (∀ p : form, IN p s ==> pholds v p)
  #|thm psatisfiable = |- ∀ s : form -> bool, psatisfiable s <=> (∃ v : form -> bool, ∀ p : form, IN p s ==> pholds v p)
  #|thm PSATISFIABLE_MONO = |- ∀ A B : form -> bool, psatisfiable A ∧ SUBSET B A ==> psatisfiable B
  #|thm finsat = |- ∀ A : form -> bool, finsat A <=> (∀ B : form -> bool, SUBSET B A ∧ FINITE B ==> psatisfiable B)
  #|thm FINSAT_MONO = |- ∀ A B : form -> bool, finsat A ∧ SUBSET B A ==> finsat B
  #|thm SATISFIABLE_MONO = |- ∀ A B : form -> bool, psatisfiable A ∧ SUBSET B A ==> psatisfiable B
  #|thm FINSAT_SATISFIABLE = [B : form -> bool] |- psatisfiable B ==> finsat B
  #|thm FINSAT_MAX = |- ∀ A : form -> bool, finsat A ==> (∃ B : form -> bool, SUBSET A B ∧ finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B))
  #|thm FINSAT_EXTEND = [p : form, B : form -> bool] |- finsat B ==> finsat (INSERT p B) ∨ finsat (INSERT (Not p) B)
  #|thm FINSAT_MAX_COMPLETE = [B : form -> bool] |- finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B) ==> (∀ p : form, IN p B ∨ IN (Not p) B)
  #|thm FINSAT_MAX_COMPLETE_STRONG = [B : form -> bool] |- finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B) ==> (∀ p : form, IN (Not p) B <=> ¬IN p B)
  #|thm FINSAT_DEDUCTION = [B : form -> bool] |- finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B) ==> (∀ p : form, IN p B <=> (∃ A : form -> bool, FINITE A ∧ SUBSET A B ∧ (∀ v : form -> bool, (∀ q : form, IN q A ==> pholds v q) ==> pholds v p)))
  #|thm FINSAT_MAX_CONSISTENT = [B : form -> bool] |- finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B) ==> ¬IN False B
  #|thm FINSAT_MAX_HOMO = [B : form -> bool] |- finsat B ∧ (∀ C : form -> bool, SUBSET B C ∧ finsat C ==> C = B) ==> (∀ p q : form, IN (`-->` p q) B <=> IN p B ==> IN q B)
  #|thm COMPACT_PROP = [A : form -> bool] |- (∀ B : form -> bool, FINITE B ∧ SUBSET B A ==> (∃ d : form -> bool, ∀ r : form, IN r B ==> pholds d r)) ==> (∃ d : form -> bool, ∀ r : form, IN r A ==> pholds d r)
  #|thm COMPACT_PROP_ALT = |- ∀ A : form -> bool, (∀ d : form -> bool, ∃ p : form, IN p A ∧ pholds d p) ==> (∃ B : form -> bool, FINITE B ∧ SUBSET B A ∧ (∀ d : form -> bool, ∃ p : form, IN p B ∧ pholds d p))
  #|thm FINITE_DISJ_LEMMA = |- ∀ A : form -> bool, FINITE A ==> (∃ ps : list(form), ALL (λ p : form, IN p A) ps ∧ (∀ d : form -> bool, pholds d (ITLIST `||` ps False) <=> (∃ p : form, IN p A ∧ pholds d p)))
  #|thm COMPACT_DISJ = |- ∀ A : form -> bool, (∀ d : form -> bool, ∃ p : form, IN p A ∧ pholds d p) ==> (∃ ps : list(form), ALL (λ p : form, IN p A) ps ∧ (∀ d : form -> bool, pholds d (ITLIST `||` ps False)))
  #|
  #|state pair_def (|- pholds = `@` (λ pholds : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> (form -> bool) -> form -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ v : form -> bool, pholds _v1 v False <=> F) ∧ (∀ v : form -> bool, ∀ p : num, ∀ l : list(term), pholds _v1 v (Atom p l) <=> v (Atom p l)) ∧ (∀ q : form, ∀ v : form -> bool, ∀ r : form, pholds _v1 v (`-->` q r) <=> pholds _v1 v q ==> pholds _v1 v r) ∧ (∀ v : form -> bool, ∀ x : num, ∀ q : form, pholds _v1 v (`!!` x q) <=> v (`!!` x q))) (112, 104, 111, 108, 100, 115))
  #|state pair_def psatisfies
  #|state pair_def psatisfiable
  #|state pair_def finsat
  #|state spec ["pholds"] (|- ∃ pholds : (form -> bool) -> form -> bool, (∀ v : form -> bool, pholds v False <=> F) ∧ (∀ v : form -> bool, ∀ p : num, ∀ l : list(term), pholds v (Atom p l) <=> v (Atom p l)) ∧ (∀ q : form, ∀ v : form -> bool, ∀ r : form, pholds v (`-->` q r) <=> pholds v q ==> pholds v r) ∧ (∀ v : form -> bool, ∀ x : num, ∀ q : form, pholds v (`!!` x q) <=> v (`!!` x q))) => (|- (∀ v : form -> bool, pholds v False <=> F) ∧ (∀ v : form -> bool, ∀ p : num, ∀ l : list(term), pholds v (Atom p l) <=> v (Atom p l)) ∧ (∀ q : form, ∀ v : form -> bool, ∀ r : form, pholds v (`-->` q r) <=> pholds v q ==> pholds v r) ∧ (∀ v : form -> bool, ∀ x : num, ∀ q : form, pholds v (`!!` x q) <=> v (`!!` x q)))

///|
fn init {
  @theory.register_interface("Logic/fol_prop", theory_interface)
}
