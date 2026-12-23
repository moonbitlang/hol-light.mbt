// Checked-in human-readable theory interface for Examples/forster.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/forster`.

///|
pub let theory_interface : String =
  #|theory "Examples/forster"
  #|
  #|thm `FORSTER_PUZZLE#v1` = [f : num -> num] |- (∀ n : num, f (n + 1) > f (f n)) ==> (∀ n : num, f n = n)
  #|thm `FORSTER_PUZZLE#v2` = [f : num -> num] |- (∀ n : num, f (n + 1) > f (f n)) ==> (∀ n : num, f n = n)
  #|thm `FORSTER_PUZZLE#v3` = [f : num -> num] |- (∀ n : num, f (n + 1) > f (f n)) ==> (∀ n : num, f n = n)
  #|thm `FORSTER_PUZZLE#v4` = [f : num -> num] |- (∀ n : num, f (n + 1) > f (f n)) ==> (∀ n : num, f n = n)
  #|thm FORSTER_PUZZLE = [f : num -> num] |- (∀ n : num, f (n + 1) > f (f n)) ==> (∀ n : num, f n = n)

///|
fn init {
  @theory.register_interface("Examples/forster", theory_interface)
}
