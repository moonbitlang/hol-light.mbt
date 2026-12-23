// Checked-in human-readable theory interface for Rqe/condense_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/condense_thms`.

///|
pub let theory_interface : String =
  #|theory "Rqe/condense_thms"
  #|
  #|thm real_cases = |- ∀ x y : real, real_lt x y ∨ x = y ∨ real_lt y x
  #|thm gt_aux = [x2 : real, x1 : real, x3 : real] |- ∀ x : real, (real_lt x1 x2 ∧ real_lt x2 x3) ∧ (real_lt x1 x ∧ real_lt x x2 ∨ x = x2 ∨ real_lt x2 x ∧ real_lt x x3) ==> real_lt x1 x ∧ real_lt x x3
  #|thm gen_thm = |- ∀ P : real -> bool, ∀ x1 x2 x3 : real, real_lt x1 x3 ==> (∀ x : real, real_lt x1 x ∧ real_lt x x2 ==> P x) ==> (∀ x : real, x = x2 ==> P x) ==> (∀ x : real, real_lt x2 x ∧ real_lt x x3 ==> P x) ==> (∀ x : real, real_lt x1 x ∧ real_lt x x3 ==> P x)
  #|thm gen_thm_noleft = |- ∀ P : real -> bool, ∀ x2 x3 : real, real_lt x2 x3 ==> (∀ x : real, real_lt x x2 ==> P x) ==> (∀ x : real, x = x2 ==> P x) ==> (∀ x : real, real_lt x2 x ∧ real_lt x x3 ==> P x) ==> (∀ x : real, real_lt x x3 ==> P x)
  #|thm gen_thm_noright = |- ∀ P : real -> bool, ∀ x1 x2 : real, real_lt x1 x2 ==> (∀ x : real, real_lt x1 x ∧ real_lt x x2 ==> P x) ==> (∀ x : real, x = x2 ==> P x) ==> (∀ x : real, real_lt x2 x ==> P x) ==> (∀ x : real, real_lt x1 x ==> P x)
  #|thm gen_thm_noboth = |- ∀ P : real -> bool, ∀ Q : bool, ∀ x2 : real, Q ==> (∀ x : real, real_lt x x2 ==> P x) ==> (∀ x : real, x = x2 ==> P x) ==> (∀ x : real, real_lt x2 x ==> P x) ==> (∀ x : real, T ==> P x)

///|
fn init {
  @theory.register_interface("Rqe/condense_thms", theory_interface)
}
