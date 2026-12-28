// Checked-in human-readable theory interface for 100/isosceles.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/isosceles`.

///|
pub let theory_interface : String =
  #|theory "100/isosceles"
  #|
  #|thm ISOSCELES_TRIANGLE_THEOREM = |- ∀ A B C : cart(real, 'N), distance (A, C) = distance (B, C) ==> angle (C, A, B) = angle (A, B, C)
  #|thm ISOSCELES_TRIANGLE_CONVERSE = |- ∀ A B C : cart(real, 'N), angle (C, A, B) = angle (A, B, C) ∧ ¬collinear (INSERT A (INSERT B (INSERT C EMPTY[cart(real, 'N)]))) ==> distance (A, C) = distance (B, C)
  #|thm lemma = |- ∀ A B C D : cart(real, 'N), between D (A, B) ==> (orthogonal (vector_sub A B) (vector_sub C D) <=> angle (A, D, C) = real_div pi (real_of_num 2) ∧ angle (B, D, C) = real_div pi (real_of_num 2))
  #|thm ISOSCELES_TRIANGLE_1 = |- ∀ A B C D : cart(real, 'N), distance (A, C) = distance (B, C) ∧ D = midpoint (A, B) ==> angle (A, C, D) = angle (B, C, D)
  #|thm ISOSCELES_TRIANGLE_2 = |- ∀ A B C D : cart(real, 'N), between D (A, B) ∧ distance (A, C) = distance (B, C) ∧ angle (A, C, D) = angle (B, C, D) ==> orthogonal (vector_sub A B) (vector_sub C D)
  #|thm ISOSCELES_TRIANGLE_3 = |- ∀ A B C D : cart(real, 'N), between D (A, B) ∧ distance (A, C) = distance (B, C) ∧ orthogonal (vector_sub A B) (vector_sub C D) ==> D = midpoint (A, B)
  #|thm ISOSCELES_TRIANGLE_4 = |- ∀ A B C D : cart(real, 'N), D = midpoint (A, B) ∧ orthogonal (vector_sub A B) (vector_sub C D) ==> distance (A, C) = distance (B, C)
  #|thm ISOSCELES_TRIANGLE_5 = |- ∀ A B C D : cart(real, 'N), ¬collinear (INSERT D (INSERT C (INSERT A EMPTY[cart(real, 'N)]))) ∧ between D (A, B) ∧ angle (A, C, D) = angle (B, C, D) ∧ orthogonal (vector_sub A B) (vector_sub C D) ==> distance (A, C) = distance (B, C)
  #|thm ISOSCELES_TRIANGLE_6 = |- ∀ A B C D : cart(real, 'N), ¬collinear (INSERT D (INSERT C (INSERT A EMPTY[cart(real, 'N)]))) ∧ D = midpoint (A, B) ∧ angle (A, C, D) = angle (B, C, D) ==> distance (A, C) = distance (B, C)

///|
fn init {
  @theory.register_interface("100/isosceles", theory_interface)
}
