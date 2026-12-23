// Checked-in human-readable theory interface for Unity/mk_gen_induct.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/mk_gen_induct`.

///|
pub let theory_interface : String =
  #|theory "Unity/mk_gen_induct"
  #|
  #|thm GEN_INDUCT_thm = |- ∀ P : num -> bool, (∀ m : num, (∀ n : num, n < m ==> P n) ==> P m) ==> (∀ m : num, P m)

///|
fn init {
  @theory.register_interface("Unity/mk_gen_induct", theory_interface)
}
