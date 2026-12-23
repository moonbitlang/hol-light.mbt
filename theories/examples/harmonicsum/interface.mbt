// Checked-in human-readable theory interface for Examples/harmonicsum.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/harmonicsum`.

///|
pub let theory_interface : String =
  #|theory "Examples/harmonicsum"
  #|
  #|thm NUMSEG_MAXIMAL_INDEX_2 = |- ∀ m n : num, 1 <= m ∧ m <= n ==> (∃ k : num, IN k (`..` m n) ∧ (∀ l : num, IN l (`..` m n) ∧ ¬(l = k) ==> index 2 l < index 2 k))
  #|thm NONINTEGER_HARMONIC = |- ∀ m n : num, 1 <= m ∧ 1 < n ∧ m <= n ==> ¬integer (sum (`..` m n) (λ k : num, real_inv (real_of_num k)))

///|
fn init {
  @theory.register_interface("Examples/harmonicsum", theory_interface)
}
