// Checked-in human-readable theory interface for Formal_ineqs/arith/num_exp_theory.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/num_exp_theory`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/num_exp_theory"
  #|
  #|const num_exp : num -> num -> num
  #|
  #|def num_exp = (λ _v1 _v2 : num, _v1 * EXP 200 _v2)
  #|
  #|thm num_exp = |- ∀ n e : num, num_exp n e = n * EXP 200 e
  #|thm NUM_EXP_EXP = |- ∀ n e1 e2 : num, num_exp (num_exp n e1) e2 = num_exp n (e1 + e2)
  #|thm NUM_EXP_SUM = |- ∀ n e1 e2 : num, num_exp n (e1 + e2) = num_exp n e1 * num_exp 1 e2
  #|thm NUM_EXP_SUM1 = |- ∀ n e1 e2 : num, num_exp n (e1 + e2) = num_exp 1 e1 * num_exp n e2
  #|thm NUM_EXP_0 = |- ∀ n : num, n = num_exp n 0
  #|thm NUM_EXP_LE = |- ∀ m n e : num, m <= n ==> num_exp m e <= num_exp n e
  #|thm NUM_EXP_LT = |- ∀ m n e : num, m < n ==> num_exp m e < num_exp n e
  #|thm NUM_EXP_EQ_0 = |- ∀ n e : num, num_exp n e = 0 <=> n = 0
  #|thm NUM_EXP_MUL = |- ∀ n1 e1 n2 e2 : num, num_exp n1 e1 * num_exp n2 e2 = num_exp (n1 * n2) (e1 + e2)
  #|thm NUM_EXP_ADD = |- ∀ n1 e1 n2 e2 : num, e1 <= e2 ==> num_exp n1 e1 + num_exp n2 e2 = num_exp (n1 + num_exp n2 (e2 - e1)) e1
  #|thm NUM_EXP_SUB2 = |- ∀ n1 e1 n2 e2 r : num, e1 <= e2 ∧ e2 - e1 = r ==> num_exp n1 e1 - num_exp n2 e2 = num_exp (n1 - num_exp n2 r) e1
  #|thm NUM_EXP_SUB1 = |- ∀ n1 e1 n2 e2 r : num, e2 <= e1 ∧ e1 - e2 = r ==> num_exp n1 e1 - num_exp n2 e2 = num_exp (num_exp n1 r - n2) e2
  #|thm NUM_EXP_LE1 = |- ∀ n1 e1 n2 e2 r : num, e2 <= e1 ∧ e1 - e2 = r ∧ n2 <= num_exp n1 r ==> num_exp n2 e2 <= num_exp n1 e1
  #|thm NUM_EXP_LE2 = |- ∀ n1 e1 n2 e2 r : num, e1 <= e2 ∧ e2 - e1 = r ∧ num_exp n2 r <= n1 ==> num_exp n2 e2 <= num_exp n1 e1
  #|thm NUM_EXP_LE1_EQ = |- ∀ n1 e1 n2 e2 r x : num, e2 <= e1 ∧ e1 - e2 = r ∧ num_exp n1 r = x ==> (num_exp n1 e1 <= num_exp n2 e2 <=> x <= n2)
  #|thm NUM_EXP_LE2_EQ = |- ∀ n1 e1 n2 e2 r x : num, e1 <= e2 ∧ e2 - e1 = r ∧ num_exp n2 r = x ==> (num_exp n1 e1 <= num_exp n2 e2 <=> n1 <= x)
  #|thm NUM_EXP_LT1 = |- ∀ n1 e1 n2 e2 r : num, e2 <= e1 ∧ e1 - e2 = r ∧ n2 < num_exp n1 r ==> num_exp n2 e2 < num_exp n1 e1
  #|thm NUM_EXP_LT2 = |- ∀ n1 e1 n2 e2 r : num, e1 <= e2 ∧ e2 - e1 = r ∧ num_exp n2 r < n1 ==> num_exp n2 e2 < num_exp n1 e1
  #|thm NUM_EXP_LT1_EQ = |- ∀ n1 e1 n2 e2 r x : num, e2 <= e1 ∧ e1 - e2 = r ∧ num_exp n1 r = x ==> (num_exp n1 e1 < num_exp n2 e2 <=> x < n2)
  #|thm NUM_EXP_LT2_EQ = |- ∀ n1 e1 n2 e2 r x : num, e1 <= e2 ∧ e2 - e1 = r ∧ num_exp n2 r = x ==> (num_exp n1 e1 < num_exp n2 e2 <=> n1 < x)
  #|thm NUM_EXP_DIV1 = [n1 : num, e1 : num, e2 : num, n2 : num] |- ¬(n2 = 0) ∧ e2 <= e1 ==> DIV (num_exp n1 e1) (num_exp n2 e2) = DIV (num_exp n1 (e1 - e2)) n2
  #|thm NUM_EXP_DIV2 = [n1 : num, n2 : num, e2 : num, e1 : num] |- ¬(n2 = 0) ∧ e1 <= e2 ==> DIV (num_exp n1 e1) (num_exp n2 e2) = DIV n1 (num_exp n2 (e2 - e1))
  #|thm EXP_INV_lemma = |- ∀ n e1 e2 : num, ¬(n = 0) ∧ e2 <= e1 ==> real_of_num (EXP n (e1 - e2)) = real_mul (real_of_num (EXP n e1)) (real_inv (real_of_num (EXP n e2)))
  #|thm NUM_EXP_SUB_lemma = |- ∀ n e1 e2 : num, e2 <= e1 ==> real_of_num (num_exp n (e1 - e2)) = real_mul (real_of_num (num_exp n e1)) (real_inv (real_of_num (num_exp 1 e2)))
  #|
  #|state pair_def num_exp

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/num_exp_theory", theory_interface)
}
