// Checked-in human-readable theory interface for Examples/sylvester_gallai.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/sylvester_gallai`.

///|
pub let theory_interface : String =
  #|theory "Examples/sylvester_gallai"
  #|
  #|thm SYLVESTER_GALLAI_LEMMA = |- ∀ p q b c : cart(real, tybit0(`1`)), between b (q, c) ∧ ¬IN p (hull affine[tybit0(`1`)] (INSERT q (INSERT c EMPTY[cart(real, tybit0(`1`))]))) ∧ orthogonal (vector_sub p q) (vector_sub c q) ∧ ¬(c = b) ∧ ¬(c = q) ==> ¬IN b (hull affine[tybit0(`1`)] (INSERT p (INSERT c EMPTY[cart(real, tybit0(`1`))]))) ∧ (∃ x : cart(real, tybit0(`1`)), IN x (hull affine[tybit0(`1`)] (INSERT p (INSERT c EMPTY[cart(real, tybit0(`1`))]))) ∧ real_lt (distance (b, x)) (distance (p, q)))
  #|thm cases_quick = |- ∀ q a b c : cart(real, 'N), collinear (INSERT q (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)])))) ∧ between b (a, c) ==> between b (q, a) ∨ between b (q, c)
  #|thm cases_lemma = |- ∀ q a b c : cart(real, 'N), collinear (INSERT q (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)])))) ==> between a (q, b) ∨ between a (q, c) ∨ between b (q, c) ∨ between b (q, a) ∨ between c (q, a) ∨ between c (q, b)
  #|thm SYLVESTER_GALLAI = |- ∀ s : cart(real, tybit0(`1`)) -> bool, FINITE s ∧ (∀ a b : cart(real, tybit0(`1`)), IN a s ∧ IN b s ∧ ¬(a = b) ==> (∃ c : cart(real, tybit0(`1`)), IN c s ∧ ¬(c = a) ∧ ¬(c = b) ∧ collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, tybit0(`1`))]))))) ==> collinear s

///|
fn init {
  @theory.register_interface("Examples/sylvester_gallai", theory_interface)
}
