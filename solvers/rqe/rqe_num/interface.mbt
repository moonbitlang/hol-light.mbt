// Checked-in human-readable theory interface for Rqe/rqe_num.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/rqe_num`.

///|
pub let theory_interface : String =
  #|theory "Rqe/rqe_num"
  #|
  #|const nmax : num -> num -> num
  #|
  #|def nmax = (λ _v1 _v2 : num, COND (_v1 <= _v2) _v2 _v1)
  #|
  #|thm nmax = |- ∀ m n : num, nmax n m = COND (n <= m) m n
  #|thm SUC_1 = [x : num] |- 1 + x = SUC x
  #|
  #|state pair_def nmax

///|
fn init {
  @theory.register_interface("Rqe/rqe_num", theory_interface)
}
