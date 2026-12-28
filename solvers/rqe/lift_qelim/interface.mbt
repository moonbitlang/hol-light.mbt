// Checked-in human-readable theory interface for Rqe/lift_qelim.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/lift_qelim`.

///|
pub let theory_interface : String =
  #|theory "Rqe/lift_qelim"
  #|
  #|thm OR_ASSOC = [a : bool, b : bool, c : bool] |- (a ∨ b) ∨ c <=> a ∨ b ∨ c
  #|thm forall_thm = |- ∀ P : '?1 -> bool, (∀ x : '?1, P x) <=> ¬(∃ x : '?1, ¬P x)

///|
fn init {
  @theory.register_interface("Rqe/lift_qelim", theory_interface)
}
