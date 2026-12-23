// Checked-in human-readable theory interface for Boyer_Moore/equalities.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/boyer_moore/equalities`.

///|
pub let theory_interface : String =
  #|theory "Boyer_Moore/equalities"
  #|
  #|thm EQ_EQ_IMP_DISJ_EQ = |- ∀ x x' y y' : bool, (x <=> x') ∧ (y <=> y') ==> (x ∨ y <=> x' ∨ y')

///|
fn init {
  @theory.register_interface("Boyer_Moore/equalities", theory_interface)
}
