// Checked-in human-readable theory interface for Multivariate/tarski.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/tarski`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/tarski"
  #|
  #|thm TARSKI_AXIOM_1_EUCLIDEAN = |- ∀ a b : cart(real, tybit0(`1`)), distance (a, b) = distance (b, a)
  #|thm TARSKI_AXIOM_2_EUCLIDEAN = |- ∀ a b : cart(real, '?1), ∀ p q : cart(real, '?2), ∀ r s : cart(real, '?3), distance (a, b) = distance (p, q) ∧ distance (a, b) = distance (r, s) ==> distance (p, q) = distance (r, s)
  #|thm TARSKI_AXIOM_3_EUCLIDEAN = |- ∀ a b : cart(real, '?1), ∀ c : cart(real, '?2), distance (a, b) = distance (c, c) ==> a = b
  #|thm TARSKI_AXIOM_4_EUCLIDEAN = |- ∀ a q b c : cart(real, tybit0(`1`)), ∃ x : cart(real, tybit0(`1`)), between a (q, x) ∧ distance (a, x) = distance (b, c)
  #|thm TARSKI_AXIOM_5_EUCLIDEAN = |- ∀ a b c x a' b' c' x' : cart(real, tybit0(`1`)), ¬(a = b) ∧ distance (a, b) = distance (a', b') ∧ distance (a, c) = distance (a', c') ∧ distance (b, c) = distance (b', c') ∧ between b (a, x) ∧ between b' (a', x') ∧ distance (b, x) = distance (b', x') ==> distance (c, x) = distance (c', x')
  #|thm TARSKI_AXIOM_6_EUCLIDEAN = |- ∀ a b : cart(real, '?1), between b (a, a) ==> a = b
  #|thm TARSKI_AXIOM_7_EUCLIDEAN = |- ∀ a b c p q : cart(real, tybit0(`1`)), between p (a, c) ∧ between q (b, c) ==> (∃ x : cart(real, tybit0(`1`)), between x (p, b) ∧ between x (q, a))
  #|thm TARSKI_AXIOM_8_EUCLIDEAN = |- ∃ a b c : cart(real, tybit0(`1`)), ¬between b (a, c) ∧ ¬between c (b, a) ∧ ¬between a (c, b)
  #|thm TARSKI_AXIOM_9_EUCLIDEAN = |- ∀ p q a b c : cart(real, tybit0(`1`)), ¬(p = q) ∧ distance (a, p) = distance (a, q) ∧ distance (b, p) = distance (b, q) ∧ distance (c, p) = distance (c, q) ==> between b (a, c) ∨ between c (b, a) ∨ between a (c, b)
  #|thm TARSKI_AXIOM_10_EUCLIDEAN = |- ∀ a b c d t : cart(real, 'N), between d (a, t) ∧ between d (b, c) ∧ ¬(a = d) ==> (∃ x y : cart(real, 'N), between b (a, x) ∧ between c (a, y) ∧ between t (x, y))
  #|thm TARSKI_AXIOM_11_EUCLIDEAN = |- ∀ X Y : cart(real, tybit0(`1`)) -> bool, (∃ a : cart(real, tybit0(`1`)), ∀ x y : cart(real, tybit0(`1`)), IN x X ∧ IN y Y ==> between x (a, y)) ==> (∃ b : cart(real, tybit0(`1`)), ∀ x y : cart(real, tybit0(`1`)), IN x X ∧ IN y Y ==> between b (x, y))

///|
fn init {
  @theory.register_interface("Multivariate/tarski", theory_interface)
}
