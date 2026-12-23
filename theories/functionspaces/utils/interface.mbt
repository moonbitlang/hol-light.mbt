// Checked-in human-readable theory interface for Functionspaces/utils.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/functionspaces/utils`.

///|
pub let theory_interface : String =
  #|theory "Functionspaces/utils"
  #|
  #|thm EQ_TO_IMP = |- ∀ P Q : bool, (P <=> Q) <=> (P ==> Q) ∧ (Q ==> P)
  #|thm EQ_NOT = |- ∀ P Q : bool, (¬P <=> ¬Q) <=> P <=> Q
  #|thm LET_DEFS = |- (∀ f : 'A -> 'B, ∀ x : 'A, LET f x = f x) ∧ (∀ t : 'A, LET_END t = t)

///|
fn init {
  @theory.register_interface("Functionspaces/utils", theory_interface)
}
