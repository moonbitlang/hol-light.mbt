// Checked-in human-readable theory interface for Examples/misiurewicz.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/misiurewicz`.

///|
pub let theory_interface : String =
  #|theory "Examples/misiurewicz"
  #|
  #|thm HAS_COMPLEX_DERIVATIVE_CEXP_COMPOSE = [f' : cart(real, tybit0(`1`))] |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ z : cart(real, tybit0(`1`)), has_complex_derivative f f' (at z) ==> has_complex_derivative (λ w : cart(real, tybit0(`1`)), cexp (f w)) (complex_mul f' (cexp (f z))) (at z)
  #|thm COMPLEX_DIFFERENTIABLE_CEXP_COMPOSE = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ z : cart(real, tybit0(`1`)), complex_differentiable f (at z) ==> complex_differentiable (λ w : cart(real, tybit0(`1`)), cexp (f w)) (at z)
  #|thm COMPLEX_DERIVATIVE_CEXP_COMPOSE = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ z : cart(real, tybit0(`1`)), complex_differentiable f (at z) ==> complex_derivative (λ w : cart(real, tybit0(`1`)), cexp (f w)) z = complex_mul (complex_derivative f z) (cexp (f z))
  #|thm COMPLEX_DIFFERENTIABLE_ITER_CEXP = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), complex_differentiable (ITER n cexp) (at z)
  #|thm CONTINUOUS_ITER_CEXP = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), continuous (ITER n cexp) (at z)
  #|thm HOLOMORPHIC_ON_ITER_CEXP = |- ∀ n : num, ∀ s : cart(real, tybit0(`1`)) -> bool, holomorphic_on (ITER n cexp) s
  #|thm CONTINUOUS_ON_ITER_CEXP = |- ∀ n : num, ∀ s : cart(real, tybit0(`1`)) -> bool, continuous_on (ITER n cexp) s
  #|thm LEMMA_1 = |- ∀ n : num, ∀ z : cart(real, tybit0(`1`)), 1 <= n ==> real_le (real_abs (Im (ITER n cexp z))) (vector_norm (complex_derivative (ITER n cexp) z))
  #|thm LEMMA_2a = |- ∀ z : cart(real, tybit0(`1`)), real_le (real_abs (Im z)) (real_div pi (real_of_num 3)) ==> real_ge (Re (cexp z)) (real_add (Re z) (real_sub (real_of_num 1) (log (real_of_num 2))))
  #|thm LEMMA_2b = |- ∀ z : cart(real, tybit0(`1`)), ¬real z ==> (∃ n : num, real_gt (real_abs (Im (ITER n cexp z))) (real_div pi (real_of_num 3)))
  #|thm LEMMA_3 = |- ∀ n : num, ∀ b : cart(real, tybit0(`1`)), ∀ r s : real, real_lt (real_of_num 0) r ∧ (∀ w z : cart(real, tybit0(`1`)), IN w (ball (b, r)) ∧ IN z (ball (b, r)) ∧ ITER n cexp w = ITER n cexp z ==> w = z) ∧ (∀ z : cart(real, tybit0(`1`)), IN z (ball (b, r)) ==> real_le s (real_mul r (vector_norm (complex_derivative (ITER n cexp) z)))) ==> SUBSET (ball (ITER n cexp b, s)) (IMAGE (ITER n cexp) (ball (b, r)))
  #|thm LEMMA_4 = |- ∀ v : cart(real, tybit0(`1`)) -> bool, ¬(v = EMPTY[cart(real, tybit0(`1`))]) ∧ open v ∧ connected v ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (DISJOINT (IMAGE (ITER n cexp) v) (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%2` (real_le (real_abs (Im z)) (real_div pi (real_of_num 3))) z))) n))
  #|thm LEMMA_5 = |- ∀ v : cart(real, tybit0(`1`)) -> bool, ¬(v = EMPTY[cart(real, tybit0(`1`))]) ∧ open v ∧ connected v ∧ INFINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE (ITER n cexp) v) (GSPEC (λ `GEN%PVAR%2` : cart(real, tybit0(`1`)), ∃ z : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%2` (real_gt (Re z) (real_of_num 4)) z))) n)) ==> (∃ n : num, ¬(INTER (IMAGE (ITER n cexp) v) real = EMPTY[cart(real, tybit0(`1`))]))
  #|thm LEMMA_6 = |- ∀ v : cart(real, tybit0(`1`)) -> bool, ¬(v = EMPTY[cart(real, tybit0(`1`))]) ∧ open v ∧ connected v ==> (∃ n : num, ¬(INTER (IMAGE (ITER n cexp) v) real = EMPTY[cart(real, tybit0(`1`))]))
  #|thm THEOREM = |- ∀ v : cart(real, tybit0(`1`)) -> bool, open v ∧ connected v ∧ ¬(v = EMPTY[cart(real, tybit0(`1`))]) ==> (∃ q : num -> num, (∀ m n : num, m < n ==> q m < q n) ∧ (∀ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ∧ ((∀ x : cart(real, tybit0(`1`)), IN x v ==> `-->` (λ n : num, complex_inv (ITER (q (r n)) cexp x)) (Cx (real_of_num 0)) sequentially) ∧ (∀ k : cart(real, tybit0(`1`)) -> bool, ∀ c : real, compact k ∧ SUBSET k v ==> (∃ N : num, ∀ n : num, ∀ x : cart(real, tybit0(`1`)), n >= N ∧ IN x k ==> real_lt c (vector_norm (ITER (q (r n)) cexp x)))) ∨ (∃ g : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), holomorphic_on g v ∧ (∀ x : cart(real, tybit0(`1`)), IN x v ==> `-->` (λ n : num, ITER (q (r n)) cexp x) (g x) sequentially) ∧ (∀ k : cart(real, tybit0(`1`)) -> bool, ∀ e : real, compact k ∧ SUBSET k v ∧ real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, ∀ x : cart(real, tybit0(`1`)), n >= N ∧ IN x k ==> real_lt (vector_norm (vector_sub (ITER (q (r n)) cexp x) (g x))) e)))) ==> F))
  #|thm STRONG = |- ∀ u : cart(real, tybit0(`1`)) -> bool, ∀ a : cart(real, tybit0(`1`)), open u ∧ ¬(u = EMPTY[cart(real, tybit0(`1`))]) ∧ ¬(a = Cx (real_of_num 0)) ==> (∃ n : num, IN a (IMAGE (ITER n cexp) u))
  #|thm COROLLARY = |- ∀ u v : cart(real, tybit0(`1`)) -> bool, open u ∧ ¬(u = EMPTY[cart(real, tybit0(`1`))]) ∧ open v ∧ ¬(v = EMPTY[cart(real, tybit0(`1`))]) ==> (∃ n : num, ¬(INTER (IMAGE (ITER n cexp) u) v = EMPTY[cart(real, tybit0(`1`))]))

///|
fn init {
  @theory.register_interface("Examples/misiurewicz", theory_interface)
}
