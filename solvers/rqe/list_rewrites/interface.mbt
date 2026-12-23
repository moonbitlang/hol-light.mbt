// Checked-in human-readable theory interface for Rqe/list_rewrites.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/list_rewrites`.

///|
pub let theory_interface : String =
  #|theory "Rqe/list_rewrites"
  #|
  #|thm NOT_NIL = |- ∀ l : list('A), ¬(l = NIL['A]) <=> (∃ h : 'A, ∃ t : list('A), l = CONS h t)

///|
fn init {
  @theory.register_interface("Rqe/list_rewrites", theory_interface)
}
