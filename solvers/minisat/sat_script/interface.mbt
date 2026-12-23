// Checked-in human-readable theory interface for Minisat/sat_script.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/minisat/sat_script`.

///|
pub let theory_interface : String =
  #|theory "Minisat/sat_script"
  #|
  #|thm AND_IMP = |- ∀ a b c : bool, a ∧ b ==> c <=> a ==> b ==> c
  #|thm AND_IMP2 = |- ∀ a b c : bool, a ∧ b ==> c <=> (a <=> T) ==> b ==> c
  #|thm AND_IMP3 = |- ∀ a b c : bool, ¬a ∧ b ==> c <=> (a <=> F) ==> b ==> c
  #|thm NOT_NOT = |- ∀ t : bool, ¬¬t <=> t
  #|thm AND_INV = |- ∀ a : bool, ¬a ∧ a <=> F
  #|thm AND_INV_IMP = |- ∀ a : bool, a ==> ¬a ==> F
  #|thm OR_DUAL = [a : bool, b : bool] |- ¬(a ∨ b) ==> F <=> ¬a ==> ¬b ==> F
  #|thm OR_DUAL2 = [a : bool, b : bool] |- ¬(a ∨ b) ==> F <=> (a ==> F) ==> ¬b ==> F
  #|thm OR_DUAL3 = [a : bool, b : bool] |- ¬(¬a ∨ b) ==> F <=> a ==> ¬b ==> F
  #|thm AND_INV2 = [a : bool] |- (¬a ==> F) ==> (a ==> F) ==> F
  #|thm NOT_ELIM2 = [a : bool] |- ¬a ==> F <=> a
  #|thm IMP_F_EQ_F = |- ∀ t : bool, t ==> F <=> t <=> F

///|
fn init {
  @theory.register_interface("Minisat/sat_script", theory_interface)
}
