// Checked-in human-readable theory interface for Boyer_Moore/environment.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/boyer_moore/environment`.

///|
pub let theory_interface : String =
  #|theory "Boyer_Moore/environment"
  #|
  #|thm CONJ_IMP_IMP_IMP = [x : bool, y : bool, z : bool] |- x ∧ y ==> z <=> x ==> y ==> z

///|
fn init {
  @theory.register_interface("Boyer_Moore/environment", theory_interface)
}
