// Checked-in human-readable theory interface for 100/arithmetic.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/arithmetic`.

///|
pub let theory_interface : String =
  #|theory "100/arithmetic"
  #|
  #|thm ARITHMETIC_PROGRESSION_LEMMA = [a : num, d : num] |- ∀ n : num, nsum (`..` 0 n) (λ i : num, a + d * i) = DIV ((n + 1) * (2 * a + n * d)) 2
  #|thm ARITHMETIC_PROGRESSION = [a : num, d : num] |- ∀ n : num, 1 <= n ==> nsum (`..` 0 (n - 1)) (λ i : num, a + d * i) = DIV (n * (2 * a + (n - 1) * d)) 2

///|
fn init {
  @theory.register_interface("100/arithmetic", theory_interface)
}
