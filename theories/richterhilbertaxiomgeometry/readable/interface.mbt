// Checked-in human-readable theory interface for RichterHilbertAxiomGeometry/readable.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/richterhilbertaxiomgeometry/readable`.

///|
pub let theory_interface : String =
  #|theory "RichterHilbertAxiomGeometry/readable"
  #|
  #|const binom : prod(num, num) -> num
  #|
  #|def binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109)
  #|
  #|thm SKOLEM_THM_GEN = |- ∀ P : '?1 -> bool, ∀ R : '?1 -> '?2 -> bool, (∀ x : '?1, P x ==> (∃ y : '?2, R x y)) <=> (∃ f : '?1 -> '?2, ∀ x : '?1, P x ==> R x (f x))
  #|thm MOD_MOD_REFL' = |- ∀ m n : num, ¬(n = 0) ==> MOD (MOD m n) n = MOD m n
  #|thm `NSQRT_2#v1` = |- ∀ p q : num, p * p = 2 * (q * q) ==> q = 0
  #|thm NSQRT_2 = |- ∀ p q : num, p * p = 2 * (q * q) ==> q = 0
  #|thm EXP_2 = |- ∀ n : num, EXP n 2 = n * n
  #|thm binom = |- (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))
  #|thm BINOM_LT = |- ∀ n k : num, n < k ==> binom (n, k) = 0
  #|thm BINOMIAL_THEOREM = [x : num, y : num] |- ∀ n : num, EXP (x + y) n = nsum (`..` 0 n) (λ k : num, binom (n, k) * (EXP x k * EXP y (n - k)))
  #|
  #|state pair_def (|- binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109))
  #|state pair_def binom
  #|state spec ["binom"] (|- ∃ binom : prod(num, num) -> num, (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))) => binom

///|
fn init {
  @theory.register_interface("RichterHilbertAxiomGeometry/readable", theory_interface)
}
