// Checked-in human-readable theory interface for Geometric_Algebra/quaternions.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/geometric_algebra/quaternions`.

///|
pub let theory_interface : String =
  #|theory "Geometric_Algebra/quaternions"
  #|
  #|const geomalg_300_quat : cart(real, tybit0(tybit0(`1`))) -> cart(real, geomalg(Three, Zero, Zero))
  #|
  #|def geomalg_300_quat = (λ _v1 : cart(real, tybit0(tybit0(`1`))), vector_add (`%` (quat_Re _v1) (mvbasis[Three, Zero, Zero] EMPTY[num])) (vector_add (`%` (Im1 _v1) (mvbasis[Three, Zero, Zero] (INSERT 2 (INSERT 3 EMPTY[num])))) (vector_add (`%` (Im2 _v1) (mvbasis[Three, Zero, Zero] (INSERT 1 (INSERT 2 EMPTY[num])))) (`%` (Im3 _v1) (vector_neg (mvbasis[Three, Zero, Zero] (INSERT 1 (INSERT 3 EMPTY[num]))))))))
  #|
  #|thm DIMINDEX_GA010 = |- dimindex UNIV[geomalg(Zero, One, Zero)] = dimindex UNIV[tybit0(`1`)]
  #|thm COMPLEX_PRODUCT_GA010 = |- ∀ x y : cart(real, geomalg(Zero, One, Zero)), geomga_mul x y = vector_add (`%` (real_sub (real_mul (setindex x EMPTY[num]) (setindex y EMPTY[num])) (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y (INSERT 1 EMPTY[num])))) (mvbasis[Zero, One, Zero] EMPTY[num])) (`%` (real_add (real_mul (setindex x EMPTY[num]) (setindex y (INSERT 1 EMPTY[num]))) (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y EMPTY[num]))) (mvbasis[Zero, One, Zero] (INSERT 1 EMPTY[num])))
  #|thm DIMINDEX_GA020 = |- dimindex UNIV[geomalg(Zero, Two, Zero)] = dimindex UNIV[tybit0(tybit0(`1`))]
  #|thm QUAT_PRODUCT_GA020 = |- ∀ x y : cart(real, geomalg(Zero, Two, Zero)), geomga_mul x y = vector_add (`%` (real_sub (real_sub (real_sub (real_mul (setindex x EMPTY[num]) (setindex y EMPTY[num])) (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y (INSERT 1 EMPTY[num])))) (real_mul (setindex x (INSERT 2 EMPTY[num])) (setindex y (INSERT 2 EMPTY[num])))) (real_mul (setindex x (INSERT 1 (INSERT 2 EMPTY[num]))) (setindex y (INSERT 1 (INSERT 2 EMPTY[num]))))) (mvbasis[Zero, Two, Zero] EMPTY[num])) (vector_add (`%` (real_add (real_mul (setindex x EMPTY[num]) (setindex y (INSERT 1 EMPTY[num]))) (real_add (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y EMPTY[num])) (real_sub (real_mul (setindex x (INSERT 2 EMPTY[num])) (setindex y (INSERT 1 (INSERT 2 EMPTY[num])))) (real_mul (setindex x (INSERT 1 (INSERT 2 EMPTY[num]))) (setindex y (INSERT 2 EMPTY[num])))))) (mvbasis[Zero, Two, Zero] (INSERT 1 EMPTY[num]))) (vector_add (`%` (real_add (real_sub (real_mul (setindex x EMPTY[num]) (setindex y (INSERT 2 EMPTY[num]))) (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y (INSERT 1 (INSERT 2 EMPTY[num]))))) (real_add (real_mul (setindex x (INSERT 2 EMPTY[num])) (setindex y EMPTY[num])) (real_mul (setindex x (INSERT 1 (INSERT 2 EMPTY[num]))) (setindex y (INSERT 1 EMPTY[num]))))) (mvbasis[Zero, Two, Zero] (INSERT 2 EMPTY[num]))) (`%` (real_add (real_mul (setindex x EMPTY[num]) (setindex y (INSERT 1 (INSERT 2 EMPTY[num])))) (real_add (real_sub (real_mul (setindex x (INSERT 1 EMPTY[num])) (setindex y (INSERT 2 EMPTY[num]))) (real_mul (setindex x (INSERT 2 EMPTY[num])) (setindex y (INSERT 1 EMPTY[num])))) (real_mul (setindex x (INSERT 1 (INSERT 2 EMPTY[num]))) (setindex y EMPTY[num])))) (mvbasis[Zero, Two, Zero] (INSERT 1 (INSERT 2 EMPTY[num]))))))
  #|thm geomalg_300_quat = |- ∀ q : cart(real, tybit0(tybit0(`1`))), geomalg_300_quat q = vector_add (`%` (quat_Re q) (mvbasis[Three, Zero, Zero] EMPTY[num])) (vector_add (`%` (Im1 q) (mvbasis[Three, Zero, Zero] (INSERT 2 (INSERT 3 EMPTY[num])))) (vector_add (`%` (Im2 q) (mvbasis[Three, Zero, Zero] (INSERT 1 (INSERT 2 EMPTY[num])))) (`%` (Im3 q) (vector_neg (mvbasis[Three, Zero, Zero] (INSERT 1 (INSERT 3 EMPTY[num])))))))
  #|thm CNJ_QUAT = |- ∀ q : cart(real, tybit0(tybit0(`1`))), conjugation (geomalg_300_quat q) = geomalg_300_quat (quat_cnj q)
  #|
  #|state pair_def geomalg_300_quat

///|
fn init {
  @theory.register_interface("Geometric_Algebra/quaternions", theory_interface)
}
