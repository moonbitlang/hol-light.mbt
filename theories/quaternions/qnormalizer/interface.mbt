// Checked-in human-readable theory interface for Quaternions/qnormalizer.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/quaternions/qnormalizer`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/qnormalizer"
  #|
  #|thm QUAT_MUL_HX_MUL_SYM = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), ∀ a : real, quat_mul x (quat_mul (Hx a) y) = quat_mul (Hx a) (quat_mul x y)

///|
fn init {
  @theory.register_interface("Quaternions/qnormalizer", theory_interface)
}
