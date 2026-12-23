// Checked-in human-readable theory interface for Examples/bondy.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/bondy`.

///|
pub let theory_interface : String =
  #|theory "Examples/bondy"
  #|
  #|thm BONDY = |- ∀ X : 'A -> bool, ∀ f : ('A -> bool) -> bool, ∀ n : num, 1 <= n ∧ HAS_SIZE X n ∧ HAS_SIZE f n ∧ (∀ s : 'A -> bool, IN s f ==> SUBSET s X) ==> (∃ x : 'A, IN x X ∧ HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (IN s f) (DIFF s (INSERT x EMPTY['A])))) n)

///|
fn init {
  @theory.register_interface("Examples/bondy", theory_interface)
}
