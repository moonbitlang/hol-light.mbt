// Checked-in human-readable theory interface for 100/circle.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/circle`.

///|
pub let theory_interface : String =
  #|theory "100/circle"
  #|
  #|thm AREA_UNIT_CBALL = |- measure (cball (vec[tybit0(`1`)] 0, real_of_num 1)) = pi
  #|thm AREA_CBALL = |- ∀ z : cart(real, tybit0(`1`)), ∀ r : real, real_le (real_of_num 0) r ==> measure (cball (z, r)) = real_mul pi (real_pow r 2)
  #|thm AREA_BALL = |- ∀ z : cart(real, tybit0(`1`)), ∀ r : real, real_le (real_of_num 0) r ==> measure (ball (z, r)) = real_mul pi (real_pow r 2)
  #|thm VOLUME_CBALL = |- ∀ z : cart(real, tybit1(`1`)), ∀ r : real, real_le (real_of_num 0) r ==> measure (cball (z, r)) = real_mul (real_div (real_of_num 4) (real_of_num 3)) (real_mul pi (real_pow r 3))
  #|thm VOLUME_BALL = |- ∀ z : cart(real, tybit1(`1`)), ∀ r : real, real_le (real_of_num 0) r ==> measure (ball (z, r)) = real_mul (real_div (real_of_num 4) (real_of_num 3)) (real_mul pi (real_pow r 3))

///|
fn init {
  @theory.register_interface("100/circle", theory_interface)
}
