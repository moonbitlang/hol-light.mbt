// Checked-in human-readable theory interface for Multivariate/cross.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/cross`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/cross"
  #|
  #|const cross : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`))
  #|
  #|def cross = (λ _v1 _v2 : cart(real, tybit1(`1`)), vector[real, tybit1(`1`)] (CONS (real_sub (real_mul (`$` _v1 2) (`$` _v2 3)) (real_mul (`$` _v1 3) (`$` _v2 2))) (CONS (real_sub (real_mul (`$` _v1 3) (`$` _v2 1)) (real_mul (`$` _v1 1) (`$` _v2 3))) (CONS (real_sub (real_mul (`$` _v1 1) (`$` _v2 2)) (real_mul (`$` _v1 2) (`$` _v2 1))) NIL[real]))))
  #|
  #|thm cross = |- ∀ a b : cart(real, tybit1(`1`)), cross a b = vector[real, tybit1(`1`)] (CONS (real_sub (real_mul (`$` a 2) (`$` b 3)) (real_mul (`$` a 3) (`$` b 2))) (CONS (real_sub (real_mul (`$` a 3) (`$` b 1)) (real_mul (`$` a 1) (`$` b 3))) (CONS (real_sub (real_mul (`$` a 1) (`$` b 2)) (real_mul (`$` a 2) (`$` b 1))) NIL[real])))
  #|thm ORTHOGONAL_CROSS = |- ∀ x y : cart(real, tybit1(`1`)), orthogonal (cross x y) x ∧ orthogonal (cross x y) y ∧ orthogonal x (cross x y) ∧ orthogonal y (cross x y)
  #|thm CROSS_LZERO = |- ∀ x : cart(real, tybit1(`1`)), cross (vec[tybit1(`1`)] 0) x = vec[tybit1(`1`)] 0
  #|thm CROSS_RZERO = |- ∀ x : cart(real, tybit1(`1`)), cross x (vec[tybit1(`1`)] 0) = vec[tybit1(`1`)] 0
  #|thm CROSS_SKEW = |- ∀ x y : cart(real, tybit1(`1`)), cross x y = vector_neg (cross y x)
  #|thm CROSS_REFL = |- ∀ x : cart(real, tybit1(`1`)), cross x x = vec[tybit1(`1`)] 0
  #|thm CROSS_LADD = |- ∀ x y z : cart(real, tybit1(`1`)), cross (vector_add x y) z = vector_add (cross x z) (cross y z)
  #|thm CROSS_RADD = |- ∀ x y z : cart(real, tybit1(`1`)), cross x (vector_add y z) = vector_add (cross x y) (cross x z)
  #|thm CROSS_LMUL = |- ∀ c : real, ∀ x y : cart(real, tybit1(`1`)), cross (`%` c x) y = `%` c (cross x y)
  #|thm CROSS_RMUL = |- ∀ c : real, ∀ x y : cart(real, tybit1(`1`)), cross x (`%` c y) = `%` c (cross x y)
  #|thm CROSS_LNEG = |- ∀ x y : cart(real, tybit1(`1`)), cross (vector_neg x) y = vector_neg (cross x y)
  #|thm CROSS_RNEG = |- ∀ x y : cart(real, tybit1(`1`)), cross x (vector_neg y) = vector_neg (cross x y)
  #|thm CROSS_LSUB = |- ∀ x y z : cart(real, tybit1(`1`)), cross (vector_sub x y) z = vector_sub (cross x z) (cross y z)
  #|thm CROSS_RSUB = |- ∀ x y z : cart(real, tybit1(`1`)), cross x (vector_sub y z) = vector_sub (cross x y) (cross x z)
  #|thm CROSS_JACOBI = |- ∀ x y z : cart(real, tybit1(`1`)), vector_add (cross x (cross y z)) (vector_add (cross y (cross z x)) (cross z (cross x y))) = vec[tybit1(`1`)] 0
  #|thm CROSS_LAGRANGE = |- ∀ x y z : cart(real, tybit1(`1`)), cross x (cross y z) = vector_sub (`%` (dot x z) y) (`%` (dot x y) z)
  #|thm CROSS_TRIPLE = |- ∀ x y z : cart(real, tybit1(`1`)), dot (cross x y) z = dot (cross y z) x
  #|thm DOT_CROSS_SELF = |- (∀ x y : cart(real, tybit1(`1`)), dot x (cross x y) = real_of_num 0) ∧ (∀ x y : cart(real, tybit1(`1`)), dot x (cross y x) = real_of_num 0) ∧ (∀ x y : cart(real, tybit1(`1`)), dot (cross x y) y = real_of_num 0) ∧ (∀ x y : cart(real, tybit1(`1`)), dot (cross y x) y = real_of_num 0)
  #|thm CROSS_COMPONENTS = |- ∀ x y : cart(real, tybit1(`1`)), `$` (cross x y) 1 = real_sub (real_mul (`$` x 2) (`$` y 3)) (real_mul (`$` y 2) (`$` x 3)) ∧ `$` (cross x y) 2 = real_sub (real_mul (`$` x 3) (`$` y 1)) (real_mul (`$` y 3) (`$` x 1)) ∧ `$` (cross x y) 3 = real_sub (real_mul (`$` x 1) (`$` y 2)) (real_mul (`$` y 1) (`$` x 2))
  #|thm CROSS_BASIS = |- cross (basis[tybit1(`1`)] 1) (basis[tybit1(`1`)] 2) = basis[tybit1(`1`)] 3 ∧ cross (basis[tybit1(`1`)] 2) (basis[tybit1(`1`)] 1) = vector_neg (basis[tybit1(`1`)] 3) ∧ cross (basis[tybit1(`1`)] 2) (basis[tybit1(`1`)] 3) = basis[tybit1(`1`)] 1 ∧ cross (basis[tybit1(`1`)] 3) (basis[tybit1(`1`)] 2) = vector_neg (basis[tybit1(`1`)] 1) ∧ cross (basis[tybit1(`1`)] 3) (basis[tybit1(`1`)] 1) = basis[tybit1(`1`)] 2 ∧ cross (basis[tybit1(`1`)] 1) (basis[tybit1(`1`)] 3) = vector_neg (basis[tybit1(`1`)] 2)
  #|thm CROSS_BASIS_NONZERO = |- ∀ u : cart(real, tybit1(`1`)), ¬(u = vec[tybit1(`1`)] 0) ==> ¬(cross u (basis[tybit1(`1`)] 1) = vec[tybit1(`1`)] 0) ∨ ¬(cross u (basis[tybit1(`1`)] 2) = vec[tybit1(`1`)] 0) ∨ ¬(cross u (basis[tybit1(`1`)] 3) = vec[tybit1(`1`)] 0)
  #|thm CROSS_DOT_CANCEL = |- ∀ x y z : cart(real, tybit1(`1`)), dot x y = dot x z ∧ cross x y = cross x z ∧ ¬(x = vec[tybit1(`1`)] 0) ==> y = z
  #|thm NORM_CROSS_DOT = |- ∀ x y : cart(real, tybit1(`1`)), real_add (real_pow (vector_norm (cross x y)) 2) (real_pow (dot x y) 2) = real_pow (real_mul (vector_norm x) (vector_norm y)) 2
  #|thm DOT_CROSS_DET = |- ∀ x y z : cart(real, tybit1(`1`)), dot x (cross y z) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x (CONS y (CONS z NIL[cart(real, tybit1(`1`))]))))
  #|thm CROSS_CROSS_DET = |- ∀ w x y z : cart(real, tybit1(`1`)), cross (cross w x) (cross y z) = vector_sub (`%` (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS w (CONS x (CONS z NIL[cart(real, tybit1(`1`))]))))) y) (`%` (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS w (CONS x (CONS y NIL[cart(real, tybit1(`1`))]))))) z)
  #|thm DOT_CROSS = |- ∀ w x y z : cart(real, tybit1(`1`)), dot (cross w x) (cross y z) = real_sub (real_mul (dot w y) (dot x z)) (real_mul (dot w z) (dot x y))
  #|thm NORM_CROSS = |- ∀ x y : cart(real, tybit1(`1`)), real_pow (vector_norm (cross x y)) 2 = real_sub (real_mul (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2)) (real_pow (dot x y) 2)
  #|thm CROSS_EQ_0 = |- ∀ x y : cart(real, tybit1(`1`)), cross x y = vec[tybit1(`1`)] 0 <=> collinear (INSERT (vec[tybit1(`1`)] 0) (INSERT x (INSERT y EMPTY[cart(real, tybit1(`1`))])))
  #|thm CROSS_0 = |- (∀ x : cart(real, tybit1(`1`)), cross (vec[tybit1(`1`)] 0) x = vec[tybit1(`1`)] 0) ∧ (∀ x : cart(real, tybit1(`1`)), cross x (vec[tybit1(`1`)] 0) = vec[tybit1(`1`)] 0)
  #|thm CROSS_EQ_SELF = |- (∀ x y : cart(real, tybit1(`1`)), cross x y = x <=> x = vec[tybit1(`1`)] 0) ∧ (∀ x y : cart(real, tybit1(`1`)), cross x y = y <=> y = vec[tybit1(`1`)] 0)
  #|thm NORM_AND_CROSS_EQ_0 = |- ∀ x y : cart(real, tybit1(`1`)), dot x y = real_of_num 0 ∧ cross x y = vec[tybit1(`1`)] 0 <=> x = vec[tybit1(`1`)] 0 ∨ y = vec[tybit1(`1`)] 0
  #|thm BILINEAR_CROSS = |- bilinear cross
  #|thm CROSS_MATRIX_MUL = |- ∀ A : cart(cart(real, tybit1(`1`)), tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), matrix_vector_mul (transp A) (cross (matrix_vector_mul A x) (matrix_vector_mul A y)) = `%` (det A) (cross x y)
  #|thm CROSS_ORTHOGONAL_MATRIX = |- ∀ A : cart(cart(real, tybit1(`1`)), tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), orthogonal_matrix A ==> cross (matrix_vector_mul A x) (matrix_vector_mul A y) = `%` (det A) (matrix_vector_mul A (cross x y))
  #|thm CROSS_ROTATION_MATRIX = |- ∀ A : cart(cart(real, tybit1(`1`)), tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), rotation_matrix A ==> cross (matrix_vector_mul A x) (matrix_vector_mul A y) = matrix_vector_mul A (cross x y)
  #|thm CROSS_ROTOINVERSION_MATRIX = |- ∀ A : cart(cart(real, tybit1(`1`)), tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), rotoinversion_matrix A ==> cross (matrix_vector_mul A x) (matrix_vector_mul A y) = vector_neg (matrix_vector_mul A (cross x y))
  #|thm CROSS_ORTHOGONAL_TRANSFORMATION = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), orthogonal_transformation f ==> cross (f x) (f y) = `%` (det (matrix f)) (f (cross x y))
  #|thm CROSS_LINEAR_IMAGE = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), linear f ∧ (∀ x : cart(real, tybit1(`1`)), vector_norm (f x) = vector_norm x) ∧ det (matrix f) = real_of_num 1 ==> cross (f x) (f y) = f (cross x y)
  #|thm CONTINUOUS_CROSS = |- ∀ net : net('A), ∀ f g : 'A -> cart(real, tybit1(`1`)), continuous f net ∧ continuous g net ==> continuous (λ x : 'A, cross (f x) (g x)) net
  #|thm CONTINUOUS_ON_CROSS = |- ∀ f g : cart(real, 'N) -> cart(real, tybit1(`1`)), ∀ s : cart(real, 'N) -> bool, continuous_on f s ∧ continuous_on g s ==> continuous_on (λ x : cart(real, 'N), cross (f x) (g x)) s
  #|thm CROSS_LINEAR_IMAGE_WEAK = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), ∀ x y : cart(real, tybit1(`1`)), linear f ∧ (∀ x : cart(real, tybit1(`1`)), vector_norm (f x) = vector_norm x) ∧ (2 <= dimindex UNIV[tybit1(`1`)] ==> det (matrix f) = real_of_num 1) ==> cross (f x) (f y) = f (cross x y)
  #|
  #|state pair_def cross

///|
fn init {
  @theory.register_interface("Multivariate/cross", theory_interface)
}
