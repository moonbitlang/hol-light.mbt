// Checked-in human-readable theory interface for 100/heron.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/heron`.

///|
pub let theory_interface : String =
  #|theory "100/heron"
  #|
  #|thm HERON = |- ∀ A B C : cart(real, tybit0(`1`)), LET (λ a b c : real, LET_END (LET (λ s : real, LET_END (measure (hull convex[tybit0(`1`)] (INSERT A (INSERT B (INSERT C EMPTY[cart(real, tybit0(`1`))])))) = sqrt (real_mul s (real_mul (real_sub s a) (real_mul (real_sub s b) (real_sub s c)))))) (real_div (real_add a (real_add b c)) (real_of_num 2)))) (distance (C, B)) (distance (A, C)) (distance (B, A))

///|
fn init {
  @theory.register_interface("100/heron", theory_interface)
}
