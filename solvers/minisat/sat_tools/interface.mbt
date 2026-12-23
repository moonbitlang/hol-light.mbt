// Checked-in human-readable theory interface for Minisat/sat_tools.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/minisat/sat_tools`.

///|
pub let theory_interface : String =
  #|theory "Minisat/sat_tools"
  #|
  #|thm EQT_Imp1 = |- ∀ b : bool, b ==> (b <=> T)
  #|thm EQF_Imp1 = |- ∀ b : bool, ¬b ==> (b <=> F)
  #|thm EQT_Imp2 = |- ∀ b : bool, (b <=> T) ==> b

///|
fn init {
  @theory.register_interface("Minisat/sat_tools", theory_interface)
}
