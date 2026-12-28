// Checked-in human-readable theory interface for Quaternions/quaternion.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/quaternions/quaternion`.

///|
pub let theory_interface : String =
  #|theory "Quaternions/quaternion"
  #|
  #|const quat_Re : cart(real, tybit0(tybit0(`1`))) -> real
  #|const Im1 : cart(real, tybit0(tybit0(`1`))) -> real
  #|const Im2 : cart(real, tybit0(tybit0(`1`))) -> real
  #|const Im3 : cart(real, tybit0(tybit0(`1`))) -> real
  #|const quat : prod(real, prod(real, prod(real, real))) -> cart(real, tybit0(tybit0(`1`)))
  #|const Hx : real -> cart(real, tybit0(tybit0(`1`)))
  #|const quat_ii : cart(real, tybit0(tybit0(`1`)))
  #|const jj : cart(real, tybit0(tybit0(`1`)))
  #|const kk : cart(real, tybit0(tybit0(`1`)))
  #|const quat_mul : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`)))
  #|const quat_inv : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`)))
  #|const quat_pow : cart(real, tybit0(tybit0(`1`))) -> num -> cart(real, tybit0(tybit0(`1`)))
  #|const quat_cnj : cart(real, tybit0(tybit0(`1`))) -> cart(real, tybit0(tybit0(`1`)))
  #|const quat_real : cart(real, tybit0(tybit0(`1`))) -> bool
  #|
  #|def quat_Re = (λ _v1 : cart(real, tybit0(tybit0(`1`))), `$` _v1 1)
  #|def Im1 = (λ _v1 : cart(real, tybit0(tybit0(`1`))), `$` _v1 2)
  #|def Im2 = (λ _v1 : cart(real, tybit0(tybit0(`1`))), `$` _v1 3)
  #|def Im3 = (λ _v1 : cart(real, tybit0(tybit0(`1`))), `$` _v1 4)
  #|def quat = (λ _v1 : prod(real, prod(real, prod(real, real))), vector[real, tybit0(tybit0(`1`))] (CONS (FST _v1) (CONS (FST (SND _v1)) (CONS (FST (SND (SND _v1))) (CONS (SND (SND (SND _v1))) NIL[real])))))
  #|def Hx = (λ _v1 : real, quat (_v1, real_of_num 0, real_of_num 0, real_of_num 0))
  #|def quat_ii = quat (real_of_num 0, real_of_num 1, real_of_num 0, real_of_num 0)
  #|def jj = quat (real_of_num 0, real_of_num 0, real_of_num 1, real_of_num 0)
  #|def kk = quat (real_of_num 0, real_of_num 0, real_of_num 0, real_of_num 1)
  #|def quat_mul = (λ _v1 _v2 : cart(real, tybit0(tybit0(`1`))), quat (real_sub (real_sub (real_sub (real_mul (quat_Re _v1) (quat_Re _v2)) (real_mul (Im1 _v1) (Im1 _v2))) (real_mul (Im2 _v1) (Im2 _v2))) (real_mul (Im3 _v1) (Im3 _v2)), real_add (real_mul (quat_Re _v1) (Im1 _v2)) (real_add (real_mul (Im1 _v1) (quat_Re _v2)) (real_sub (real_mul (Im2 _v1) (Im3 _v2)) (real_mul (Im3 _v1) (Im2 _v2)))), real_add (real_sub (real_mul (quat_Re _v1) (Im2 _v2)) (real_mul (Im1 _v1) (Im3 _v2))) (real_add (real_mul (Im2 _v1) (quat_Re _v2)) (real_mul (Im3 _v1) (Im1 _v2))), real_add (real_mul (quat_Re _v1) (Im3 _v2)) (real_add (real_sub (real_mul (Im1 _v1) (Im2 _v2)) (real_mul (Im2 _v1) (Im1 _v2))) (real_mul (Im3 _v1) (quat_Re _v2)))))
  #|def quat_inv = (λ _v1 : cart(real, tybit0(tybit0(`1`))), quat (real_div (quat_Re _v1) (real_add (real_pow (quat_Re _v1) 2) (real_add (real_pow (Im1 _v1) 2) (real_add (real_pow (Im2 _v1) 2) (real_pow (Im3 _v1) 2)))), real_div (real_neg (Im1 _v1)) (real_add (real_pow (quat_Re _v1) 2) (real_add (real_pow (Im1 _v1) 2) (real_add (real_pow (Im2 _v1) 2) (real_pow (Im3 _v1) 2)))), real_div (real_neg (Im2 _v1)) (real_add (real_pow (quat_Re _v1) 2) (real_add (real_pow (Im1 _v1) 2) (real_add (real_pow (Im2 _v1) 2) (real_pow (Im3 _v1) 2)))), real_div (real_neg (Im3 _v1)) (real_add (real_pow (quat_Re _v1) 2) (real_add (real_pow (Im1 _v1) 2) (real_add (real_pow (Im2 _v1) 2) (real_pow (Im3 _v1) 2))))))
  #|def quat_pow = `@` (λ quat_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> cart(real, tybit0(tybit0(`1`))) -> num -> cart(real, tybit0(tybit0(`1`))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow _v1 q 0 = Hx (real_of_num 1)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow _v1 q (SUC n) = quat_mul q (quat_pow _v1 q n))) (113, 117, 97, 116, 95, 112, 111, 119)
  #|def quat_cnj = (λ _v1 : cart(real, tybit0(tybit0(`1`))), quat (quat_Re _v1, real_neg (Im1 _v1), real_neg (Im2 _v1), real_neg (Im3 _v1)))
  #|def quat_real = (λ _v1 : cart(real, tybit0(tybit0(`1`))), Im1 _v1 = real_of_num 0 ∧ Im2 _v1 = real_of_num 0 ∧ Im3 _v1 = real_of_num 0)
  #|
  #|thm QUAT_RE_DEF = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_Re x = `$` x 1
  #|thm QUAT_IM1_DEF = |- ∀ x : cart(real, tybit0(tybit0(`1`))), Im1 x = `$` x 2
  #|thm QUAT_IM2_DEF = |- ∀ x : cart(real, tybit0(tybit0(`1`))), Im2 x = `$` x 3
  #|thm QUAT_IM3_DEF = |- ∀ x : cart(real, tybit0(tybit0(`1`))), Im3 x = `$` x 4
  #|thm QUAT_COMPONENTS_DEF = |- (∀ x : cart(real, tybit0(tybit0(`1`))), quat_Re x = `$` x 1) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im1 x = `$` x 2) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im2 x = `$` x 3) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im3 x = `$` x 4)
  #|thm quat = |- ∀ x y z w : real, quat (x, y, z, w) = vector[real, tybit0(tybit0(`1`))] (CONS x (CONS y (CONS z (CONS w NIL[real]))))
  #|thm HX_DEF = |- ∀ a : real, Hx a = quat (a, real_of_num 0, real_of_num 0, real_of_num 0)
  #|thm quat_ii = |- quat_ii = quat (real_of_num 0, real_of_num 1, real_of_num 0, real_of_num 0)
  #|thm quat_jj = |- jj = quat (real_of_num 0, real_of_num 0, real_of_num 1, real_of_num 0)
  #|thm quat_kk = |- kk = quat (real_of_num 0, real_of_num 0, real_of_num 0, real_of_num 1)
  #|thm quat_mul = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_mul p q = quat (real_sub (real_sub (real_sub (real_mul (quat_Re p) (quat_Re q)) (real_mul (Im1 p) (Im1 q))) (real_mul (Im2 p) (Im2 q))) (real_mul (Im3 p) (Im3 q)), real_add (real_mul (quat_Re p) (Im1 q)) (real_add (real_mul (Im1 p) (quat_Re q)) (real_sub (real_mul (Im2 p) (Im3 q)) (real_mul (Im3 p) (Im2 q)))), real_add (real_sub (real_mul (quat_Re p) (Im2 q)) (real_mul (Im1 p) (Im3 q))) (real_add (real_mul (Im2 p) (quat_Re q)) (real_mul (Im3 p) (Im1 q))), real_add (real_mul (quat_Re p) (Im3 q)) (real_add (real_sub (real_mul (Im1 p) (Im2 q)) (real_mul (Im2 p) (Im1 q))) (real_mul (Im3 p) (quat_Re q))))
  #|thm quat_inv = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_inv q = quat (real_div (quat_Re q) (real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2)))), real_div (real_neg (Im1 q)) (real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2)))), real_div (real_neg (Im2 q)) (real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2)))), real_div (real_neg (Im3 q)) (real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2)))))
  #|thm quat_pow = [q : cart(real, tybit0(tybit0(`1`)))] |- quat_pow q 0 = Hx (real_of_num 1) ∧ (∀ n : num, quat_pow q (SUC n) = quat_mul q (quat_pow q n))
  #|thm QUAT_COMPONENTS = [x : real, y : real, z : real, w : real] |- quat_Re (quat (x, y, z, w)) = x ∧ Im1 (quat (x, y, z, w)) = y ∧ Im2 (quat (x, y, z, w)) = z ∧ Im3 (quat (x, y, z, w)) = w
  #|thm HX_COMPONENTS = |- (∀ a : real, quat_Re (Hx a) = a) ∧ (∀ a : real, Im1 (Hx a) = real_of_num 0) ∧ (∀ a : real, Im2 (Hx a) = real_of_num 0) ∧ (∀ a : real, Im3 (Hx a) = real_of_num 0)
  #|thm QUAT_UNITS_COMPONENTS = |- quat_Re quat_ii = real_of_num 0 ∧ Im1 quat_ii = real_of_num 1 ∧ Im2 quat_ii = real_of_num 0 ∧ Im3 quat_ii = real_of_num 0 ∧ quat_Re jj = real_of_num 0 ∧ Im1 jj = real_of_num 0 ∧ Im2 jj = real_of_num 1 ∧ Im3 jj = real_of_num 0 ∧ quat_Re kk = real_of_num 0 ∧ Im1 kk = real_of_num 0 ∧ Im2 kk = real_of_num 0 ∧ Im3 kk = real_of_num 1
  #|thm QUAT_EQ = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), p = q <=> quat_Re p = quat_Re q ∧ Im1 p = Im1 q ∧ Im2 p = Im2 q ∧ Im3 p = Im3 q
  #|thm QUAT = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat (quat_Re q, Im1 q, Im2 q, Im3 q) = q
  #|thm QUAT_EQ_0 = [q : cart(real, tybit0(tybit0(`1`)))] |- q = Hx (real_of_num 0) <=> real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2))) = real_of_num 0
  #|thm FORALL_QUAT = [P : cart(real, tybit0(tybit0(`1`))) -> bool] |- (∀ q : cart(real, tybit0(tybit0(`1`))), P q) <=> (∀ x y z w : real, P (quat (x, y, z, w)))
  #|thm EXISTS_QUAT = [P : cart(real, tybit0(tybit0(`1`))) -> bool] |- (∃ q : cart(real, tybit0(tybit0(`1`))), P q) <=> (∃ x y z w : real, P (quat (x, y, z, w)))
  #|thm quat_neg = [q : cart(real, tybit0(tybit0(`1`)))] |- vector_neg q = quat (real_neg (quat_Re q), real_neg (Im1 q), real_neg (Im2 q), real_neg (Im3 q))
  #|thm quat_add = [p : cart(real, tybit0(tybit0(`1`))), q : cart(real, tybit0(tybit0(`1`)))] |- vector_add p q = quat (real_add (quat_Re p) (quat_Re q), real_add (Im1 p) (Im1 q), real_add (Im2 p) (Im2 q), real_add (Im3 p) (Im3 q))
  #|thm quat_sub = [p : cart(real, tybit0(tybit0(`1`))), q : cart(real, tybit0(tybit0(`1`)))] |- vector_sub p q = vector_add p (vector_neg q)
  #|thm quat_norm = [q : cart(real, tybit0(tybit0(`1`)))] |- vector_norm q = sqrt (real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2))))
  #|thm QUAT_SQNORM = [q : cart(real, tybit0(tybit0(`1`)))] |- real_pow (vector_norm q) 2 = real_add (real_pow (quat_Re q) 2) (real_add (real_pow (Im1 q) 2) (real_add (real_pow (Im2 q) 2) (real_pow (Im3 q) 2)))
  #|thm NORM_HX = |- ∀ a : real, vector_norm (Hx a) = real_abs a
  #|thm QUAT_NORM_UNITS = |- vector_norm quat_ii = real_of_num 1 ∧ vector_norm jj = real_of_num 1 ∧ vector_norm kk = real_of_num 1
  #|thm QUAT_ADD_SYM = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = vector_add y x
  #|thm QUAT_ADD_ASSOC = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), vector_add x (vector_add y z) = vector_add (vector_add x y) z
  #|thm QUAT_ADD_LID = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_add (Hx (real_of_num 0)) x = x
  #|thm QUAT_ADD_LINV = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_add (vector_neg x) x = Hx (real_of_num 0)
  #|thm QUAT_MUL_HX_SYM = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ a : real, quat_mul q (Hx a) = quat_mul (Hx a) q
  #|thm QUAT_MUL_ASSOC = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x (quat_mul y z) = quat_mul (quat_mul x y) z
  #|thm QUAT_MUL_LID = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul (Hx (real_of_num 1)) x = x
  #|thm QUAT_ADD_LDISTRIB = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x (vector_add y z) = vector_add (quat_mul x y) (quat_mul x z)
  #|thm QUAT_ADD_AC = [q : cart(real, tybit0(tybit0(`1`))), p : cart(real, tybit0(tybit0(`1`))), r : cart(real, tybit0(tybit0(`1`)))] |- vector_add p q = vector_add q p ∧ vector_add (vector_add p q) r = vector_add p (vector_add q r) ∧ vector_add p (vector_add q r) = vector_add q (vector_add p r)
  #|thm QUAT_ADD_RID = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_add x (Hx (real_of_num 0)) = x
  #|thm QUAT_MUL_RID = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul x (Hx (real_of_num 1)) = x
  #|thm QUAT_ADD_RINV = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_add x (vector_neg x) = Hx (real_of_num 0)
  #|thm QUAT_ADD_RDISTRIB = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul (vector_add x y) z = vector_add (quat_mul x z) (quat_mul y z)
  #|thm QUAT_EQ_ADD_LCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), vector_add x y = vector_add x z <=> y = z
  #|thm QUAT_EQ_ADD_RCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), vector_add x z = vector_add y z <=> x = y
  #|thm QUAT_MUL_RZERO = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul x (Hx (real_of_num 0)) = Hx (real_of_num 0)
  #|thm QUAT_MUL_LZERO = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul (Hx (real_of_num 0)) x = Hx (real_of_num 0)
  #|thm QUAT_NEG_NEG = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_neg (vector_neg x) = x
  #|thm QUAT_MUL_RNEG = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul x (vector_neg y) = vector_neg (quat_mul x y)
  #|thm QUAT_MUL_LNEG = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul (vector_neg x) y = vector_neg (quat_mul x y)
  #|thm QUAT_NEG_ADD = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg (vector_add x y) = vector_add (vector_neg x) (vector_neg y)
  #|thm QUAT_NEG_0 = |- vector_neg (Hx (real_of_num 0)) = Hx (real_of_num 0)
  #|thm QUAT_EQ_ADD_LCANCEL_0 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = x <=> y = Hx (real_of_num 0)
  #|thm QUAT_EQ_ADD_RCANCEL_0 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = y <=> x = Hx (real_of_num 0)
  #|thm QUAT_LNEG_UNIQ = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = Hx (real_of_num 0) <=> x = vector_neg y
  #|thm QUAT_RNEG_UNIQ = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = Hx (real_of_num 0) <=> y = vector_neg x
  #|thm QUAT_NEG_LMUL = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg (quat_mul x y) = quat_mul (vector_neg x) y
  #|thm QUAT_NEG_RMUL = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg (quat_mul x y) = quat_mul x (vector_neg y)
  #|thm QUAT_NEG_MUL2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul (vector_neg x) (vector_neg y) = quat_mul x y
  #|thm QUAT_SUB_ADD = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add (vector_sub x y) y = x
  #|thm QUAT_SUB_ADD2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add y (vector_sub x y) = x
  #|thm QUAT_SUB_REFL = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_sub x x = Hx (real_of_num 0)
  #|thm QUAT_SUB_0 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub x y = Hx (real_of_num 0) <=> x = y
  #|thm QUAT_NEG_EQ_0 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_neg x = Hx (real_of_num 0) <=> x = Hx (real_of_num 0)
  #|thm QUAT_NEG_SUB = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg (vector_sub x y) = vector_sub y x
  #|thm QUAT_ADD_SUB = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub (vector_add x y) x = y
  #|thm QUAT_NEG_EQ = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg x = y <=> x = vector_neg y
  #|thm QUAT_NEG_MINUS1 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_neg x = quat_mul (vector_neg (Hx (real_of_num 1))) x
  #|thm QUAT_SUB_SUB = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub (vector_sub x y) x = vector_neg y
  #|thm QUAT_ADD2_SUB2 = |- ∀ a b c d : cart(real, tybit0(tybit0(`1`))), vector_sub (vector_add a b) (vector_add c d) = vector_add (vector_sub a c) (vector_sub b d)
  #|thm QUAT_SUB_LZERO = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_sub (Hx (real_of_num 0)) x = vector_neg x
  #|thm QUAT_SUB_RZERO = |- ∀ x : cart(real, tybit0(tybit0(`1`))), vector_sub x (Hx (real_of_num 0)) = x
  #|thm QUAT_SUB_LNEG = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub (vector_neg x) y = vector_neg (vector_add x y)
  #|thm QUAT_SUB_RNEG = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub x (vector_neg y) = vector_add x y
  #|thm QUAT_SUB_NEG2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub (vector_neg x) (vector_neg y) = vector_sub y x
  #|thm QUAT_SUB_TRIANGLE = |- ∀ a b c : cart(real, tybit0(tybit0(`1`))), vector_add (vector_sub a b) (vector_sub b c) = vector_sub a c
  #|thm QUAT_EQ_SUB_LADD = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), x = vector_sub y z <=> vector_add x z = y
  #|thm QUAT_EQ_SUB_RADD = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), vector_sub x y = z <=> x = vector_add z y
  #|thm QUAT_SUB_SUB2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub x (vector_sub x y) = y
  #|thm QUAT_ADD_SUB2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub x (vector_add x y) = vector_neg y
  #|thm QUAT_EQ_NEG2 = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), vector_neg x = vector_neg y <=> x = y
  #|thm QUAT_SUB_LDISTRIB = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x (vector_sub y z) = vector_sub (quat_mul x y) (quat_mul x z)
  #|thm QUAT_SUB_RDISTRIB = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul (vector_sub x y) z = vector_sub (quat_mul x z) (quat_mul y z)
  #|thm QUAT_MUL_2 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul (Hx (real_of_num 2)) x = vector_add x x
  #|thm QUAT_II_NZ = |- ¬(quat_ii = Hx (real_of_num 0))
  #|thm QUAT_JJ_NZ = |- ¬(jj = Hx (real_of_num 0))
  #|thm QUAT_KK_NZ = |- ¬(kk = Hx (real_of_num 0))
  #|thm QUAT_MUL_LINV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ¬(q = Hx (real_of_num 0)) ==> quat_mul (quat_inv q) q = Hx (real_of_num 1)
  #|thm QUAT_ENTIRE = |- ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul x y = Hx (real_of_num 0) <=> x = Hx (real_of_num 0) ∨ y = Hx (real_of_num 0)
  #|thm QUAT_MUL_RINV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ¬(q = Hx (real_of_num 0)) ==> quat_mul q (quat_inv q) = Hx (real_of_num 1)
  #|thm HX_INJ = |- ∀ x y : real, Hx x = Hx y <=> x = y
  #|thm HX_NEG = |- ∀ x : real, Hx (real_neg x) = vector_neg (Hx x)
  #|thm HX_ADD = |- ∀ x y : real, Hx (real_add x y) = vector_add (Hx x) (Hx y)
  #|thm HX_SUB = |- ∀ x y : real, Hx (real_sub x y) = vector_sub (Hx x) (Hx y)
  #|thm HX_INV = |- ∀ x : real, Hx (real_inv x) = quat_inv (Hx x)
  #|thm HX_MUL = |- ∀ x y : real, Hx (real_mul x y) = quat_mul (Hx x) (Hx y)
  #|thm HX_POW = |- ∀ x : real, ∀ n : num, Hx (real_pow x n) = quat_pow (Hx x) n
  #|thm HX_ABS = |- ∀ x : real, Hx (real_abs x) = Hx (vector_norm (Hx x))
  #|thm QUAT_ADD_COMPONENTS = |- (∀ x y : cart(real, tybit0(tybit0(`1`))), quat_Re (vector_add x y) = real_add (quat_Re x) (quat_Re y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im1 (vector_add x y) = real_add (Im1 x) (Im1 y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im2 (vector_add x y) = real_add (Im2 x) (Im2 y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im3 (vector_add x y) = real_add (Im3 x) (Im3 y))
  #|thm QUAT_NEG_COMPONENTS = |- (∀ x : cart(real, tybit0(tybit0(`1`))), quat_Re (vector_neg x) = real_neg (quat_Re x)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im1 (vector_neg x) = real_neg (Im1 x)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im2 (vector_neg x) = real_neg (Im2 x)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), Im3 (vector_neg x) = real_neg (Im3 x))
  #|thm QUAT_SUB_COMPONENTS = |- (∀ x y : cart(real, tybit0(tybit0(`1`))), quat_Re (vector_sub x y) = real_sub (quat_Re x) (quat_Re y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im1 (vector_sub x y) = real_sub (Im1 x) (Im1 y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im2 (vector_sub x y) = real_sub (Im2 x) (Im2 y)) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), Im3 (vector_sub x y) = real_sub (Im3 x) (Im3 y))
  #|thm QUAT_EXPAND = |- ∀ q : cart(real, tybit0(tybit0(`1`))), q = vector_add (Hx (quat_Re q)) (vector_add (quat_mul quat_ii (Hx (Im1 q))) (vector_add (quat_mul jj (Hx (Im2 q))) (quat_mul kk (Hx (Im3 q)))))
  #|thm QUAT_TRAD = |- ∀ x y z w : real, quat (x, y, z, w) = vector_add (Hx x) (vector_add (quat_mul quat_ii (Hx y)) (vector_add (quat_mul jj (Hx z)) (quat_mul kk (Hx w))))
  #|thm QUAT_MUL_UNITS_COMPONENTS = |- (∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_mul q quat_ii) = real_neg (Im1 q) ∧ quat_Re (quat_mul quat_ii q) = real_neg (Im1 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_mul q quat_ii) = quat_Re q ∧ Im1 (quat_mul quat_ii q) = quat_Re q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_mul q quat_ii) = Im3 q ∧ Im2 (quat_mul quat_ii q) = real_neg (Im3 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_mul q quat_ii) = real_neg (Im2 q) ∧ Im3 (quat_mul quat_ii q) = Im2 q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_mul q jj) = real_neg (Im2 q) ∧ quat_Re (quat_mul jj q) = real_neg (Im2 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_mul q jj) = real_neg (Im3 q) ∧ Im1 (quat_mul jj q) = Im3 q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_mul q jj) = quat_Re q ∧ Im2 (quat_mul jj q) = quat_Re q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_mul q jj) = Im1 q ∧ Im3 (quat_mul jj q) = real_neg (Im1 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_mul q kk) = real_neg (Im3 q) ∧ quat_Re (quat_mul kk q) = real_neg (Im3 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_mul q kk) = Im2 q ∧ Im1 (quat_mul kk q) = real_neg (Im2 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_mul q kk) = real_neg (Im1 q) ∧ Im2 (quat_mul kk q) = Im1 q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_mul q kk) = quat_Re q ∧ Im3 (quat_mul kk q) = quat_Re q)
  #|thm QUAT_CMUL_COMPONENTS = |- (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (`%` a q) = real_mul a (quat_Re q)) ∧ (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (`%` a q) = real_mul a (Im1 q)) ∧ (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (`%` a q) = real_mul a (Im2 q)) ∧ (∀ a : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (`%` a q) = real_mul a (Im3 q))
  #|thm MUL_HX_COMPONENTS = |- (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_mul (Hx x) q) = real_mul x (quat_Re q)) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_mul q (Hx x)) = real_mul (quat_Re q) x) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_mul (Hx x) q) = real_mul x (Im1 q)) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_mul q (Hx x)) = real_mul (Im1 q) x) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_mul (Hx x) q) = real_mul x (Im2 q)) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_mul q (Hx x)) = real_mul (Im2 q) x) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_mul (Hx x) q) = real_mul x (Im3 q)) ∧ (∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_mul q (Hx x)) = real_mul (Im3 q) x)
  #|thm QUAT_POW_SUC_ALT = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow x (SUC n) = quat_mul (quat_pow x n) x
  #|thm QUAT_POW_LMUL_SYM = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_mul p q = quat_mul q p ==> quat_mul p (quat_pow q n) = quat_mul (quat_pow q n) p
  #|thm QUAT_POW_RMUL_SYM = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), ∀ m : num, quat_mul p q = quat_mul q p ==> quat_mul (quat_pow p m) q = quat_mul q (quat_pow p m)
  #|thm QUAT_POW_MUL_SYM = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), ∀ m n : num, quat_mul p q = quat_mul q p ==> quat_mul (quat_pow p m) (quat_pow q n) = quat_mul (quat_pow q n) (quat_pow p m)
  #|thm QUAT_POLY_CLAUSES = |- (∀ x y z : cart(real, tybit0(tybit0(`1`))), vector_add x (vector_add y z) = vector_add (vector_add x y) z) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), vector_add x y = vector_add y x) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), vector_add (Hx (real_of_num 0)) x = x) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), vector_neg x = quat_mul (Hx (real_neg (real_of_num 1))) x) ∧ (∀ x y : cart(real, tybit0(tybit0(`1`))), vector_sub x y = vector_add x (quat_mul (Hx (real_neg (real_of_num 1))) y)) ∧ (∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x (quat_mul y z) = quat_mul (quat_mul x y) z) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul (Hx (real_of_num 1)) x = x) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul x (Hx (real_of_num 1)) = x) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul (Hx (real_of_num 0)) x = Hx (real_of_num 0)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), quat_mul x (Hx (real_of_num 0)) = Hx (real_of_num 0)) ∧ (∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x (vector_add y z) = vector_add (quat_mul x y) (quat_mul x z)) ∧ (∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul (vector_add y z) x = vector_add (quat_mul y x) (quat_mul z x)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), quat_pow x 0 = Hx (real_of_num 1)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow x (SUC n) = quat_mul x (quat_pow x n)) ∧ (∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow x (SUC n) = quat_mul (quat_pow x n) x)
  #|thm QUAT_INV_0 = |- quat_inv (Hx (real_of_num 0)) = Hx (real_of_num 0)
  #|thm QUAT_INV_1 = |- quat_inv (Hx (real_of_num 1)) = Hx (real_of_num 1)
  #|thm QUAT_EQ_MUL_LCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x y = quat_mul x z <=> x = Hx (real_of_num 0) ∨ y = z
  #|thm QUAT_EQ_MUL_RCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), quat_mul x z = quat_mul y z <=> x = y ∨ z = Hx (real_of_num 0)
  #|thm QUAT_MUL_LCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), ¬(x = Hx (real_of_num 0)) ∧ quat_mul x y = quat_mul x z ==> y = z
  #|thm QUAT_MUL_RCANCEL = |- ∀ x y z : cart(real, tybit0(tybit0(`1`))), ¬(x = Hx (real_of_num 0)) ∧ quat_mul y x = quat_mul z x ==> y = z
  #|thm QUAT_INV_MUL = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_inv (quat_mul p q) = quat_mul (quat_inv q) (quat_inv p)
  #|thm QUAT_POW_INV = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow (quat_inv x) n = quat_inv (quat_pow x n)
  #|thm QUAT_INV_0_EQ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_inv q = Hx (real_of_num 0) <=> q = Hx (real_of_num 0)
  #|thm QUAT_INV_INV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_inv (quat_inv q) = q
  #|thm QUAT_POW_ADD = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ m n : num, quat_pow x (m + n) = quat_mul (quat_pow x m) (quat_pow x n)
  #|thm QUAT_POW_POW = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ m n : num, quat_pow (quat_pow x m) n = quat_pow x (m * n)
  #|thm QUAT_POW_1 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_pow x 1 = x
  #|thm QUAT_POW_2 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), quat_pow x 2 = quat_mul x x
  #|thm QUAT_POW_NEG = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow (vector_neg x) n = COND (EVEN n) (quat_pow x n) (vector_neg (quat_pow x n))
  #|thm QUAT_POW_ONE = |- ∀ n : num, quat_pow (Hx (real_of_num 1)) n = Hx (real_of_num 1)
  #|thm QUAT_MUL_POW_SYM = |- ∀ n : num, ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul x y = quat_mul y x ==> quat_mul x (quat_pow y n) = quat_mul (quat_pow y n) x
  #|thm QUAT_POW_MUL = |- ∀ n : num, ∀ x y : cart(real, tybit0(tybit0(`1`))), quat_mul x y = quat_mul y x ==> quat_pow (quat_mul x y) n = quat_mul (quat_pow x n) (quat_pow y n)
  #|thm QUAT_POW_UNITS_2 = |- quat_pow quat_ii 2 = vector_neg (Hx (real_of_num 1)) ∧ quat_pow jj 2 = vector_neg (Hx (real_of_num 1)) ∧ quat_pow kk 2 = vector_neg (Hx (real_of_num 1))
  #|thm QUAT_POW_EQ_0 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow x n = Hx (real_of_num 0) <=> x = Hx (real_of_num 0) ∧ ¬(n = 0)
  #|thm QUAT_POW_ZERO = |- ∀ n : num, quat_pow (Hx (real_of_num 0)) n = COND (n = 0) (Hx (real_of_num 1)) (Hx (real_of_num 0))
  #|thm QUAT_INV_UNITS = |- quat_inv quat_ii = vector_neg quat_ii ∧ quat_inv jj = vector_neg jj ∧ quat_inv kk = vector_neg kk
  #|thm QUAT_VEC_0 = |- vec[tybit0(tybit0(`1`))] 0 = Hx (real_of_num 0)
  #|thm QUAT_NORM_ZERO = |- ∀ q : cart(real, tybit0(tybit0(`1`))), vector_norm q = real_of_num 0 <=> q = Hx (real_of_num 0)
  #|thm QUAT_NORM_NUM = |- ∀ n : num, vector_norm (Hx (real_of_num n)) = real_of_num n
  #|thm QUAT_NORM_0 = |- vector_norm (Hx (real_of_num 0)) = real_of_num 0
  #|thm QUAT_NORM_NZ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), real_lt (real_of_num 0) (vector_norm q) <=> ¬(q = Hx (real_of_num 0))
  #|thm QUAT_NORM_MUL = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), vector_norm (quat_mul p q) = real_mul (vector_norm p) (vector_norm q)
  #|thm QUAT_NORM_POW = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, vector_norm (quat_pow q n) = real_pow (vector_norm q) n
  #|thm QUAT_NORM_INV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), vector_norm (quat_inv q) = real_inv (vector_norm q)
  #|thm QUAT_NORM_TRIANGLE_SUB = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), real_le (vector_norm p) (real_add (vector_norm (vector_add p q)) (vector_norm q))
  #|thm QUAT_NORM_ABS_NORM = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), real_le (real_abs (real_sub (vector_norm p) (vector_norm q))) (vector_norm (vector_sub p q))
  #|thm QUAT_POW_EQ_1 = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow q n = Hx (real_of_num 1) ==> vector_norm q = real_of_num 1 ∨ n = 0
  #|thm quat_cnj = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj q = quat (quat_Re q, real_neg (Im1 q), real_neg (Im2 q), real_neg (Im3 q))
  #|thm QUAT_CNJ_INJ = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_cnj p = quat_cnj q <=> p = q
  #|thm QUAT_CNJ_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj (quat_cnj q) = q
  #|thm CNJ_HX = |- ∀ x : real, quat_cnj (Hx x) = Hx x
  #|thm QUAT_NORM_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), vector_norm (quat_cnj q) = vector_norm q
  #|thm QUAT_CNJ_NEG = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj (vector_neg q) = vector_neg (quat_cnj q)
  #|thm QUAT_CNJ_INV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj (quat_inv q) = quat_inv (quat_cnj q)
  #|thm QUAT_CNJ_ADD = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_cnj (vector_add p q) = vector_add (quat_cnj p) (quat_cnj q)
  #|thm QUAT_CNJ_SUB = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_cnj (vector_sub p q) = vector_sub (quat_cnj p) (quat_cnj q)
  #|thm QUAT_CNJ_MUL = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_cnj (quat_mul p q) = quat_mul (quat_cnj q) (quat_cnj p)
  #|thm QUAT_CNJ_POW = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_cnj (quat_pow q n) = quat_pow (quat_cnj q) n
  #|thm QUAT_CNJ_COMPONENTS = |- (∀ q : cart(real, tybit0(tybit0(`1`))), quat_Re (quat_cnj q) = quat_Re q) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im1 (quat_cnj q) = real_neg (Im1 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im2 (quat_cnj q) = real_neg (Im2 q)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), Im3 (quat_cnj q) = real_neg (Im3 q))
  #|thm QUAT_CNJ_UNITS = |- quat_cnj quat_ii = vector_neg quat_ii ∧ quat_cnj jj = vector_neg jj ∧ quat_cnj kk = vector_neg kk
  #|thm CNJ_EQ_HX = |- ∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj q = Hx x <=> q = Hx x
  #|thm QUAT_CNJ_EQ_0 = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_cnj q = Hx (real_of_num 0) <=> q = Hx (real_of_num 0)
  #|thm QUAT_ADD_CNJ = |- (∀ q : cart(real, tybit0(tybit0(`1`))), vector_add q (quat_cnj q) = Hx (real_mul (real_of_num 2) (quat_Re q))) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), vector_add (quat_cnj q) q = Hx (real_mul (real_of_num 2) (quat_Re q)))
  #|thm HX_QUAT_RE_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), Hx (quat_Re q) = quat_mul (quat_inv (Hx (real_of_num 2))) (vector_add q (quat_cnj q))
  #|thm QUAT_MUL_CNJ_SYM = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_mul (quat_cnj q) q = quat_mul q (quat_cnj q)
  #|thm QUAT_NORM_POW_2 = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow (Hx (vector_norm q)) 2 = quat_mul q (quat_cnj q)
  #|thm QUAT_NORM_POW_2_ALT = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow (Hx (vector_norm q)) 2 = quat_mul (quat_cnj q) q
  #|thm QUAT_MUL_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_mul (quat_cnj q) q = quat_pow (Hx (vector_norm q)) 2 ∧ quat_mul q (quat_cnj q) = quat_pow (Hx (vector_norm q)) 2
  #|thm QUAT_INV_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_inv q = quat_mul (quat_inv (Hx (real_pow (vector_norm q) 2))) (quat_cnj q)
  #|thm QUAT_INV_EQ_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), vector_norm q = real_of_num 1 ==> quat_inv q = quat_cnj q
  #|thm QUAT_CMUL = |- ∀ c : real, ∀ x : cart(real, tybit0(tybit0(`1`))), `%` c x = quat_mul (Hx c) x
  #|thm LINEAR_QUAT_LMUL = |- ∀ c : cart(real, tybit0(tybit0(`1`))), linear (λ x : cart(real, tybit0(tybit0(`1`))), quat_mul c x)
  #|thm LINEAR_QUAT_RMUL = |- ∀ c : cart(real, tybit0(tybit0(`1`))), linear (λ x : cart(real, tybit0(tybit0(`1`))), quat_mul x c)
  #|thm BILINEAR_QUAT_MUL = |- bilinear quat_mul
  #|thm QUAT_CMUL_RID = |- ∀ x : real, `%` x (Hx (real_of_num 1)) = Hx x
  #|thm QUAT_CMUL_LID = |- ∀ q : cart(real, tybit0(tybit0(`1`))), `%` (real_of_num 1) q = q
  #|thm QUAT_DOT = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), dot p q = real_add (real_mul (quat_Re p) (quat_Re q)) (real_add (real_mul (Im1 p) (Im1 q)) (real_add (real_mul (Im2 p) (Im2 q)) (real_mul (Im3 p) (Im3 q))))
  #|thm QUAT_VSUM_COMPONENTS = |- (∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> quat_Re (vsum s f) = sum s (λ x : 'A, quat_Re (f x))) ∧ (∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> Im1 (vsum s f) = sum s (λ x : 'A, Im1 (f x))) ∧ (∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> Im2 (vsum s f) = sum s (λ x : 'A, Im2 (f x))) ∧ (∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> Im3 (vsum s f) = sum s (λ x : 'A, Im3 (f x)))
  #|thm VSUM_QUAT_LMUL = |- ∀ c : cart(real, tybit0(tybit0(`1`))), ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> vsum s (λ x : 'A, quat_mul c (f x)) = quat_mul c (vsum s f)
  #|thm VSUM_QUAT_RMUL = |- ∀ c : cart(real, tybit0(tybit0(`1`))), ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> vsum s (λ x : 'A, quat_mul (f x) c) = quat_mul (vsum s f) c
  #|thm VSUM_HX = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ==> vsum s (λ a : 'A, Hx (f a)) = Hx (sum s f)
  #|thm QUAT_CNJ_VSUM = |- ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ==> quat_cnj (vsum s f) = vsum s (λ x : 'A, quat_cnj (f x))
  #|thm VSUM_HX_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, vsum (`..` m n) (λ a : num, Hx (f a)) = Hx (sum (`..` m n) f)
  #|thm quat_real = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q <=> Im1 q = real_of_num 0 ∧ Im2 q = real_of_num 0 ∧ Im3 q = real_of_num 0
  #|thm QUAT_REAL = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q <=> Hx (quat_Re q) = q
  #|thm QUAT_REAL_CNJ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q <=> quat_cnj q = q
  #|thm QUAT_REAL_EXISTS = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q <=> (∃ x : real, q = Hx x)
  #|thm QUAT_FORALL_REAL = [P : cart(real, tybit0(tybit0(`1`))) -> bool] |- (∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q ==> P q) <=> (∀ x : real, P (Hx x))
  #|thm QUAT_EXISTS_REAL = [P : cart(real, tybit0(tybit0(`1`))) -> bool] |- (∃ q : cart(real, tybit0(tybit0(`1`))), quat_real q ∧ P q) <=> (∃ x : real, P (Hx x))
  #|thm REAL_HX = |- ∀ x : real, quat_real (Hx x)
  #|thm REAL_MUL_HX = |- ∀ x : real, ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real (quat_mul (Hx x) q) <=> x = real_of_num 0 ∨ quat_real q
  #|thm QUAT_REAL_ADD = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_real p ∧ quat_real q ==> quat_real (vector_add p q)
  #|thm QUAT_REAL_NEG = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q ==> quat_real (vector_neg q)
  #|thm QUAT_REAL_SUB = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_real p ∧ quat_real q ==> quat_real (vector_sub p q)
  #|thm QUAT_REAL_MUL = |- ∀ p q : cart(real, tybit0(tybit0(`1`))), quat_real p ∧ quat_real q ==> quat_real (quat_mul p q)
  #|thm QUAT_REAL_POW = |- ∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_real q ==> quat_real (quat_pow q n)
  #|thm QUAT_REAL_INV = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q ==> quat_real (quat_inv q)
  #|thm QUAT_REAL_INV_EQ = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real (quat_inv q) <=> quat_real q
  #|thm QUAT_REAL_VSUM = |- ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ∧ (∀ a : 'A, IN a s ==> quat_real (f a)) ==> quat_real (vsum s f)
  #|thm QUAT_REAL_SEGMENT = |- ∀ a b x : cart(real, tybit0(tybit0(`1`))), IN x (closed_segment (CONS (a, b) NIL[prod(cart(real, tybit0(tybit0(`1`))), cart(real, tybit0(tybit0(`1`))))])) ∧ quat_real a ∧ quat_real b ==> quat_real x
  #|thm IN_SEGMENT_HX = |- ∀ a b x : real, IN (Hx x) (closed_segment (CONS (Hx a, Hx b) NIL[prod(cart(real, tybit0(tybit0(`1`))), cart(real, tybit0(tybit0(`1`))))])) <=> real_le a x ∧ real_le x b ∨ real_le b x ∧ real_le x a
  #|thm IN_SEGMENT_HX_GEN = |- ∀ a b : real, ∀ x : cart(real, tybit0(tybit0(`1`))), IN x (closed_segment (CONS (Hx a, Hx b) NIL[prod(cart(real, tybit0(tybit0(`1`))), cart(real, tybit0(tybit0(`1`))))])) <=> quat_real x ∧ (real_le a (quat_Re x) ∧ real_le (quat_Re x) b ∨ real_le b (quat_Re x) ∧ real_le (quat_Re x) a)
  #|thm QUAT_RE_POS_SEGMENT = |- ∀ a b x : cart(real, tybit0(tybit0(`1`))), IN x (closed_segment (CONS (a, b) NIL[prod(cart(real, tybit0(tybit0(`1`))), cart(real, tybit0(tybit0(`1`))))])) ∧ real_lt (real_of_num 0) (quat_Re a) ∧ real_lt (real_of_num 0) (quat_Re b) ==> real_lt (real_of_num 0) (quat_Re x)
  #|thm QUAT_CONVEX_REAL = |- convex quat_real
  #|thm IMAGE_HX = |- ∀ s : real -> bool, IMAGE Hx s = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(tybit0(`1`))), ∃ q : cart(real, tybit0(tybit0(`1`))), SETSPEC `GEN%PVAR%1` (quat_real q ∧ IN (quat_Re q) s) q)
  #|thm QUAT_REAL_NORM = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q ==> vector_norm q = real_abs (quat_Re q)
  #|thm QUAT_REAL_NORM_POS = |- ∀ q : cart(real, tybit0(tybit0(`1`))), quat_real q ∧ real_le (real_of_num 0) (quat_Re q) ==> vector_norm q = quat_Re q
  #|thm QUAT_NORM_VSUM_SUM_RE = |- ∀ f : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> quat_real (f x) ∧ real_le (real_of_num 0) (quat_Re (f x))) ==> vector_norm (vsum s f) = sum s (λ x : 'A, quat_Re (f x))
  #|thm QUAT_NORM_VSUM_BOUND = |- ∀ s : 'A -> bool, ∀ f g : 'A -> cart(real, tybit0(tybit0(`1`))), FINITE s ∧ (∀ x : 'A, IN x s ==> quat_real (g x) ∧ real_le (vector_norm (f x)) (quat_Re (g x))) ==> real_le (vector_norm (vsum s f)) (vector_norm (vsum s g))
  #|thm QUAT_NORM_VSUM_BOUND_SUBSET = |- ∀ f g : 'A -> cart(real, tybit0(tybit0(`1`))), ∀ s t : 'A -> bool, FINITE s ∧ SUBSET t s ∧ (∀ x : 'A, IN x s ==> quat_real (g x) ∧ real_le (vector_norm (f x)) (quat_Re (g x))) ==> real_le (vector_norm (vsum t f)) (vector_norm (vsum s g))
  #|
  #|state pair_def QUAT_RE_DEF
  #|state pair_def QUAT_IM1_DEF
  #|state pair_def QUAT_IM2_DEF
  #|state pair_def QUAT_IM3_DEF
  #|state pair_def quat
  #|state pair_def HX_DEF
  #|state pair_def quat_ii
  #|state pair_def quat_jj
  #|state pair_def quat_kk
  #|state pair_def quat_mul
  #|state pair_def quat_inv
  #|state pair_def (|- quat_pow = `@` (λ quat_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> cart(real, tybit0(tybit0(`1`))) -> num -> cart(real, tybit0(tybit0(`1`))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow _v1 q 0 = Hx (real_of_num 1)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow _v1 q (SUC n) = quat_mul q (quat_pow _v1 q n))) (113, 117, 97, 116, 95, 112, 111, 119))
  #|state pair_def quat_pow
  #|state pair_def quat_cnj
  #|state pair_def quat_real
  #|state spec ["quat_pow"] (|- ∃ quat_pow : cart(real, tybit0(tybit0(`1`))) -> num -> cart(real, tybit0(tybit0(`1`))), (∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow q 0 = Hx (real_of_num 1)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow q (SUC n) = quat_mul q (quat_pow q n))) => (|- (∀ q : cart(real, tybit0(tybit0(`1`))), quat_pow q 0 = Hx (real_of_num 1)) ∧ (∀ q : cart(real, tybit0(tybit0(`1`))), ∀ n : num, quat_pow q (SUC n) = quat_mul q (quat_pow q n)))

///|
fn init {
  @theory.register_interface("Quaternions/quaternion", theory_interface)
}
