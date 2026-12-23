// Checked-in human-readable theory interface for Rqe/rqe_tactics_ext.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/rqe_tactics_ext`.

///|
pub let theory_interface : String =
  #|theory "Rqe/rqe_tactics_ext"
  #|
  #|thm lem = [b : bool, a : bool] |- (a <=> b) <=> (a ==> b) ∧ (b ==> a)

///|
fn init {
  @theory.register_interface("Rqe/rqe_tactics_ext", theory_interface)
}
