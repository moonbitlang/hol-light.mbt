// Checked-in human-readable theory interface for Examples/vitali.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/vitali`.

///|
pub let theory_interface : String =
  #|theory "Examples/vitali"
  #|
  #|thm NON_MEASURABLE_SET = |- ∃ s : real -> bool, real_bounded s ∧ ¬real_measurable s

///|
fn init {
  @theory.register_interface("Examples/vitali", theory_interface)
}
