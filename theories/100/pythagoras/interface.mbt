// Checked-in human-readable theory interface for 100/pythagoras.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/pythagoras`.

///|
pub let theory_interface : String =
  #|theory "100/pythagoras"
  #|
  #|thm `PYTHAGORAS#v1` = |- ∀ A B C : cart(real, tybit0(`1`)), orthogonal (vector_sub A B) (vector_sub C B) ==> real_pow (vector_norm (vector_sub C A)) 2 = real_add (real_pow (vector_norm (vector_sub B A)) 2) (real_pow (vector_norm (vector_sub C B)) 2)
  #|thm PYTHAGORAS = |- ∀ A B C : cart(real, tybit0(`1`)), orthogonal (vector_sub A B) (vector_sub C B) ==> real_pow (vector_norm (vector_sub C A)) 2 = real_add (real_pow (vector_norm (vector_sub B A)) 2) (real_pow (vector_norm (vector_sub C B)) 2)

///|
fn init {
  @theory.register_interface("100/pythagoras", theory_interface)
}
