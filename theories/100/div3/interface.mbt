// Checked-in human-readable theory interface for 100/div3.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/div3`.

///|
pub let theory_interface : String =
  #|theory "100/div3"
  #|
  #|thm EXP_10_CONG_3 = |- ∀ n : num, `==` (EXP 10 n) 1 (num_mod 3)
  #|thm SUM_CONG_3 = |- ∀ d : num -> num, ∀ n : num, `==` (nsum (`..` 0 n) (λ i : num, EXP 10 i * d i)) (nsum (`..` 0 n) (λ i : num, d i)) (num_mod 3)
  #|thm DIVISIBILITY_BY_3 = [n : num, d : num -> num] |- num_divides 3 (nsum (`..` 0 n) (λ i : num, EXP 10 i * d i)) <=> num_divides 3 (nsum (`..` 0 n) (λ i : num, d i))

///|
fn init {
  @theory.register_interface("100/div3", theory_interface)
}
