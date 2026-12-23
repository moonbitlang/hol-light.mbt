// Checked-in human-readable theory interface for Rqe/poly_ext.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/poly_ext`.

///|
pub let theory_interface : String =
  #|theory "Rqe/poly_ext"
  #|
  #|thm POLY = [__c__ : real, __h__ : real, __t__ : list(real), x : real] |- poly NIL[real] x = real_of_num 0 ∧ poly (CONS __c__ NIL[real]) x = __c__ ∧ poly (CONS __h__ __t__) x = real_add __h__ (real_mul x (poly __t__ x))
  #|thm POLY_DIFF_CLAUSES = [c : real, h : real, t : list(real)] |- poly_diff NIL[real] = NIL[real] ∧ poly_diff (CONS c NIL[real]) = NIL[real] ∧ poly_diff (CONS h t) = poly_diff_aux 1 t
  #|thm POLY_DIFF_LEMMA = |- ∀ l : list(real), ∀ n : num, ∀ x : real, diffl (λ x : real, real_mul (real_pow x (SUC n)) (poly l x)) (real_mul (real_pow x n) (poly (poly_diff_aux (SUC n) l) x)) x
  #|thm POLY_DIFF = |- ∀ l : list(real), ∀ x : real, diffl (λ x : real, poly l x) (poly (poly_diff l) x) x
  #|thm lt_lem = |- ∀ x y : real, real_lt x y <=> real_lt (real_sub x y) (real_of_num 0)
  #|thm le_lem = |- ∀ x y : real, real_le x y <=> real_le (real_sub x y) (real_of_num 0)
  #|thm eq_lem = |- ∀ x y : real, x = y <=> real_sub x y = real_of_num 0
  #|thm POW_PROD_SUM = |- ∀ x : real, ∀ n m : num, real_mul (real_pow x n) (real_pow x m) = real_pow x (n + m)
  #|thm lem1 = [x : real] |- real_mul x x = real_pow x 2
  #|thm lem2 = [x : real] |- ∀ n : num, real_mul x (real_pow x n) = real_pow x (SUC n)
  #|thm lem3 = |- ∀ x : real, x = real_pow x 1

///|
fn init {
  @theory.register_interface("Rqe/poly_ext", theory_interface)
}
