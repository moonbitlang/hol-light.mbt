// Checked-in human-readable theory interface for Tutorial/Linking_external_tools.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Linking_external_tools`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Linking_external_tools"
  #|
  #|thm SIN_N_CLAUSES = [n : num, x : real] |- sin (real_mul (real_of_num (NUMERAL (BIT0 n))) x) = real_mul (real_of_num 2) (real_mul (sin (real_mul (real_of_num (NUMERAL n)) x)) (cos (real_mul (real_of_num (NUMERAL n)) x))) ∧ sin (real_mul (real_of_num (NUMERAL (BIT1 n))) x) = real_add (real_mul (sin (real_mul (real_of_num (NUMERAL (BIT0 n))) x)) (cos x)) (real_mul (sin x) (cos (real_mul (real_of_num (NUMERAL (BIT0 n))) x))) ∧ cos (real_mul (real_of_num (NUMERAL (BIT0 n))) x) = real_sub (real_pow (cos (real_mul (real_of_num (NUMERAL n)) x)) 2) (real_pow (sin (real_mul (real_of_num (NUMERAL n)) x)) 2) ∧ cos (real_mul (real_of_num (NUMERAL (BIT1 n))) x) = real_sub (real_mul (cos (real_mul (real_of_num (NUMERAL (BIT0 n))) x)) (cos x)) (real_mul (sin x) (sin (real_mul (real_of_num (NUMERAL (BIT0 n))) x)))
  #|thm FCT1_WEAK = [f' : real -> real, f : real -> real] |- (∀ x : real, diffl f (f' x) x) ==> (∀ x : real, real_le (real_of_num 0) x ==> defint (real_of_num 0, x) f' (real_sub (f x) (f (real_of_num 0))))

///|
fn init {
  @theory.register_interface("Tutorial/Linking_external_tools", theory_interface)
}
