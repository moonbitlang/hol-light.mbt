// Checked-in human-readable theory interface for Boyer_Moore/clausal_form.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/boyer_moore/clausal_form`.

///|
pub let theory_interface : String =
  #|theory "Boyer_Moore/clausal_form"
  #|
  #|thm IMP_DISJ_THM = |- ∀ t1 t2 : bool, t1 ==> t2 <=> ¬t1 ∨ t2
  #|thm RIGHT_OR_OVER_AND = |- ∀ t1 t2 t3 : bool, t2 ∧ t3 ∨ t1 <=> (t2 ∨ t1) ∧ (t3 ∨ t1)
  #|thm LEFT_OR_OVER_AND = |- ∀ t1 t2 t3 : bool, t1 ∨ t2 ∧ t3 <=> (t1 ∨ t2) ∧ (t1 ∨ t3)
  #|thm EQ_EXPAND = [y : bool, x : bool] |- (x <=> y) <=> (¬x ∨ y) ∧ (¬y ∨ x)
  #|thm IMP_EXPAND = [x : bool, y : bool] |- x ==> y <=> ¬x ∨ y
  #|thm COND_EXPAND = [y : bool, x : bool, z : bool] |- COND x y z <=> (¬x ∨ y) ∧ (x ∨ z)
  #|thm NOT_NOT_NORM = [x : bool] |- ¬¬x <=> x
  #|thm NOT_CONJ_NORM = [x : bool, y : bool] |- ¬(x ∧ y) <=> ¬x ∨ ¬y
  #|thm NOT_DISJ_NORM = [x : bool, y : bool] |- ¬(x ∨ y) <=> ¬x ∧ ¬y
  #|thm LEFT_DIST_NORM = [y : bool, x : bool, z : bool] |- x ∨ y ∧ z <=> (x ∨ y) ∧ (x ∨ z)
  #|thm RIGHT_DIST_NORM = [x : bool, y : bool, z : bool] |- x ∧ y ∨ z <=> (x ∨ z) ∧ (y ∨ z)
  #|thm CONJ_ASSOC_NORM = [x : bool, y : bool, z : bool] |- (x ∧ y) ∧ z <=> x ∧ y ∧ z
  #|thm DISJ_ASSOC_NORM = [x : bool, y : bool, z : bool] |- (x ∨ y) ∨ z <=> x ∨ y ∨ z

///|
fn init {
  @theory.register_interface("Boyer_Moore/clausal_form", theory_interface)
}
