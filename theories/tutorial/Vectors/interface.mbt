// Checked-in human-readable theory interface for Tutorial/Vectors.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Vectors`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Vectors"
  #|
  #|const cross : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`))
  #|
  #|def cross = (λ _v1 _v2 : cart(real, tybit1(`1`)), vector[real, tybit1(`1`)] (CONS (real_sub (real_mul (`$` _v1 2) (`$` _v2 3)) (real_mul (`$` _v1 3) (`$` _v2 2))) (CONS (real_sub (real_mul (`$` _v1 3) (`$` _v2 1)) (real_mul (`$` _v1 1) (`$` _v2 3))) (CONS (real_sub (real_mul (`$` _v1 1) (`$` _v2 2)) (real_mul (`$` _v1 2) (`$` _v2 1))) NIL[real]))))
  #|
  #|thm FORALL_3 = [P : num -> bool] |- (∀ i : num, 1 <= i ∧ i <= 3 ==> P i) <=> P 1 ∧ P 2 ∧ P 3
  #|thm SUM_3 = |- ∀ t : num -> real, sum (`..` 1 3) t = real_add (t 1) (real_add (t 2) (t 3))
  #|thm VECTOR_3 = [x : real, y : real, z : real] |- `$` (vector[real, tybit1(`1`)] (CONS x (CONS y (CONS z NIL[real])))) 1 = x ∧ `$` (vector[real, tybit1(`1`)] (CONS x (CONS y (CONS z NIL[real])))) 2 = y ∧ `$` (vector[real, tybit1(`1`)] (CONS x (CONS y (CONS z NIL[real])))) 3 = z
  #|thm DOT_VECTOR = [x1 : real, x2 : real, y1 : real, y2 : real, z1 : real, z2 : real] |- dot (vector[real, tybit1(`1`)] (CONS x1 (CONS y1 (CONS z1 NIL[real])))) (vector[real, tybit1(`1`)] (CONS x2 (CONS y2 (CONS z2 NIL[real])))) = real_add (real_mul x1 x2) (real_add (real_mul y1 y2) (real_mul z1 z2))
  #|thm VECTOR_ZERO = [x : real, y : real, z : real] |- vector[real, tybit1(`1`)] (CONS x (CONS y (CONS z NIL[real]))) = vec[tybit1(`1`)] 0 <=> x = real_of_num 0 ∧ y = real_of_num 0 ∧ z = real_of_num 0
  #|thm ORTHOGONAL_VECTOR = [x1 : real, x2 : real, y1 : real, y2 : real, z1 : real, z2 : real] |- orthogonal (vector[real, tybit1(`1`)] (CONS x1 (CONS y1 (CONS z1 NIL[real])))) (vector[real, tybit1(`1`)] (CONS x2 (CONS y2 (CONS z2 NIL[real])))) <=> real_add (real_mul x1 x2) (real_add (real_mul y1 y2) (real_mul z1 z2)) = real_of_num 0
  #|thm cross = |- ∀ a b : cart(real, tybit1(`1`)), cross a b = vector[real, tybit1(`1`)] (CONS (real_sub (real_mul (`$` a 2) (`$` b 3)) (real_mul (`$` a 3) (`$` b 2))) (CONS (real_sub (real_mul (`$` a 3) (`$` b 1)) (real_mul (`$` a 1) (`$` b 3))) (CONS (real_sub (real_mul (`$` a 1) (`$` b 2)) (real_mul (`$` a 2) (`$` b 1))) NIL[real])))
  #|thm ORTHOGONAL_CROSS = |- ∀ x y : cart(real, tybit1(`1`)), orthogonal (cross x y) x ∧ orthogonal (cross x y) y ∧ orthogonal x (cross x y) ∧ orthogonal y (cross x y)
  #|thm LEMMA_0 = |- ¬(basis[tybit1(`1`)] 1 = vec[tybit1(`1`)] 0) ∧ ¬(basis[tybit1(`1`)] 2 = vec[tybit1(`1`)] 0) ∧ ¬(basis[tybit1(`1`)] 3 = vec[tybit1(`1`)] 0)
  #|thm LEMMA_1 = |- ∀ u v : cart(real, tybit1(`1`)), dot u (cross u v) = real_of_num 0
  #|thm LEMMA_2 = |- ∀ u v : cart(real, tybit1(`1`)), dot v (cross u v) = real_of_num 0
  #|thm LEMMA_3 = |- ∀ u : cart(real, tybit1(`1`)), dot (vec[tybit1(`1`)] 0) u = real_of_num 0
  #|thm LEMMA_4 = |- ∀ u : cart(real, tybit1(`1`)), dot u (vec[tybit1(`1`)] 0) = real_of_num 0
  #|thm LEMMA_5 = |- ∀ x : cart(real, tybit1(`1`)), cross x x = vec[tybit1(`1`)] 0
  #|thm LEMMA_6 = |- ∀ u : cart(real, tybit1(`1`)), ¬(u = vec[tybit1(`1`)] 0) ==> ¬(cross u (basis[tybit1(`1`)] 1) = vec[tybit1(`1`)] 0) ∨ ¬(cross u (basis[tybit1(`1`)] 2) = vec[tybit1(`1`)] 0) ∨ ¬(cross u (basis[tybit1(`1`)] 3) = vec[tybit1(`1`)] 0)
  #|thm LEMMA_7 = |- ∀ u v w : cart(real, tybit1(`1`)), cross u v = vec[tybit1(`1`)] 0 ==> dot u (cross v w) = real_of_num 0
  #|thm NORMAL_EXISTS = |- ∀ u v : cart(real, tybit1(`1`)), ∃ w : cart(real, tybit1(`1`)), ¬(w = vec[tybit1(`1`)] 0) ∧ orthogonal u w ∧ orthogonal v w
  #|
  #|state pair_def cross

///|
fn init {
  @theory.register_interface("Tutorial/Vectors", theory_interface)
}
