// Checked-in human-readable theory interface for Examples/borsuk.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/borsuk`.

///|
pub let theory_interface : String =
  #|theory "Examples/borsuk"
  #|
  #|thm THEOREM_1 = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit0(`1`)), continuous_on f (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ x : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (vector_norm x = real_of_num 1) x)) ==> (∃ x : cart(real, tybit1(`1`)), vector_norm x = real_of_num 1 ∧ f (vector_neg x) = f x)
  #|thm BORSUK_ULAM = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit0(`1`)), ∀ a : cart(real, tybit1(`1`)), ∀ r : real, real_le (real_of_num 0) r ∧ continuous_on f (GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ z : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (vector_norm (vector_sub z a) = r) z)) ==> (∃ x : cart(real, tybit1(`1`)), vector_norm x = r ∧ f (vector_add a x) = f (vector_sub a x))

///|
fn init {
  @theory.register_interface("Examples/borsuk", theory_interface)
}
