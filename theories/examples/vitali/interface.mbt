// Checked-in human-readable theory interface for Examples/vitali.
// Verified by `moon test`; regenerate with `python3 tools/gen_interface.py theories/examples/vitali`.

///|
pub let theory_interface : String =
  #|theory "Examples/vitali"
  #|
  #|thm NON_MEASURABLE_SET = |- ∃ s : real -> bool, real_bounded s ∧ ¬real_measurable s

///|
fn init {
  @theory.register_interface("Examples/vitali", theory_interface)
}
