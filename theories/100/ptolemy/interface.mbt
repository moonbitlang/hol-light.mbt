// Checked-in human-readable theory interface for 100/ptolemy.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/ptolemy`.

///|
pub let theory_interface : String =
  #|theory "100/ptolemy"
  #|
  #|thm DOT_VECTOR = [x1 : real, x2 : real, y1 : real, y2 : real] |- dot (vector[real, tybit0(`1`)] (CONS x1 (CONS y1 NIL[real]))) (vector[real, tybit0(`1`)] (CONS x2 (CONS y2 NIL[real]))) = real_add (real_mul x1 x2) (real_mul y1 y2)
  #|thm DIST_SEGMENT_LEMMA = [centre : cart(real, tybit0(`1`)), radius : real] |- ∀ a1 a2 : real, real_le (real_of_num 0) a1 ∧ real_le a1 a2 ∧ real_le a2 (real_mul (real_of_num 2) pi) ∧ real_le (real_of_num 0) radius ==> distance (vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos a1) (CONS (sin a1) NIL[real])))), vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos a2) (CONS (sin a2) NIL[real]))))) = real_mul (real_of_num 2) (real_mul radius (sin (real_div (real_sub a2 a1) (real_of_num 2))))
  #|thm PTOLEMY = |- ∀ A B C D : cart(real, tybit0(`1`)), ∀ a b c d : real, ∀ centre : cart(real, tybit0(`1`)), ∀ radius : real, A = vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos a) (CONS (sin a) NIL[real])))) ∧ B = vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos b) (CONS (sin b) NIL[real])))) ∧ C = vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos c) (CONS (sin c) NIL[real])))) ∧ D = vector_add centre (`%` radius (vector[real, tybit0(`1`)] (CONS (cos d) (CONS (sin d) NIL[real])))) ∧ real_le (real_of_num 0) radius ∧ real_le (real_of_num 0) a ∧ real_le a b ∧ real_le b c ∧ real_le c d ∧ real_le d (real_mul (real_of_num 2) pi) ==> real_mul (distance (A, C)) (distance (B, D)) = real_add (real_mul (distance (A, B)) (distance (C, D))) (real_mul (distance (A, D)) (distance (B, C)))

///|
fn init {
  @theory.register_interface("100/ptolemy", theory_interface)
}
