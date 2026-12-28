// Checked-in human-readable theory interface for Examples/dickson.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/dickson`.

///|
pub let theory_interface : String =
  #|theory "Examples/dickson"
  #|
  #|thm DICKSON = |- ∀ n : num, ∀ x : num -> num -> num, ∃ i j : num, i < j ∧ (∀ k : num, k < n ==> x i k <= x j k)

///|
fn init {
  @theory.register_interface("Examples/dickson", theory_interface)
}
