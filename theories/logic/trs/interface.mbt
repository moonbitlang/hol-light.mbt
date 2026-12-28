// Checked-in human-readable theory interface for Logic/trs.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/logic/trs`.

///|
pub let theory_interface : String =
  #|theory "Logic/trs"
  #|
  #|const TRS : (prod(term, term) -> bool) -> term -> term -> bool
  #|
  #|def TRS = (λ rws : prod(term, term) -> bool, λ a0 a1 : term, ∀ TRS' : term -> term -> bool, (∀ a0 a1 : term, (∃ i : num -> term, ∃ l r : term, a0 = termsubst i l ∧ a1 = termsubst i r ∧ IN (l, r) rws) ∨ (∃ s t : term, ∃ f : num, ∃ largs rargs : list(term), a0 = Fn f (APPEND largs (CONS s rargs)) ∧ a1 = Fn f (APPEND largs (CONS t rargs)) ∧ TRS' s t) ==> TRS' a0 a1) ==> TRS' a0 a1)
  #|
  #|thm TRS_RULES = |- ∀ rws : prod(term, term) -> bool, (∀ i : num -> term, ∀ l r : term, IN (l, r) rws ==> TRS rws (termsubst i l) (termsubst i r)) ∧ (∀ s t : term, ∀ f : num, ∀ largs rargs : list(term), TRS rws s t ==> TRS rws (Fn f (APPEND largs (CONS s rargs))) (Fn f (APPEND largs (CONS t rargs))))
  #|thm TRS_INDUCT = |- ∀ rws : prod(term, term) -> bool, ∀ TRS' : term -> term -> bool, (∀ i : num -> term, ∀ l r : term, IN (l, r) rws ==> TRS' (termsubst i l) (termsubst i r)) ∧ (∀ s t : term, ∀ f : num, ∀ largs rargs : list(term), TRS' s t ==> TRS' (Fn f (APPEND largs (CONS s rargs))) (Fn f (APPEND largs (CONS t rargs)))) ==> (∀ a0 a1 : term, TRS rws a0 a1 ==> TRS' a0 a1)
  #|thm TRS_CASES = |- ∀ rws : prod(term, term) -> bool, ∀ a0 a1 : term, TRS rws a0 a1 <=> (∃ i : num -> term, ∃ l r : term, a0 = termsubst i l ∧ a1 = termsubst i r ∧ IN (l, r) rws) ∨ (∃ s t : term, ∃ f : num, ∃ largs rargs : list(term), a0 = Fn f (APPEND largs (CONS s rargs)) ∧ a1 = Fn f (APPEND largs (CONS t rargs)) ∧ TRS rws s t)
  #|thm `CONVERGENT_MODIFY_LEMMA#v1` = |- ∀ R S : 'A -> 'A -> bool, SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, S x y ==> TC R x y) ∧ (∀ x y : 'A, R x y ==> (∃ y' : 'A, S x y')) ==> (∀ y : 'A, NORMAL R y ==> (∀ x : 'A, RTC R x y ==> RTC S x y))
  #|thm CONVERGENT_MODIFY = |- ∀ R S : 'A -> 'A -> bool, SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, S x y ==> TC R x y) ∧ (∀ x y : 'A, R x y ==> (∃ y' : 'A, S x y')) ==> SN S ∧ CR (RTC S)
  #|thm EQUIVALENT_JOINABLE_MODIFY = |- ∀ R S : 'A -> 'A -> bool, SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, S x y ==> TC R x y) ∧ (∀ x y : 'A, R x y ==> (∃ y' : 'A, S x y')) ==> (∀ x y : 'A, JOINABLE S x y <=> JOINABLE R x y)
  #|thm EQUIVALENT_RSTC_MODIFY = |- ∀ R S : 'A -> 'A -> bool, SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, S x y ==> TC R x y) ∧ (∀ x y : 'A, R x y ==> (∃ y' : 'A, S x y')) ==> (∀ x y : 'A, RSTC S x y <=> RSTC R x y)
  #|thm EQUIVALENT_MODIFY = |- ∀ R S : 'A -> 'A -> bool, SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, S x y ==> TC R x y) ∧ (∀ x y : 'A, R x y ==> (∃ y' : 'A, S x y')) ==> SN S ∧ CR (RTC S) ∧ (∀ x y : 'A, RSTC S x y <=> RSTC R x y)
  #|thm EQUIVALENT_MODIFY_RIGHT = |- ∀ R S S' : 'A -> 'A -> bool, SN (λ x y : 'A, R x y ∨ S x y) ∧ CR (RTC (λ x y : 'A, R x y ∨ S x y)) ∧ (∀ s t : 'A, S s t ==> (∃ t' : 'A, S' s t')) ∧ (∀ s t : 'A, S' s t ==> (∃ u : 'A, S s u ∧ RTC (λ x y : 'A, R x y ∨ S x y) u t)) ==> SN (λ x y : 'A, R x y ∨ S' x y) ∧ CR (RTC (λ x y : 'A, R x y ∨ S' x y)) ∧ (∀ x y : 'A, RSTC (λ x y : 'A, R x y ∨ S' x y) x y <=> RSTC (λ x y : 'A, R x y ∨ S x y) x y)
  #|thm CONVERGENT_DELETE_LEFT = |- ∀ R S : 'A -> 'A -> bool, SN (λ x y : 'A, R x y ∨ S x y) ∧ CR (RTC (λ x y : 'A, R x y ∨ S x y)) ∧ (∀ x y : 'A, S x y ==> (∃ z : 'A, R x z)) ==> SN R ∧ CR (RTC R) ∧ (∀ x y : 'A, RSTC R x y <=> RSTC (λ x y : 'A, R x y ∨ S x y) x y)
  #|thm CONVERGENT_MODIFY_LEMMA = |- ∀ R S S' : 'A -> 'A -> bool, ∀ t : 'A, SN (λ x y : 'A, R x y ∨ S x y ∨ S' x y) ∧ CR (RTC (λ x y : 'A, R x y ∨ S x y)) ∧ (∀ s t : 'A, S s t ==> (∃ s' t' : 'A, RTC R s s' ∧ RTC R t t' ∧ (S' s' t' ∨ S' t' s'))) ∧ NORMAL (λ x y : 'A, R x y ∨ S x y) t ==> (∀ s : 'A, RTC (λ x y : 'A, R x y ∨ S x y) s t ==> RTC (λ x y : 'A, R x y ∨ S' x y) s t)
  #|
  #|state ind_def TRS_RULES TRS_INDUCT TRS_CASES

///|
fn init {
  @theory.register_interface("Logic/trs", theory_interface)
}
