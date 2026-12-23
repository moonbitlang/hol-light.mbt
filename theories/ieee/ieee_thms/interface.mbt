// Checked-in human-readable theory interface for IEEE/ieee_thms.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ieee/ieee_thms`.

///|
pub let theory_interface : String =
  #|theory "IEEE/ieee_thms"
  #|
  #|thm IEEE_FORMAT_SPLIT = |- ∀ fmt : ieee_format, dest_ieee_format fmt = (FST (dest_ieee_format fmt), FST (SND (dest_ieee_format fmt)), FST (SND (SND (dest_ieee_format fmt))), SND (SND (SND (dest_ieee_format fmt))))
  #|thm IEEE_FORMAT_VALID_IMP_RADIX_LT_1 = |- ∀ r p : num, ∀ emin emax : int, is_valid_ieee_format (r, p, emin, emax) ==> 1 < FST (r, p, emin, emax)
  #|thm IEEE_FORMAT_VALID_IMP_RADIX_EVEN = |- ∀ r p : num, ∀ emin emax : int, is_valid_ieee_format (r, p, emin, emax) ==> EVEN (FST (r, p, emin, emax))
  #|thm IEEE_FORMAT_VALID_IMP_PREC_LT_1 = |- ∀ r p : num, ∀ emin emax : int, is_valid_ieee_format (r, p, emin, emax) ==> 1 < FST (SND (r, p, emin, emax))
  #|thm IEEE_FORMAT_VALID_IMP_EMIN_LE_EMAX = |- ∀ r p : num, ∀ emin emax : int, is_valid_ieee_format (r, p, emin, emax) ==> int_le (FST (SND (SND (r, p, emin, emax)))) (SND (SND (SND (r, p, emin, emax))))
  #|thm IEEE_FORMAT_VALID = |- ∀ fmt : ieee_format, is_valid_ieee_format (dest_ieee_format fmt)
  #|thm IEEE_FORMAT_RADIX_LT_1 = |- ∀ fmt : ieee_format, 1 < ieee_r fmt
  #|thm IEEE_FORMAT_RADIX_LT_0 = |- ∀ fmt : ieee_format, 0 < ieee_r fmt
  #|thm IEEE_FORMAT_RADIX_NE_0 = |- ∀ fmt : ieee_format, ¬(real_of_num (ieee_r fmt) = real_of_num 0)
  #|thm IEEE_FORMAT_RADIX_EVEN = |- ∀ fmt : ieee_format, EVEN (ieee_r fmt)
  #|thm IEEE_FORMAT_RADIX_LE_2 = |- ∀ fmt : ieee_format, 2 <= ieee_r fmt
  #|thm IEEE_FORMAT_PREC_LT_1 = |- ∀ fmt : ieee_format, 1 < ieee_p fmt
  #|thm IEEE_FORMAT_PREC_LE_1 = |- ∀ fmt : ieee_format, 1 <= ieee_p fmt
  #|thm IEEE_FORMAT_PREC_LT_0 = |- ∀ fmt : ieee_format, 0 < ieee_p fmt
  #|thm IEEE_FORMAT_PREC_NE_0 = |- ∀ fmt : ieee_format, ¬(ieee_p fmt = 0)
  #|thm IEEE_FORMAT_PREC_MINUS_1 = |- ∀ fmt : ieee_format, int_le (int_of_num 0) (int_sub (int_of_num (ieee_p fmt)) (int_of_num 1))
  #|thm IEEE_FORMAT_PREC_IPOW_EQ_EXP = |- ∀ fmt : ieee_format, ipow (real_of_num (ieee_r fmt)) (int_sub (int_of_num (ieee_p fmt)) (int_of_num 1)) = real_of_num (EXP (ieee_r fmt) (ieee_p fmt - 1))
  #|thm IEEE_FORMAT_RADIX_IPOW_LE_0 = |- ∀ fmt : ieee_format, ∀ e : int, real_le (real_of_num 0) (ipow (real_of_num (ieee_r fmt)) e)
  #|thm IEEE_FORMAT_RADIX_IPOW_LT_0 = |- ∀ fmt : ieee_format, ∀ e : int, real_lt (real_of_num 0) (ipow (real_of_num (ieee_r fmt)) e)
  #|thm IEEE_FORMAT_RADIX_IPOW_NEQ_0 = |- ∀ fmt : ieee_format, ∀ e : int, ¬(ipow (real_of_num (ieee_r fmt)) e = real_of_num 0)
  #|thm IEEE_FORMAT_RADIX_IPOW_ADD_EXP = |- ∀ fmt : ieee_format, ∀ u v : int, real_mul (ipow (real_of_num (ieee_r fmt)) u) (ipow (real_of_num (ieee_r fmt)) v) = ipow (real_of_num (ieee_r fmt)) (int_add u v)
  #|thm IEEE_FORMAT_EMIN_LE_EMAX = |- ∀ fmt : ieee_format, int_le (ieee_emin fmt) (ieee_emax fmt)
  #|thm IEEE_FORMAT_TO_FFORMAT = |- ∀ fmt : ieee_format, fr (ieee_to_fformat fmt) = ieee_r fmt ∧ fp (ieee_to_fformat fmt) = ieee_p fmt ∧ fe (ieee_to_fformat fmt) = ieee_emin fmt
  #|thm IEEE_FORMAT_TO_FLFORMAT = |- ∀ fmt : ieee_format, flr (ieee_to_flformat fmt) = ieee_r fmt ∧ flp (ieee_to_flformat fmt) = ieee_p fmt
  #|thm IEEE_FORMAT_DISJ_EXP = |- ∀ fmt : ieee_format, ieee_emin fmt = ieee_emax fmt ∨ int_lt (ieee_emin fmt) (ieee_emax fmt)
  #|thm IEEE_RADIX_EXP_PREC_LT_1 = |- ∀ fmt : ieee_format, 1 < EXP (ieee_r fmt) (ieee_p fmt)
  #|thm IEEE_MAX_IEEE_LE_0 = |- ∀ fmt : ieee_format, real_le (real_of_num 0) (max_ieee fmt)
  #|thm IEEE_MAX_IEEE_IS_IEEE = |- ∀ fmt : ieee_format, is_ieee fmt (max_ieee fmt)
  #|thm IEEE_ROUND_NEAR_ABS_ERR = |- ∀ fmt : ieee_format, ∀ x : real, real_le (real_abs x) (ieee_threshold fmt) ==> real_le (real_abs (real_sub x (ieee_round fmt To_near x))) (real_div (ipow (real_of_num (ieee_r fmt)) (int_add (int_sub (ieee_exp fmt x) (int_of_num (ieee_p fmt))) (int_of_num 1))) (real_of_num 2))
  #|thm IEEE_ROUND_ZERO_ABS_ERR = |- ∀ fmt : ieee_format, ∀ x : real, real_le (real_abs x) (ieee_threshold fmt) ==> real_le (real_abs (real_sub x (ieee_round fmt To_zero x))) (ipow (real_of_num (ieee_r fmt)) (int_add (int_sub (ieee_exp fmt x) (int_of_num (ieee_p fmt))) (int_of_num 1)))
  #|thm `IEEE_ROUND_NEAR_REL_ERR#v1` = |- ∀ fmt : ieee_format, ∀ x : real, ¬real_le (real_abs x) (finf (ieee_to_fformat fmt)) ∧ real_le (real_abs x) (ieee_threshold fmt) ==> real_le (rerror x (ieee_round fmt To_near x)) (ieee_eps fmt)
  #|thm IEEE_ROUND_NEAR_REL_ERR = |- ∀ fmt : ieee_format, ∀ x : real, real_le (real_abs x) (finf (ieee_to_fformat fmt)) ∧ ¬(x = real_of_num 0) ==> real_le (rerror x (ieee_round fmt To_near x)) (real_of_num 1)

///|
fn init {
  @theory.register_interface("IEEE/ieee_thms", theory_interface)
}
