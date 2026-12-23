// Checked-in human-readable theory interface for Library/agm.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/agm`.

///|
pub let theory_interface : String =
  #|theory "Library/agm"
  #|
  #|thm FORALL_2 = |- ∀ P : num -> bool, (∀ i : num, 1 <= i ∧ i <= 2 ==> P i) <=> P 1 ∧ P 2
  #|thm NUMSEG_2 = |- `..` 1 2 = INSERT 1 (INSERT 2 EMPTY[num])
  #|thm AGM_2 = |- ∀ x y : real, real_le (real_mul x y) (real_pow (real_div (real_add x y) (real_of_num 2)) 2)
  #|thm SUM_SPLIT_2 = [n : num, f : num -> real] |- sum (`..` 1 (2 * n)) f = real_add (sum (`..` 1 n) f) (sum (`..` (n + 1) (2 * n)) f)
  #|thm PRODUCT_SPLIT_2 = [n : num, f : num -> real] |- product (`..` 1 (2 * n)) f = real_mul (product (`..` 1 n) f) (product (`..` (n + 1) (2 * n)) f)
  #|thm CAUCHY_INDUCT = |- ∀ P : num -> bool, P 2 ∧ (∀ n : num, P n ==> P (2 * n)) ∧ (∀ n : num, P (n + 1) ==> P n) ==> (∀ n : num, P n)
  #|thm AGM = |- ∀ n : num, ∀ a : num -> real, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n ==> real_le (real_of_num 0) (a i)) ==> real_le (product (`..` 1 n) a) (real_pow (real_div (sum (`..` 1 n) a) (real_of_num n)) n)

///|
fn init {
  @theory.register_interface("Library/agm", theory_interface)
}
