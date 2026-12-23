// Checked-in human-readable theory interface for Unity/aux_definitions.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/aux_definitions`.

///|
pub let theory_interface : String =
  #|theory "Unity/aux_definitions"
  #|
  #|thm LIST_INDUCT = |- ∀ P : list('A) -> bool, P NIL['A] ∧ (∀ a0 : 'A, ∀ a1 : list('A), P a1 ==> P (CONS a0 a1)) ==> (∀ x : list('A), P x)

///|
fn init {
  @theory.register_interface("Unity/aux_definitions", theory_interface)
}
