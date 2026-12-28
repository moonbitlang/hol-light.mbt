// Checked-in human-readable theory interface for Library/iter.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/iter`.

///|
pub let theory_interface : String =
  #|theory "Library/iter"
  #|
  #|const ITER : num -> ('?1 -> '?1) -> '?1 -> '?1
  #|
  #|def ITER['?1] = `@` (λ ITER : prod(num, prod(num, prod(num, num))) -> num -> ('?1 -> '?1) -> '?1 -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : '?1, ∀ f : '?1 -> '?1, ITER _v1 0 f x = x) ∧ (∀ x : '?1, ∀ f : '?1 -> '?1, ∀ n : num, ITER _v1 (SUC n) f x = f (ITER _v1 n f x))) (73, 84, 69, 82)
  #|
  #|thm ITER = [x : '?1] |- (∀ f : '?1 -> '?1, ITER 0 f x = x) ∧ (∀ f : '?1 -> '?1, ∀ n : num, ITER (SUC n) f x = f (ITER n f x))
  #|thm ITER_POINTLESS = |- (∀ f : '?1 -> '?1, ITER 0 f = I['?1]) ∧ (∀ f : '?2 -> '?2, ∀ n : num, ITER (SUC n) f = o f (ITER n f))
  #|thm ITER_ALT = |- (∀ f : '?1 -> '?1, ∀ x : '?1, ITER 0 f x = x) ∧ (∀ f : '?2 -> '?2, ∀ n : num, ∀ x : '?2, ITER (SUC n) f x = ITER n f (f x))
  #|thm ITER_ALT_POINTLESS = |- (∀ f : '?1 -> '?1, ITER 0 f = I['?1]) ∧ (∀ f : '?2 -> '?2, ∀ n : num, ITER (SUC n) f = o (ITER n f) f)
  #|thm ITER_1 = |- ∀ f : '?1 -> '?1, ∀ x : '?1, ITER 1 f x = f x
  #|thm ITER_ADD = |- ∀ f : '?1 -> '?1, ∀ n m : num, ∀ x : '?1, ITER n f (ITER m f x) = ITER (n + m) f x
  #|thm ITER_ADD_POINTLESS = [f : '?1 -> '?1] |- ∀ m n : num, ITER (m + n) f = o (ITER m f) (ITER n f)
  #|thm ITER_MUL = |- ∀ f : '?1 -> '?1, ∀ n m : num, ∀ x : '?1, ITER n (ITER m f) x = ITER (n * m) f x
  #|thm ITER_FIXPOINT = |- ∀ f : '?1 -> '?1, ∀ n : num, ∀ x : '?1, f x = x ==> ITER n f x = x
  #|thm ORDER_EXISTENCE_GEN = |- ∀ P : 'A -> bool, ∀ f : num -> 'A, P (f 0) ∧ (∀ m n : num, P (f m) ∧ ¬(m = 0) ==> (P (f (m + n)) <=> P (f n))) ==> (∃ d : num, ∀ n : num, P (f n) <=> num_divides d n)
  #|thm ORDER_EXISTENCE_ITER = |- ∀ R : 'A -> 'A -> bool, ∀ f : 'A -> 'A, ∀ z : 'A, R z z ∧ (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ∧ (∀ x y : 'A, R x y ==> R (f x) (f y)) ==> (∃ d : num, ∀ n : num, R (ITER n f z) z <=> num_divides d n)
  #|thm ORDER_EXISTENCE_CARD = |- ∀ R : 'A -> 'A -> bool, ∀ f : 'A -> 'A, ∀ z : 'A, ∀ k : num, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (R (ITER n f z)))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (R (ITER n f z)))) <= k ∧ R z z ∧ (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ∧ (∀ x y : 'A, R (f x) (f y) <=> R x y) ==> (∃ d : num, 0 < d ∧ d <= k ∧ (∀ n : num, R (ITER n f z) z <=> num_divides d n))
  #|thm ORDER_EXISTENCE_FINITE = |- ∀ R : 'A -> 'A -> bool, ∀ f : 'A -> 'A, ∀ z : 'A, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (R (ITER n f z)))) ∧ R z z ∧ (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ∧ (∀ x y : 'A, R (f x) (f y) <=> R x y) ==> (∃ d : num, 0 < d ∧ (∀ n : num, R (ITER n f z) z <=> num_divides d n))
  #|
  #|state pair_def (|- ITER['?1] = `@` (λ ITER : prod(num, prod(num, prod(num, num))) -> num -> ('?1 -> '?1) -> '?1 -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : '?1, ∀ f : '?1 -> '?1, ITER _v1 0 f x = x) ∧ (∀ x : '?1, ∀ f : '?1 -> '?1, ∀ n : num, ITER _v1 (SUC n) f x = f (ITER _v1 n f x))) (73, 84, 69, 82))
  #|state pair_def ITER
  #|state spec ["ITER"] (|- ∃ ITER : num -> ('?1 -> '?1) -> '?1 -> '?1, (∀ x : '?1, ∀ f : '?1 -> '?1, ITER 0 f x = x) ∧ (∀ x : '?1, ∀ f : '?1 -> '?1, ∀ n : num, ITER (SUC n) f x = f (ITER n f x))) => (|- (∀ x : '?1, ∀ f : '?1 -> '?1, ITER 0 f x = x) ∧ (∀ x : '?1, ∀ f : '?1 -> '?1, ∀ n : num, ITER (SUC n) f x = f (ITER n f x)))

///|
fn init {
  @theory.register_interface("Library/iter", theory_interface)
}
