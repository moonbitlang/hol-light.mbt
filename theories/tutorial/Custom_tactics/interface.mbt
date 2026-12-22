// Checked-in human-readable theory interface for Tutorial/Custom_tactics.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Custom_tactics`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Custom_tactics"
  #|
  #|thm SQRT_2_POW = |- real_pow (sqrt (real_of_num 2)) 2 = real_of_num 2
  #|thm KOCHEN_SPECKER_LEMMA = |- ∀ P : cart(real, tybit1(`1`)) -> bool, (∀ x y : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ ¬(y = vec[tybit1(`1`)] 0) ∧ orthogonal x y ∧ ¬P x ==> P y) ∧ (∀ x y z : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ ¬(y = vec[tybit1(`1`)] 0) ∧ ¬(z = vec[tybit1(`1`)] 0) ∧ orthogonal x y ∧ orthogonal x z ∧ orthogonal y z ∧ P x ∧ P y ==> ¬P z) ==> F
  #|thm NONTRIVIAL_CROSS = |- ∀ x y : cart(real, tybit1(`1`)), orthogonal x y ∧ ¬(x = vec[tybit1(`1`)] 0) ∧ ¬(y = vec[tybit1(`1`)] 0) ==> ¬(cross x y = vec[tybit1(`1`)] 0)
  #|thm KOCHEN_SPECKER_PARADOX = |- ¬(∃ spin : cart(real, tybit1(`1`)) -> num, ∀ x y z : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ ¬(y = vec[tybit1(`1`)] 0) ∧ ¬(z = vec[tybit1(`1`)] 0) ∧ orthogonal x y ∧ orthogonal x z ∧ orthogonal y z ==> spin x = 0 ∧ spin y = 1 ∧ spin z = 1 ∨ spin x = 1 ∧ spin y = 0 ∧ spin z = 1 ∨ spin x = 1 ∧ spin y = 1 ∧ spin z = 0)

///|
fn init {
  @theory.register_interface("Tutorial/Custom_tactics", theory_interface)
}
