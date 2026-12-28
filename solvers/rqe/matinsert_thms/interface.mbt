// Checked-in human-readable theory interface for Rqe/matinsert_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/matinsert_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/matinsert_thms"
  #|
  #|thm matinsert_lem0 = [P : '?1 -> bool] |- ∀ S : '?1 -> bool, (∀ x : '?1, P x) ==> (∀ x : '?1, S x ==> P x)

///|
fn init {
  @theory.register_interface("Rqe/matinsert_thms", theory_interface)
}
