// Checked-in human-readable theory interface for Quaternions/misc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/quaternions/quaternions_misc`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/misc"
  #|
  #|thm VECTOR_EQ_1 = |- ∀ u v : cart(real, `1`), u = v <=> `$` u 1 = `$` v 1
  #|thm VECTOR_EQ_2 = |- ∀ u v : cart(real, tybit0(`1`)), u = v <=> `$` u 1 = `$` v 1 ∧ `$` u 2 = `$` v 2
  #|thm VECTOR_EQ_3 = |- ∀ u v : cart(real, tybit1(`1`)), u = v <=> `$` u 1 = `$` v 1 ∧ `$` u 2 = `$` v 2 ∧ `$` u 3 = `$` v 3
  #|thm VECTOR_EQ_4 = |- ∀ u v : cart(real, tybit0(tybit0(`1`))), u = v <=> `$` u 1 = `$` v 1 ∧ `$` u 2 = `$` v 2 ∧ `$` u 3 = `$` v 3 ∧ `$` u 4 = `$` v 4
  #|thm DOT_LBASIS = |- ∀ i : num, ∀ x : cart(real, 'N), 1 <= i ∧ i <= dimindex UNIV['N] ==> dot (basis['N] i) x = `$` x i
  #|thm DOT_RBASIS = |- ∀ x : cart(real, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> dot x (basis['N] i) = `$` x i
  #|thm VECTOR_NORM_SQNORM_UNIT = |- ∀ x : cart(real, 'N), real_pow (vector_norm x) 2 = real_of_num 1 <=> vector_norm x = real_of_num 1

///|
fn init {
  @theory.register_interface("Quaternions/misc", theory_interface)
}
