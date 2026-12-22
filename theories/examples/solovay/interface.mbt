// Checked-in human-readable theory interface for Examples/solovay.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/solovay`.

///|
pub let theory_interface : String =
  #|theory "Examples/solovay"
  #|
  #|const component : cart(real, 'N) -> cart(real, 'N) -> real
  #|
  #|def component['N] = (λ _v1 _v2 : cart(real, 'N), real_div (dot _v1 _v2) (dot _v1 _v1))
  #|
  #|thm VECTOR_SUB_ELIM_THM = [x : cart(real, '?1), y : cart(real, '?1)] |- vector_neg x = `%` (real_neg (real_of_num 1)) x ∧ vector_sub x y = vector_add x (`%` (real_neg (real_of_num 1)) y)
  #|thm NORM_ELIM_THM = |- ∀ P : real -> bool, ∀ t : cart(real, 'N), P (vector_norm t) <=> (∀ x : real, real_le (real_of_num 0) x ∧ real_pow x 2 = dot t t ==> P x)
  #|thm component = |- ∀ x b : cart(real, 'N), component b x = real_div (dot b x) (dot b b)
  #|thm COMPONENT_ORTHOGONAL = |- ∀ b x : cart(real, 'N), orthogonal b (vector_sub x (`%` (component b x) b))
  #|thm ORTHOGONAL_SUM_LEMMA = [x : cart(real, '?1), z : cart(real, '?1)] |- ∀ cs : list(real), ∀ vs : list(cart(real, '?1)), ALL (orthogonal x) vs ∧ orthogonal x z ∧ LENGTH cs = LENGTH vs ==> orthogonal x (ITLIST2 (λ a : real, λ v s : cart(real, '?1), vector_add (`%` a v) s) cs vs z)
  #|thm GRAM_SCHMIDT_LEMMA = |- ∀ w : cart(real, 'N), ∀ vs : list(cart(real, 'N)), ∃ u : cart(real, 'N), ∃ as_ : list(real), ALL (orthogonal u) vs ∧ LENGTH as_ = LENGTH vs ∧ w = ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs u
  #|thm SOLOVAY_LEMMA = |- ∀ P : cart(real, 'N) -> list(cart(real, 'N)) -> bool, ∀ vs : list(cart(real, 'N)), (∀ w : cart(real, 'N), P w vs) <=> (∀ as_ : list(real), ∀ u : cart(real, 'N), ALL (orthogonal u) vs ∧ LENGTH as_ = LENGTH vs ==> P (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs u) vs)
  #|thm FORALL_LENGTH_CLAUSES = [n : num, P : list('?1) -> bool] |- ((∀ l : list('?1), LENGTH l = 0 ==> P l) <=> P NIL['?1]) ∧ ((∀ l : list('?1), LENGTH l = SUC n ==> P l) <=> (∀ h : '?1, ∀ t : list('?1), LENGTH t = n ==> P (CONS h t)))
  #|thm ORTHOGONAL_SIMP_CLAUSES = [a : real, x : cart(real, '?1), y : cart(real, '?1), u : cart(real, '?1)] |- orthogonal u x ==> dot u x = real_of_num 0 ∧ dot x u = real_of_num 0 ∧ dot u (`%` a x) = real_of_num 0 ∧ dot (`%` a x) u = real_of_num 0 ∧ dot u (vector_add (`%` a x) y) = dot u y ∧ dot (vector_add (`%` a x) y) u = dot y u ∧ dot u (vector_add y (`%` a x)) = dot u y ∧ dot (vector_add y (`%` a x)) u = dot y u
  #|thm ITLIST2_0_LEMMA = |- ∀ u : cart(real, '?1), ∀ as_ : list(real), ∀ vs : list(cart(real, '?1)), ITLIST2 (λ a : real, λ v s : cart(real, '?1), vector_add (`%` a v) s) as_ vs u = vector_add (ITLIST2 (λ a : real, λ v s : cart(real, '?1), vector_add (`%` a v) s) as_ vs (vec['?1] 0)) u
  #|thm SOLOVAY_PROFORMA_EQ = [P : list(real) -> list(cart(real, 'N)) -> bool, vs : list(cart(real, 'N))] |- (∀ w : cart(real, 'N), P (MAP (dot w) (CONS w vs)) vs) <=> (∀ u : cart(real, 'N), ALL (orthogonal u) vs ==> (∀ as_ : list(real), LENGTH as_ = LENGTH vs ==> P (CONS (real_add (dot (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0)) (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0))) (dot u u)) (MAP (dot (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0))) vs)) vs))
  #|thm SOLOVAY_PROFORMA = |- ∀ P : list(real) -> list(cart(real, 'N)) -> bool, ∀ vs : list(cart(real, 'N)), (∀ c : real, real_le (real_of_num 0) c ==> (∀ as_ : list(real), LENGTH as_ = LENGTH vs ==> P (CONS (real_add (dot (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0)) (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0))) c) (MAP (dot (ITLIST2 (λ a : real, λ v s : cart(real, 'N), vector_add (`%` a v) s) as_ vs (vec['N] 0))) vs)) vs)) ==> (∀ w : cart(real, 'N), P (MAP (dot w) (CONS w vs)) vs)
  #|thm PYTHAGORAS = |- ∀ A B C : cart(real, 'N), orthogonal (vector_sub A B) (vector_sub C B) ==> real_pow (vector_norm (vector_sub C A)) 2 = real_add (real_pow (vector_norm (vector_sub B A)) 2) (real_pow (vector_norm (vector_sub C B)) 2)
  #|thm EXAMPLE_1 = |- ∀ x y : cart(real, 'N), real_le (dot x y) (real_mul (vector_norm x) (vector_norm y))
  #|thm EXAMPLE_2 = [a : real] |- ∀ x y : cart(real, 'N), `%` a (vector_add x y) = vector_add (`%` a x) (`%` a y)
  #|thm EXAMPLE_4 = |- ∀ x y z : cart(real, '?1), dot x (vector_add y z) = real_add (dot x y) (dot x z)
  #|thm EXAMPLE_5 = |- ∀ x y : cart(real, '?1), dot x x = real_of_num 0 ==> dot x y = real_of_num 0
  #|thm EXAMPLE_7 = |- ∀ x : cart(real, '?1), real_abs (vector_norm x) = vector_norm x
  #|thm EXAMPLE_9 = |- ∀ x y : cart(real, 'N), real_gt (dot x y) (real_of_num 0) ==> (∃ u : real, real_lt (real_of_num 0) u ∧ real_lt (vector_norm (vector_sub (`%` u y) x)) (vector_norm x))
  #|thm EXAMPLE_10 = |- ∀ x y : cart(real, 'N), real_gt (dot x y) (real_of_num 0) ==> (∃ u : real, real_lt (real_of_num 0) u ∧ (∀ v : real, real_lt (real_of_num 0) v ∧ real_le v u ==> real_lt (vector_norm (vector_sub (`%` v y) x)) (vector_norm x)))
  #|
  #|state pair_def component

///|
fn init {
  @theory.register_interface("Examples/solovay", theory_interface)
}
