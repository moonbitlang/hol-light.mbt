// Checked-in human-readable theory interface for Quaternions/qderivative.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/quaternions/qderivative`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/qderivative"
  #|
  #|thm QUAT_HAS_DERIVATIVE_CONST = |- ∀ net : net(cart(real, 'N)), ∀ p : cart(real, tybit0(tybit0(`1`))), has_derivative (λ q : cart(real, 'N), p) (λ q : cart(real, 'N), Hx (real_of_num 0)) net
  #|thm QUAT_HAS_DERIVATIVE_RMUL = |- ∀ net : net(cart(real, tybit0(tybit0(`1`)))), ∀ p : cart(real, tybit0(tybit0(`1`))), has_derivative (λ q : cart(real, tybit0(tybit0(`1`))), quat_mul q p) (λ q : cart(real, tybit0(tybit0(`1`))), quat_mul q p) net
  #|thm QUAT_HAS_DERIVATIVE_MUL_AT = |- ∀ f f' g g' : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`))), ∀ q : cart(real, tybit0(tybit0(`1`))), has_derivative f f' (at q) ∧ has_derivative g g' (at q) ==> has_derivative (λ x : cart(real, tybit0(tybit0(`1`))), quat_mul (f x) (g x)) (λ x : cart(real, tybit0(tybit0(`1`))), vector_add (quat_mul (f q) (g' x)) (quat_mul (f' x) (g q))) (at q)
  #|thm QUAT_HAS_DERIVATIVE_MUL_WITHIN = |- ∀ f f' g g' : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`))), ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ s : cart(real, tybit0(tybit0(`1`))) -> bool, has_derivative f f' (within (at q) s) ∧ has_derivative g g' (within (at q) s) ==> has_derivative (λ x : cart(real, tybit0(tybit0(`1`))), quat_mul (f x) (g x)) (λ x : cart(real, tybit0(tybit0(`1`))), vector_add (quat_mul (f q) (g' x)) (quat_mul (f' x) (g q))) (within (at q) s)
  #|thm QUAT_HAS_DERIVATIVE_SQUARE = |- ∀ q0 : cart(real, tybit0(tybit0(`1`))), has_derivative (λ q : cart(real, tybit0(tybit0(`1`))), quat_mul q q) (λ q : cart(real, tybit0(tybit0(`1`))), vector_add (quat_mul q0 q) (quat_mul q q0)) (at q0)
  #|thm QUAT_HAS_DERIVATIVE_POW = |- ∀ q0 : cart(real, tybit0(tybit0(`1`))), ∀ n : num, has_derivative (λ q : cart(real, tybit0(tybit0(`1`))), quat_pow q n) (λ q : cart(real, tybit0(tybit0(`1`))), vsum (`..` 1 n) (λ i : num, quat_mul (quat_pow q0 (n - i)) (quat_mul q (quat_pow q0 (i - 1))))) (at q0)

///|
fn init {
  @theory.register_interface("Quaternions/qderivative", theory_interface)
}
