// Checked-in human-readable theory interface for Quaternions/qcalc.
// Verified by `moon test`; regenerate with `python3 tools/gen_interface.py theories/quaternions/qcalc`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/qcalc"
  #|
  #|thm CNJ_QUAT = |- ∀ x y z w : real, quat_cnj (quat (x, y, z, w)) = quat (x, real_neg y, real_neg z, real_neg w)

///|
fn init {
  @theory.register_interface("Quaternions/qcalc", theory_interface)
}
