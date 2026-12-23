// Checked-in human-readable theory interface for Tutorial/Changing_proof_style.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Changing_proof_style`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Changing_proof_style"
  #|
  #|thm NSQRT_2 = |- ∀ p q : num, p * p = 2 * (q * q) ==> q = 0

///|
fn init {
  @theory.register_interface("Tutorial/Changing_proof_style", theory_interface)
}
