// Checked-in human-readable theory interface for Jordan/num_ext_nabs.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/jordan/num_ext_nabs`.

///|
pub let theory_interface : String =
  #|theory "Jordan/num_ext_nabs"
  #|
  #|const nabs : int -> num
  #|
  #|def nabs = (λ _v1 : int, `@` (λ u : num, _v1 = int_of_num u ∨ _v1 = int_neg (int_of_num u)))
  #|
  #|thm INT_NUM = |- ∀ u : num, integer (real_of_num u)
  #|thm INT_NUM_REAL = |- ∀ u : num, real_of_int (int_of_num u) = real_of_num u
  #|thm INT_IS_INT = |- ∀ a : int, integer (real_of_int a)
  #|thm INT_OF_NUM_DEST = |- ∀ a : int, ∀ n : num, real_of_int a = real_of_num n <=> a = int_of_num n
  #|thm INT_REP = |- ∀ a : int, ∃ n m : num, a = int_sub (int_of_num n) (int_of_num m)
  #|thm INT_REP2 = |- ∀ a : int, ∃ n : num, a = int_of_num n ∨ a = int_neg (int_of_num n)
  #|thm nabs = |- ∀ n : int, nabs n = `@` (λ u : num, n = int_of_num u ∨ n = int_neg (int_of_num u))
  #|thm NABS_POS = |- ∀ u : num, nabs (int_of_num u) = u
  #|thm NABS_NEG = |- ∀ n : num, nabs (int_neg (int_of_num n)) = n
  #|
  #|state pair_def nabs

///|
fn init {
  @theory.register_interface("Jordan/num_ext_nabs", theory_interface)
}
