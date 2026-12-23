// Checked-in human-readable theory interface for 100/sqrt.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/sqrt`.

///|
pub let theory_interface : String =
  #|theory "100/sqrt"
  #|
  #|thm IRRATIONAL_SQRT_NONSQUARE = |- ∀ n : num, rational (sqrt (real_of_num n)) ==> (∃ m : num, n = EXP m 2)
  #|thm IRRATIONAL_SQRT_PRIME = |- ∀ p : num, prime p ==> ¬rational (sqrt (real_of_num p))
  #|thm IRRATIONAL_SQRT_2 = |- ¬rational (sqrt (real_of_num 2))

///|
fn init {
  @theory.register_interface("100/sqrt", theory_interface)
}
