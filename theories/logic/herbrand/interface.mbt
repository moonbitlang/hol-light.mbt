// Checked-in human-readable theory interface for Logic/herbrand.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/herbrand`.

///|
pub let theory_interface : String =
  #|theory "Logic/herbrand"
  #|
  #|const herbase : (prod(num, num) -> bool) -> term -> bool
  #|const herbrand : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)) -> bool
  #|const herbrand_of_prop : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> (form -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))
  #|
  #|def herbase = (λ fns : prod(num, num) -> bool, λ a : term, ∀ herbase' : term -> bool, (∀ a : term, a = V 0 ∧ ¬(∃ c : num, IN (c, 0) fns) ∨ (∃ f : num, ∃ l : list(term), a = Fn f l ∧ IN (f, LENGTH l) fns ∧ ALL herbase' l) ==> herbase' a) ==> herbase' a)
  #|def herbrand = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), λ _v2 : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom _v2 = herbase (FST _v1) ∧ (∀ f : num, Fun _v2 f = Fn f))
  #|def herbrand_of_prop = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), λ _v2 : form -> bool, (herbase (FST _v1), Fn, λ p : num, λ l : list(term), _v2 (Atom p l)))
  #|
  #|thm herbase_RULES = |- ∀ fns : prod(num, num) -> bool, (¬(∃ c : num, IN (c, 0) fns) ==> herbase fns (V 0)) ∧ (∀ f : num, ∀ l : list(term), IN (f, LENGTH l) fns ∧ ALL (herbase fns) l ==> herbase fns (Fn f l))
  #|thm herbase_INDUCT = |- ∀ fns : prod(num, num) -> bool, ∀ herbase' : term -> bool, (¬(∃ c : num, IN (c, 0) fns) ==> herbase' (V 0)) ∧ (∀ f : num, ∀ l : list(term), IN (f, LENGTH l) fns ∧ ALL herbase' l ==> herbase' (Fn f l)) ==> (∀ a : term, herbase fns a ==> herbase' a)
  #|thm herbase_CASES = |- ∀ fns : prod(num, num) -> bool, ∀ a : term, herbase fns a <=> a = V 0 ∧ ¬(∃ c : num, IN (c, 0) fns) ∨ (∃ f : num, ∃ l : list(term), a = Fn f l ∧ IN (f, LENGTH l) fns ∧ ALL (herbase fns) l)
  #|thm herbrand = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), herbrand L M <=> Dom M = herbase (FST L) ∧ (∀ f : num, Fun M f = Fn f)
  #|thm HERBRAND_INTERPRETATION = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), herbrand L M ==> interpretation L M
  #|thm HERBASE_FUNCTIONS = |- ∀ fns : prod(num, num) -> bool, ∀ t : term, IN t (herbase fns) ==> SUBSET (functions_term t) fns
  #|thm HERBASE_NONEMPTY = |- ∀ fns : prod(num, num) -> bool, ∃ t : term, IN t (herbase fns)
  #|thm HERBRAND_NONEMPTY = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), herbrand L M ==> ¬(Dom M = EMPTY[term])
  #|thm herbrand_of_prop = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ d : form -> bool, herbrand_of_prop L d = (herbase (FST L), Fn, λ p : num, λ l : list(term), d (Atom p l))
  #|thm PROP_OF_HERBRAND_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool] |- ∀ p : num, ∀ l : list(term), prop_of_model (herbrand_of_prop L d) V (Atom p l) <=> d (Atom p l)
  #|thm HOLDS_HERBRAND_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool] |- ∀ p : form, qfree p ==> (holds (herbrand_of_prop L d) V p <=> pholds d p)
  #|thm HOLDS_HERBRAND_OF_PROP_GENERAL = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool, v : num -> term, p : form] |- qfree p ==> (holds (herbrand_of_prop L d) v p <=> pholds d (formsubst v p))
  #|thm HERBRAND_HERBRAND_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool)] |- ∀ d : form -> bool, herbrand L (herbrand_of_prop L d)
  #|thm INTERPRETATION_HERBRAND_OF_PROP = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ d : form -> bool, interpretation L (herbrand_of_prop L d)
  #|thm PSATISFIES_HERBRAND_INSTANCES = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool, s : form -> bool] |- (∀ p : form, IN p s ==> qfree p) ∧ psatisfies d (GSPEC (λ `GEN%PVAR%1` : form, ∃ v : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%1` ((∀ x : num, IN (v x) (herbase (FST L))) ∧ IN p s) (formsubst v p))) ==> satisfies (herbrand_of_prop L d) s
  #|thm SATISFIES_SUBSET = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ s t : form -> bool, SUBSET s t ∧ satisfies M t ==> satisfies M s
  #|thm HERBASE_SUBSET_TERMS = [fns : prod(num, num) -> bool] |- ∀ t : term, IN t (herbase fns) ==> IN t (terms fns)
  #|thm HERBRAND_THEOREM = |- ∀ s : form -> bool, (∀ p : form, IN p s ==> qfree p) ==> ((∃ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY[term]) ∧ satisfies M s) <=> (∃ d : form -> bool, psatisfies d (GSPEC (λ `GEN%PVAR%1` : form, ∃ v : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%1` ((∀ x : num, IN (v x) (herbase (functions s))) ∧ IN p s) (formsubst v p)))))
  #|
  #|state pair_def herbrand
  #|state pair_def herbrand_of_prop
  #|state ind_def herbase_RULES herbase_INDUCT herbase_CASES

///|
fn init {
  @theory.register_interface("Logic/herbrand", theory_interface)
}
