// Checked-in human-readable theory interface for Rqe/basic.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/basic`.

///|
pub let theory_interface : String =
  #|theory "Rqe/basic"
  #|
  #|const `<>` : '?1 -> '?1 -> bool
  #|
  #|def `<>`['?1] = (λ _v1 _v2 : '?1, ¬(_v1 = _v2))
  #|
  #|thm NEQ = |- ∀ x y : '?1, `<>` x y <=> ¬(x = y)
  #|thm IMP_AND_THM = [p : bool, q : bool, r : bool] |- p ==> q ==> r <=> p ∧ q ==> r
  #|thm AND_IMP_THM = [p : bool, q : bool, r : bool] |- p ∧ q ==> r <=> p ==> q ==> r
  #|
  #|state pair_def NEQ

///|
fn init {
  @theory.register_interface("Rqe/basic", theory_interface)
}
