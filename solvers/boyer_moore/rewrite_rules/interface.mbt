// Checked-in human-readable theory interface for Boyer_Moore/rewrite_rules.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/boyer_moore/rewrite_rules`.

///|
pub let theory_interface : String =
  #|theory "Boyer_Moore/rewrite_rules"
  #|
  #|thm NOT_IMP_EQ_EQ_EQ_OR = [y : bool, y' : bool, x : bool] |- ¬x ==> (y <=> y') <=> y ∨ x <=> y' ∨ x
  #|thm IMP_EQ_EQ_EQ_OR_NOT = [y : bool, y' : bool, x : bool] |- x ==> (y <=> y') <=> y ∨ ¬x <=> y' ∨ ¬x
  #|thm NOT_IMP_EQ_OR_EQ_EQ_OR_OR = [y : bool, y' : bool, x : bool, t : bool] |- ¬x ==> (y ∨ t <=> y' ∨ t) <=> y ∨ x ∨ t <=> y' ∨ x ∨ t
  #|thm IMP_EQ_OR_EQ_EQ_OR_NOT_OR = [y : bool, y' : bool, x : bool, t : bool] |- x ==> (y ∨ t <=> y' ∨ t) <=> y ∨ ¬x ∨ t <=> y' ∨ ¬x ∨ t
  #|thm IMP_EQ_EQ_EQ_NOT_OR = [t : bool, x : bool, t' : bool] |- x ==> (t <=> t') <=> ¬x ∨ t <=> ¬x ∨ t'
  #|thm IMP_NOT_EQ_EQ_EQ_OR = [t : bool, x : bool, t' : bool] |- ¬x ==> (t <=> t') <=> x ∨ t <=> x ∨ t'
  #|thm T_OR = [t : bool] |- T ∨ t <=> T
  #|thm OR_T = [t : bool] |- t ∨ T <=> T
  #|thm F_OR = [t : bool] |- F ∨ t <=> t
  #|thm OR_F = [t : bool] |- t ∨ F <=> t

///|
fn init {
  @theory.register_interface("Boyer_Moore/rewrite_rules", theory_interface)
}
