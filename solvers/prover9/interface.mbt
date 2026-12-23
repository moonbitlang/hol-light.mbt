// Checked-in human-readable theory interface for Examples/prover9.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/prover9`.

///|
pub let theory_interface : String =
  #|theory "Examples/prover9"
  #|
  #|thm FRIEND_0 = [a : 'P, b : 'P, friend : prod('P, 'P) -> bool] |- (∀ x : 'P, ¬friend (x, x)) ∧ ¬(a = b) ∧ (∀ x y : 'P, friend (x, y) ==> friend (y, x)) ==> (∀ x : 'P, ∃ y z : 'P, friend (x, y) ∧ ¬friend (x, z)) ∨ (∀ x : 'P, ∃ y z : 'P, ¬(y = z) ∧ ¬friend (x, y) ∧ ¬friend (x, z))
  #|thm FRIEND_1 = [a : 'P, b : 'P, s : 'P -> bool, friend : prod('P, 'P) -> bool] |- (∀ x : 'P, ¬friend (x, x)) ∧ IN a s ∧ IN b s ∧ ¬(a = b) ∧ (∀ x y : 'P, friend (x, y) ==> friend (y, x)) ==> (∀ x : 'P, IN x s ==> (∃ y z : 'P, IN y s ∧ IN z s ∧ friend (x, y) ∧ ¬friend (x, z))) ∨ (∀ x : 'P, IN x s ==> (∃ y z : 'P, IN y s ∧ IN z s ∧ ¬(y = z) ∧ ¬friend (x, y) ∧ ¬friend (x, z)))
  #|thm LOS = [P : prod('?1, '?1) -> bool, a : '?1, b : '?1, Q : prod('?1, '?1) -> bool, c : '?1, d : '?1] |- (∀ x y z : '?1, P (x, y) ∧ P (y, z) ==> P (x, z)) ∧ (∀ x y z : '?1, Q (x, y) ∧ Q (y, z) ==> Q (x, z)) ∧ (∀ x y : '?1, Q (x, y) ==> Q (y, x)) ∧ (∀ x y : '?1, P (x, y) ∨ Q (x, y)) ∧ ¬P (a, b) ∧ ¬Q (c, d) ==> F
  #|thm CONWAY_1 = [star : num -> num] |- (∀ x : num, 0 + x = x) ∧ (∀ x y : num, x + y = y + x) ∧ (∀ x y z : num, x + (y + z) = x + y + z) ∧ (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x y z : num, x * (y * z) = x * y * z) ∧ (∀ x : num, 0 * x = 0) ∧ (∀ x : num, x * 0 = 0) ∧ (∀ x y z : num, x * (y + z) = x * y + x * z) ∧ (∀ x y z : num, (x + y) * z = x * z + y * z) ∧ (∀ x y : num, star (x * y) = 1 + x * (star (y * x) * y)) ∧ (∀ x y : num, star (x + y) = star (star x * y) * star x) ==> star (star (star 1)) = star (star 1)
  #|thm CONWAY_2 = [star : num -> num] |- (∀ x : num, 0 + x = x) ∧ (∀ x y : num, x + y = y + x) ∧ (∀ x y z : num, x + (y + z) = x + y + z) ∧ (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x y z : num, x * (y * z) = x * y * z) ∧ (∀ x : num, 0 * x = 0) ∧ (∀ x : num, x * 0 = 0) ∧ (∀ x y z : num, x * (y + z) = x * y + x * z) ∧ (∀ x y z : num, (x + y) * z = x * z + y * z) ∧ (∀ x y : num, star (x * y) = 1 + x * (star (y * x) * y)) ∧ (∀ x y : num, star (x + y) = star (star x * y) * star x) ==> (∀ a : num, star (star (star (star a))) = star (star (star a)))
  #|thm ECKMAN_HILTON_1 = |- (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x : num, 1 + x = x) ∧ (∀ x : num, x + 1 = x) ∧ (∀ w x y z : num, w * x + y * z = (w + y) * (x + z)) ==> (∀ a b : num, a * b = a + b)
  #|thm ECKMAN_HILTON_2 = |- (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x : num, 1 + x = x) ∧ (∀ x : num, x + 1 = x) ∧ (∀ w x y z : num, w * x + y * z = (w + y) * (x + z)) ==> (∀ a b : num, a * b = b * a)
  #|thm ECKMAN_HILTON_3 = |- (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x : num, 0 + x = x) ∧ (∀ x : num, x + 0 = x) ∧ (∀ w x y z : num, w * x + y * z = (w + y) * (x + z)) ==> (∀ a b : num, a * b = b * a)
  #|thm ECKMAN_HILTON_4 = |- (∀ x : num, 1 * x = x) ∧ (∀ x : num, x * 1 = x) ∧ (∀ x : num, 0 + x = x) ∧ (∀ x : num, x + 0 = x) ∧ (∀ w x y z : num, w * x + y * z = (w + y) * (x + z)) ==> (∀ a b : num, a + b = a * b)
  #|thm DOUBLE_DISTRIB = |- (∀ x y z : num, x * y * z = x * z * (y * z)) ∧ (∀ x y z : num, z * (x * y) = z * x * (z * y)) ==> (∀ a b c : num, a * b * (c * a) = a * c * (b * a))
  #|thm MOORE_PENROSE_PSEUDOINVERSE_UNIQUE = [A : num, transpose : num -> num, X : num, Y : num] |- X * (A * X) = X ∧ transpose (A * X) = A * X ∧ A * (X * A) = A ∧ transpose (X * A) = X * A ∧ Y * (A * Y) = Y ∧ transpose (A * Y) = A * Y ∧ A * (Y * A) = A ∧ transpose (Y * A) = Y * A ∧ (∀ x y z : num, x * y * z = x * (y * z)) ∧ (∀ x y : num, transpose (x * y) = transpose y * transpose x) ==> X = Y

///|
fn init {
  @theory.register_interface("Examples/prover9", theory_interface)
}
