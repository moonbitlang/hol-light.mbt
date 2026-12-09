// Checked-in human-readable theory interface for Tutorial/Wellfounded_induction.
// Verified by `moon test`; regenerate with `python3 tools/gen_interface.py theories/tutorial/Wellfounded_induction`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Wellfounded_induction"
  #|
  #|thm NSQRT_2 = |- ∀ p q : num, p * p = 2 * (q * q) ==> q = 0

///|
fn init {
  @theory.register_interface("Tutorial/Wellfounded_induction", theory_interface)
}
