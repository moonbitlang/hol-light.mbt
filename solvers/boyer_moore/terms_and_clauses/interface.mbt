// Checked-in human-readable theory interface for Boyer_Moore/terms_and_clauses.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/boyer_moore/terms_and_clauses`.

///|
pub let theory_interface : String =
  #|theory "Boyer_Moore/terms_and_clauses"
  #|
  #|thm COND_T = [t2 : 'A, t1 : 'A] |- COND T t1 t2 = t1
  #|thm COND_F = [t1 : 'A, t2 : 'A] |- COND F t1 t2 = t2
  #|thm COND_LEFT = |- ∀ b : bool, ∀ x x' y : 'X, (b ==> x = x') ==> COND b x y = COND b x' y
  #|thm COND_RIGHT = |- ∀ b : bool, ∀ y y' x : 'X, (¬b ==> y = y') ==> COND b x y = COND b x y'
  #|thm COND_RIGHT_F = [b : bool] |- COND b b F <=> b
  #|thm COND_T_F = [b : bool] |- COND b T F <=> b
  #|thm EQ_T = [x : bool] |- (x <=> T) <=> x
  #|thm EQ_EQ = [y : 'X, z : 'X, x : bool] |- (x <=> y = z) <=> COND (y = z) (x <=> T) (x <=> F)
  #|thm EQ_F = [x : bool] |- (x <=> F) <=> COND x F T
  #|thm COND_OR = [x : bool, b : bool, y : bool, z : bool] |- COND b x y ∨ z <=> (¬b ∨ x ∨ z) ∧ (b ∨ y ∨ z)
  #|thm NOT_EQ_F = |- ∀ x : 'A, ¬(x = x) <=> F

///|
fn init {
  @theory.register_interface("Boyer_Moore/terms_and_clauses", theory_interface)
}
