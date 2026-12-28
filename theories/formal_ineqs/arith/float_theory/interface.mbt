// Checked-in human-readable theory interface for Formal_ineqs/arith/float_theory.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/arith/float_theory`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/arith/float_theory"
  #|
  #|const min_exp : num
  #|const float_num : bool -> num -> num -> real
  #|const arith_base : num
  #|
  #|def min_exp = 50
  #|def float_num = (λ _v1 : bool, λ _v2 _v3 : num, real_mul (COND _v1 (real_neg (real_of_num 1)) (real_of_num 1)) (real_div (real_of_num (num_exp _v2 _v3)) (real_of_num (num_exp 1 min_exp))))
  #|def arith_base = 200
  #|
  #|thm min_exp_def = |- min_exp = 50
  #|thm float = |- ∀ s : bool, ∀ n e : num, float_num s n e = real_mul (COND s (real_neg (real_of_num 1)) (real_of_num 1)) (real_div (real_of_num (num_exp n e)) (real_of_num (num_exp 1 min_exp)))
  #|thm arith_base_def = |- arith_base = 200
  #|thm arith_base_neq0 = |- ¬(arith_base = 0)
  #|thm float_alt = |- ∀ s : bool, ∀ n e : num, float_num s n e = real_mul (COND s (real_neg (real_of_num 1)) (real_of_num 1)) (real_mul (real_of_num n) (COND (min_exp <= e) (real_pow (real_of_num arith_base) (e - min_exp)) (real_inv (real_pow (real_of_num arith_base) (min_exp - e)))))
  #|thm FLOAT_OF_NUM = |- ∀ n : num, real_of_num n = float_num F n min_exp
  #|thm FLOAT_NEG = |- ∀ s : bool, ∀ n e : num, real_neg (float_num s n e) = float_num (¬s) n e
  #|thm FLOAT_NEG_F = |- ∀ n e : num, float_num F n e = real_neg (float_num T n e)
  #|thm FLOAT_NEG_T = |- ∀ n e : num, float_num T n e = real_neg (float_num F n e)
  #|thm FLOAT_F_POS = |- ∀ n e : num, real_le (real_of_num 0) (float_num F n e)
  #|thm FLOAT_T_NEG = |- ∀ n e : num, real_le (float_num T n e) (real_of_num 0)
  #|thm FLOAT_EQ_0 = |- ∀ s : bool, ∀ n e : num, float_num s n e = real_of_num 0 <=> n = 0
  #|thm FLOAT_F_bound = |- ∀ n1 e1 n2 e2 : num, num_exp n1 e1 <= num_exp n2 e2 ==> real_le (float_num F n1 e1) (float_num F n2 e2)
  #|thm FLOAT_T_bound = |- ∀ n2 e2 n1 e1 : num, num_exp n1 e1 <= num_exp n2 e2 ==> real_le (float_num T n2 e2) (float_num T n1 e1)
  #|thm FLOAT_INTERVAL_FT_IMP_0 = [n1 : num, e1 : num, n2 : num, e2 : num, x : real] |- interval_arith x (float_num F n1 e1, float_num T n2 e2) ==> x = real_of_num 0
  #|thm FLOAT_0 = |- ∀ s : bool, ∀ e : num, float_num s 0 e = real_of_num 0
  #|thm FLOAT_ABS = [s : bool, n : num, e : num] |- real_abs (float_num s n e) = float_num F n e
  #|
  #|state pair_def min_exp_def
  #|state pair_def float
  #|state pair_def arith_base_def

///|
fn init {
  @theory.register_interface("Formal_ineqs/arith/float_theory", theory_interface)
}
