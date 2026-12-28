// Checked-in human-readable theory interface for Quaternions/qisom.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/quaternions/qisom`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/qisom"
  #|
  #|const HIm : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit1(`1`))
  #|const Hv : cart(real, tybit1(`1`)) -> cart(real, tybit0(tybit0(`1`)))
  #|
  #|def HIm = (λ _v1 : cart(real, tybit0(tybit0(`1`))), vector[real, tybit1(`1`)] (CONS (`$` _v1 2) (CONS (`$` _v1 3) (CONS (`$` _v1 4) NIL[real]))))
  #|def Hv = (λ _v1 : cart(real, tybit1(`1`)), quat (real_of_num 0, `$` _v1 1, `$` _v1 2, `$` _v1 3))
  #|
  #|thm HIM_DEF = |- ∀ q : cart(real, tybit0(tybit0(`1`))), HIm q = vector[real, tybit1(`1`)] (CONS (`$` q 2) (CONS (`$` q 3) (CONS (`$` q 4) NIL[real])))
  #|thm HIM = |- ∀ x y z w : real, HIm (quat (x, y, z, w)) = vector[real, tybit1(`1`)] (CONS y (CONS z (CONS w NIL[real])))
  #|thm HIM_COMPONENT = |- (∀ q : cart(real, tybit0(tybit0(`1`))), `$` (HIm q) 1 = Im1 q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), `$` (HIm q) 2 = Im2 q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), `$` (HIm q) 3 = Im3 q)
  #|thm HIM_EQ = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), HIm p = HIm q <=> Im1 p = Im1 q ∧ Im2 p = Im2 q ∧ Im3 p = Im3 q
  #|thm HIM_HX = |- ∀ a : real, HIm (Hx a) = vec[tybit1(`1`)] 0
  #|thm HIM_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), HIm (quat_cnj q) = vector_neg (HIm q)
  #|thm HIM_MUL_HX = |- (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), HIm (quat_mul (Hx a) q) = `%` a (HIm q)) ∧ (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), HIm (quat_mul q (Hx a)) = `%` a (HIm q))
  #|thm HIM_ADD = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), HIm (vector_add p q) = vector_add (HIm p) (HIm q)
  #|thm HIM_NEG = |- ∀ q : cart(real, tybit0(tybit0(`1`))), HIm (vector_neg q) = vector_neg (HIm q)
  #|thm HIM_SUB = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), HIm (vector_sub p q) = vector_sub (HIm p) (HIm q)
  #|thm HIM_VSUM = |- ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> HIm (vsum s f) = vsum s (λ x : 'A, HIm (f x))
  #|thm CMUL_HIM = |- ∀ c : real, ∀ q : cart(real, tybit0(tybit0(`1`))), `%` c (HIm q) = HIm (quat_mul (Hx c) q)
  #|thm LINEAR_HIM = |- linear HIm
  #|thm HV = |- ∀ x : cart(real, tybit1(`1`)), Hv x = quat (real_of_num 0, `$` x 1, `$` x 2, `$` x 3)
  #|thm HV_COMPONENTS = |- (∀ x : cart(real, tybit1(`1`)), quat_Re (Hv x) = real_of_num 0) ∧ (∀ x : cart(real, tybit1(`1`)), Im1 (Hv x) = `$` x 1) ∧ (∀ x : cart(real, tybit1(`1`)), Im2 (Hv x) = `$` x 2) ∧ (∀ x : cart(real, tybit1(`1`)), Im3 (Hv x) = `$` x 3)
  #|thm HV_VEC = |- ∀ n : num, Hv (vec[tybit1(`1`)] n) = quat (real_of_num 0, real_of_num n, real_of_num n, real_of_num n)
  #|thm HV_EQ_ZERO = |- ∀ v : cart(real, tybit1(`1`)), Hv v = Hx (real_of_num 0) <=> v = vec[tybit1(`1`)] 0
  #|thm HV_ZERO = |- Hv (vec[tybit1(`1`)] 0) = Hx (real_of_num 0)
  #|thm HV_VECTOR = |- ∀ x y z : real, Hv (vector[real, tybit1(`1`)] (CONS x (CONS y (CONS z NIL[real])))) = quat (real_of_num 0, x, y, z)
  #|thm HV_BASIS = |- Hv (basis[tybit1(`1`)] 1) = quat_ii ∧ Hv (basis[tybit1(`1`)] 2) = jj ∧ Hv (basis[tybit1(`1`)] 3) = kk
  #|thm HV_ADD = |- ∀ x y : cart(real, tybit1(`1`)), Hv (vector_add x y) = vector_add (Hv x) (Hv y)
  #|thm HV_NEG = |- ∀ x : cart(real, tybit1(`1`)), Hv (vector_neg x) = vector_neg (Hv x)
  #|thm HV_SUB = |- ∀ x y : cart(real, tybit1(`1`)), Hv (vector_sub x y) = vector_sub (Hv x) (Hv y)
  #|thm HV_CMUL = |- ∀ a : real, ∀ x : cart(real, tybit1(`1`)), Hv (`%` a x) = quat_mul (Hx a) (Hv x)
  #|thm HV_VSUM = |- ∀ f : 'A -> cart(real, tybit1(`1`)), ∀ s : 'A -> bool, FINITE s ==> Hv (vsum s f) = vsum s (λ x : 'A, Hv (f x))
  #|thm HV_INJ = |- ∀ x y : cart(real, tybit1(`1`)), Hv x = Hv y <=> x = y
  #|thm LINEAR_HV = |- linear Hv
  #|thm HIM_HV = |- ∀ x : cart(real, tybit1(`1`)), HIm (Hv x) = x
  #|thm CNJ_HV = |- ∀ v : cart(real, tybit1(`1`)), quat_cnj (Hv v) = vector_neg (Hv v)
  #|thm HV_HIM = |- ∀ q : cart(real, tybit0(tybit0(`1`))), Hv (HIm q) = quat (real_of_num 0, Im1 q, Im2 q, Im3 q)
  #|thm HV_HIM_EQ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), Hv (HIm q) = q <=> quat_Re q = real_of_num 0
  #|thm DOT_HV = |- ∀ u v : cart(real, tybit1(`1`)), dot (Hv u) (Hv v) = dot u v
  #|thm NORM_HV = |- ∀ v : cart(real, tybit1(`1`)), vector_norm (Hv v) = vector_norm v
  #|thm MUL_HV_EQ_CROSS_DOT = |- ∀ x y : cart(real, tybit1(`1`)), quat_mul (Hv x) (Hv y) = vector_sub (Hv (cross x y)) (Hx (dot x y))
  #|thm ORTHOGONAL_TRANSFORMATION_QUAT_CONGRUENCE = |- ∀ q : cart(real, tybit0(tybit0(`1`))), vector_norm q = real_of_num 1 ==> orthogonal_transformation (λ x : cart(real, tybit1(`1`)), HIm (quat_mul (quat_cnj q) (quat_mul (Hv x) q)))
  #|thm ORTHOGONAL_TRANSFORMATION_QUAT_CONJUGATION = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ¬(q = Hx (real_of_num 0)) ==> orthogonal_transformation (λ x : cart(real, tybit1(`1`)), HIm (quat_mul (quat_inv q) (quat_mul (Hv x) q)))
  #|thm REFLECT_ALONG_EQ_QUAT_PRODUCT = |- ∀ v x : cart(real, tybit1(`1`)), vector_norm v = real_of_num 1 ==> reflect_along v x = HIm (quat_mul (Hv v) (quat_mul (Hv x) (Hv v)))
  #|thm REFLECT_ALONG_EQ_QUAT_CONJUGATION = |- ∀ v : cart(real, tybit1(`1`)), ¬(v = vec[tybit1(`1`)] 0) ==> reflect_along v = (λ x : cart(real, tybit1(`1`)), vector_neg (HIm (quat_mul (quat_inv (Hv v)) (quat_mul (Hv x) (Hv v)))))
  #|thm ORTHOGONAL_TRANSFORMATION_AS_QUAT_CONJUGATION = |- ∀ f : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)), orthogonal_transformation f ==> (∃ q : cart(real, tybit0(tybit0(`1`))), vector_norm q = real_of_num 1 ∧ ((∀ x : cart(real, tybit1(`1`)), f x = HIm (quat_mul (quat_inv q) (quat_mul (Hv x) q))) ∨ (∀ x : cart(real, tybit1(`1`)), f x = vector_neg (HIm (quat_mul (quat_inv q) (quat_mul (Hv x) q))))))
  #|
  #|state pair_def HIM_DEF
  #|state pair_def HV

///|
fn init {
  @theory.register_interface("Quaternions/qisom", theory_interface)
}
