// Checked-in human-readable theory interface for Logic/canon.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/logic_canon`.

///|
pub let theory_interface : String =
  #|theory "Logic/canon"
  #|
  #|const terms : (prod(num, num) -> bool) -> term -> bool
  #|const canonical : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)) -> bool
  #|const prop_of_model : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)) -> (num -> '?1) -> form -> bool
  #|const canon_of_prop : prod(prod(num, num) -> bool, prod(num, num) -> bool) -> (form -> bool) -> prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))
  #|const term_of_num : num -> term
  #|const LOWMOD : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)) -> prod(num -> bool, prod(num -> list(num) -> num, num -> list(num) -> bool))
  #|
  #|def terms = (λ fns : prod(num, num) -> bool, λ a : term, ∀ terms' : term -> bool, (∀ a : term, (∃ x : num, a = V x) ∨ (∃ f : num, ∃ l : list(term), a = Fn f l ∧ IN (f, LENGTH l) fns ∧ ALL terms' l) ==> terms' a) ==> terms' a)
  #|def canonical = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), λ _v2 : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), Dom _v2 = terms (FST _v1) ∧ (∀ f : num, Fun _v2 f = Fn f))
  #|def prop_of_model['?1] = (λ _v1 : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), λ _v2 : num -> '?1, λ _v3 : form, holds _v1 _v2 _v3)
  #|def canon_of_prop = (λ _v1 : prod(prod(num, num) -> bool, prod(num, num) -> bool), λ _v2 : form -> bool, (terms (FST _v1), Fn, λ p : num, λ l : list(term), _v2 (Atom p l)))
  #|def term_of_num = (λ _v1 : num, `@` (λ t : term, num_of_term t = _v1))
  #|def LOWMOD = (λ _v1 : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), (GSPEC (λ `GEN%PVAR%1` : num, ∃ t : term, SETSPEC `GEN%PVAR%1` (IN t (Dom _v1)) (num_of_term t)), λ g : num, λ zs : list(num), num_of_term (Fun _v1 g (MAP term_of_num zs)), λ p : num, λ zs : list(num), Pred _v1 p (MAP term_of_num zs)))
  #|
  #|thm terms_RULES = |- ∀ fns : prod(num, num) -> bool, (∀ x : num, terms fns (V x)) ∧ (∀ f : num, ∀ l : list(term), IN (f, LENGTH l) fns ∧ ALL (terms fns) l ==> terms fns (Fn f l))
  #|thm terms_INDUCT = |- ∀ fns : prod(num, num) -> bool, ∀ terms' : term -> bool, (∀ x : num, terms' (V x)) ∧ (∀ f : num, ∀ l : list(term), IN (f, LENGTH l) fns ∧ ALL terms' l ==> terms' (Fn f l)) ==> (∀ a : term, terms fns a ==> terms' a)
  #|thm terms_CASES = |- ∀ fns : prod(num, num) -> bool, ∀ a : term, terms fns a <=> (∃ x : num, a = V x) ∨ (∃ f : num, ∃ l : list(term), a = Fn f l ∧ IN (f, LENGTH l) fns ∧ ALL (terms fns) l)
  #|thm STUPID_CANONDOM_LEMMA = [L : prod(prod(num, num) -> bool, '?1)] |- ∀ t : term, IN t (terms (FST L)) ==> SUBSET (functions_term t) (FST L)
  #|thm FINITE_SUBSET_INSTANCE = [s : form -> bool, P : (num -> term) -> bool] |- ∀ t' : form -> bool, FINITE t' ==> SUBSET t' (GSPEC (λ `GEN%PVAR%1` : form, ∃ v : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%1` (P v ∧ IN p s) (formsubst v p))) ==> (∃ t : form -> bool, FINITE t ∧ SUBSET t s ∧ SUBSET t' (GSPEC (λ `GEN%PVAR%2` : form, ∃ v : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%2` (P v ∧ IN p t) (formsubst v p))))
  #|thm FINITE_SUBSET_SKOLEM = |- ∀ s u : form -> bool, FINITE u ==> SUBSET u (GSPEC (λ `GEN%PVAR%1` : form, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p s) (SKOLEM p))) ==> (∃ t : form -> bool, FINITE t ∧ SUBSET t s ∧ u = GSPEC (λ `GEN%PVAR%2` : form, ∃ p : form, SETSPEC `GEN%PVAR%2` (IN p t) (SKOLEM p)))
  #|thm VALUATION_EXISTS = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ¬(Dom M = EMPTY['A]) ==> (∃ v : num -> 'A, valuation M v)
  #|thm HOLDS_ITLIST_EXISTS = [p : form] |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ xs : list(num), ∀ v : num -> 'A, holds M v (ITLIST `??` xs p) <=> (∃ as_ : list('A), LENGTH as_ = LENGTH xs ∧ ALL (Dom M) as_ ∧ holds M (ITLIST valmod[num, 'A] (REVERSE (MAP2 (λ x : num, λ a : 'A, (x, a)) xs as_)) v) p)
  #|thm canonical = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), canonical L M <=> Dom M = terms (FST L) ∧ (∀ f : num, Fun M f = Fn f)
  #|thm prop_of_model = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, ∀ p : num, ∀ l : list(term), prop_of_model M v (Atom p l) <=> holds M v (Atom p l)
  #|thm canon_of_prop = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ d : form -> bool, canon_of_prop L d = (terms (FST L), Fn, λ p : num, λ l : list(term), d (Atom p l))
  #|thm PHOLDS_PROP_OF_MODEL = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1] |- ∀ p : form, qfree p ==> (pholds (prop_of_model M v) p <=> holds M v p)
  #|thm PROP_OF_CANON_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool] |- ∀ p : num, ∀ l : list(term), prop_of_model (canon_of_prop L d) V (Atom p l) <=> d (Atom p l)
  #|thm HOLDS_CANON_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool] |- ∀ p : form, qfree p ==> (holds (canon_of_prop L d) V p <=> pholds d p)
  #|thm HOLDS_CANON_OF_PROP_GENERAL = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool, v : num -> term, p : form] |- qfree p ==> (holds (canon_of_prop L d) v p <=> pholds d (formsubst v p))
  #|thm CANONICAL_CANON_OF_PROP = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool)] |- ∀ d : form -> bool, canonical L (canon_of_prop L d)
  #|thm INTERPRETATION_CANON_OF_PROP = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ d : form -> bool, interpretation L (canon_of_prop L d)
  #|thm PROP_VALID_IMP_FOL_VALID = |- ∀ p : form, qfree p ∧ (∀ d : form -> bool, pholds d p) ==> (∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ v : num -> '?1, holds M v p)
  #|thm FOL_VALID_IMP_PROP_VALID = |- ∀ p : form, qfree p ∧ (∀ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), ∀ v : num -> term, canonical (language (INSERT p EMPTY[form])) C ==> holds C v p) ==> (∀ d : form -> bool, pholds d p)
  #|thm SATISFIES_PSATISFIES = [M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), v : num -> '?1, s : form -> bool] |- (∀ p : form, IN p s ==> qfree p) ∧ satisfies M s ∧ valuation M v ==> psatisfies (prop_of_model M v) s
  #|thm PSATISFIES_INSTANCES = [L : prod(prod(num, num) -> bool, prod(num, num) -> bool), d : form -> bool, s : form -> bool] |- (∀ p : form, IN p s ==> qfree p) ∧ psatisfies d (GSPEC (λ `GEN%PVAR%1` : form, ∃ v : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%1` ((∀ x : num, IN (v x) (terms (FST L))) ∧ IN p s) (formsubst v p))) ==> satisfies (canon_of_prop L d) s
  #|thm SATISFIES_INSTANCES = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ s t : form -> bool, interpretation (language t) M ==> (satisfies M (GSPEC (λ `GEN%PVAR%1` : form, ∃ i : num -> term, ∃ p : form, SETSPEC `GEN%PVAR%1` (IN p s ∧ (∀ x : num, IN (i x) (terms (FST (language t))))) (formsubst i p))) <=> satisfies M s)
  #|thm COMPACT_CANON_QFREE = [ss : form -> bool, s : form -> bool] |- (∀ p : form, IN p s ==> qfree p) ∧ (∀ t : form -> bool, FINITE t ∧ SUBSET t s ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language ss) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t)) ==> (∃ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language ss) C ∧ canonical (language ss) C ∧ satisfies C s)
  #|thm INTERPRETATION_RESTRICTLANGUAGE = |- ∀ M : prod('?1 -> bool, prod(num -> list('?1) -> '?1, num -> list('?1) -> bool)), ∀ s t : form -> bool, SUBSET t s ∧ interpretation (language s) M ==> interpretation (language t) M
  #|thm INTERPRETATION_EXTENDLANGUAGE = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ s t : form -> bool, interpretation (language t) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t ==> (∃ M' : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), Dom M' = Dom M ∧ Pred M' = Pred M ∧ interpretation (language s) M' ∧ satisfies M' t)
  #|thm COMPACT_LS = [s : form -> bool] |- (∀ t : form -> bool, FINITE t ∧ SUBSET t s ==> (∃ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ satisfies M t)) ==> (∃ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language s) C ∧ ¬(Dom C = EMPTY[term]) ∧ satisfies C s)
  #|thm CANON = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ s : form -> bool, interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ (∀ p : form, IN p s ==> qfree p) ∧ satisfies M s ==> (∃ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation (language s) C ∧ ¬(Dom C = EMPTY[term]) ∧ satisfies C s)
  #|thm term_of_num = |- ∀ n : num, term_of_num n = `@` (λ t : term, num_of_term t = n)
  #|thm TERM_OF_NUM = [t : term] |- term_of_num (num_of_term t) = t
  #|thm LOWMOD = |- ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), LOWMOD M = (GSPEC (λ `GEN%PVAR%1` : num, ∃ t : term, SETSPEC `GEN%PVAR%1` (IN t (Dom M)) (num_of_term t)), λ g : num, λ zs : list(num), num_of_term (Fun M g (MAP term_of_num zs)), λ p : num, λ zs : list(num), Pred M p (MAP term_of_num zs))
  #|thm LOWMOD_DOM_EMPTY = [M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))] |- Dom (LOWMOD M) = EMPTY[num] <=> Dom M = EMPTY[term]
  #|thm LOWMOD_TERMVAL = [M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))] |- ∀ v : num -> num, valuation (LOWMOD M) v ==> (∀ t : term, termval (LOWMOD M) v t = num_of_term (termval M (o term_of_num v) t))
  #|thm LOWMOD_HOLDS = [M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool))] |- ∀ p : form, ∀ v : num -> num, valuation (LOWMOD M) v ==> (holds (LOWMOD M) v p <=> holds M (o term_of_num v) p)
  #|thm LOWMOD_INTERPRETATION = |- ∀ L : prod(prod(num, num) -> bool, prod(num, num) -> bool), ∀ M : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), interpretation L (LOWMOD M) <=> interpretation L M
  #|thm LS = |- ∀ M : prod('A -> bool, prod(num -> list('A) -> 'A, num -> list('A) -> bool)), ∀ s : form -> bool, interpretation (language s) M ∧ ¬(Dom M = EMPTY['A]) ∧ (∀ p : form, IN p s ==> qfree p) ∧ satisfies M s ==> (∃ N : prod(num -> bool, prod(num -> list(num) -> num, num -> list(num) -> bool)), interpretation (language s) N ∧ ¬(Dom N = EMPTY[num]) ∧ satisfies N s)
  #|thm UNIFORMITY = [xs : list(num), p : form] |- qfree p ∧ (∀ C : prod(term -> bool, prod(num -> list(term) -> term, num -> list(term) -> bool)), ∀ v : num -> term, ¬(Dom C = EMPTY[term]) ∧ valuation C v ==> holds C v (ITLIST `??` xs p)) ==> (∃ is_ : list(num -> term), (∀ i : num -> term, ∀ x : num, MEM i is_ ==> terms (FST (language (INSERT p EMPTY[form]))) (i x)) ∧ (∀ d : form -> bool, pholds d (ITLIST `||` (MAP (λ i : num -> term, formsubst i p) is_) False)))
  #|
  #|state pair_def canonical
  #|state pair_def prop_of_model
  #|state pair_def canon_of_prop
  #|state pair_def term_of_num
  #|state pair_def LOWMOD
  #|state ind_def terms_RULES terms_INDUCT terms_CASES

///|
fn init {
  @theory.register_interface("Logic/canon", theory_interface)
}
