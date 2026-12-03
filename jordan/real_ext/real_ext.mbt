// Translated from upstream Jordan/real_ext.ml; edit this file directly.

///|
/// Jordan/real_ext.ml:13
fn step_1() -> Unit raise {
  @parse_ext_override_interface.unambiguous_interface(())
}

///|
/// Jordan/real_ext.ml:14
fn step_2() -> Unit raise {
  @parse_ext_override_interface.prioritize_num(())
}

///|
/// REAL_MUL_LTIMES
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@real.real_eq_mul_lcancel()]))
  real_mul_ltimes_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, x * a == x * b → !(x == real_of_num(0)) → a == b"), t1))
}

///|
let real_mul_ltimes_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MUL_LTIMES")

///|
/// `REAL_MUL_LTIMES`
pub fn real_mul_ltimes() -> @kernel.Thm {
  real_mul_ltimes_c.get()
}

///|
/// REAL_MUL_RTIMES
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([@real.real_eq_mul_rcancel()]))
  real_mul_rtimes_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, a * x == b * x → !(x == real_of_num(0)) → a == b"), t2))
}

///|
let real_mul_rtimes_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MUL_RTIMES")

///|
/// `REAL_MUL_RTIMES`
pub fn real_mul_rtimes() -> @kernel.Thm {
  real_mul_rtimes_c.get()
}

///|
/// REAL_PROP_EQ_LMUL
fn step_5() -> Unit {
  real_prop_eq_lmul_c.set(real_mul_ltimes())
}

///|
let real_prop_eq_lmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_EQ_LMUL")

///|
/// `REAL_PROP_EQ_LMUL`
pub fn real_prop_eq_lmul() -> @kernel.Thm {
  real_prop_eq_lmul_c.get()
}

///|
/// REAL_PROP_EQ_RMUL
fn step_6() -> Unit {
  real_prop_eq_rmul_c.set(real_mul_rtimes())
}

///|
let real_prop_eq_rmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_EQ_RMUL")

///|
/// `REAL_PROP_EQ_RMUL`
pub fn real_prop_eq_rmul() -> @kernel.Thm {
  real_prop_eq_rmul_c.get()
}

///|
/// REAL_PROP_EQ_LMUL_'
fn step_7() -> Unit {
  real_prop_eq_lmul__p_c.set(@real.real_eq_mul_lcancel())
}

///|
let real_prop_eq_lmul__p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_EQ_LMUL_'")

///|
/// `REAL_PROP_EQ_LMUL_'`
pub fn real_prop_eq_lmul__p() -> @kernel.Thm {
  real_prop_eq_lmul__p_c.get()
}

///|
/// REAL_PROP_EQ_RMUL_'
fn step_8() -> Unit {
  real_prop_eq_rmul__p_c.set(@real.real_eq_mul_lcancel())
}

///|
let real_prop_eq_rmul__p_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_EQ_RMUL_'")

///|
/// `REAL_PROP_EQ_RMUL_'`
pub fn real_prop_eq_rmul__p() -> @kernel.Thm {
  real_prop_eq_rmul__p_c.get()
}

///|
/// REAL_PROP_EQ_SQRT
fn step_9() -> Unit {
  real_prop_eq_sqrt_c.set(@real.sqrt_inj())
}

///|
let real_prop_eq_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_EQ_SQRT")

///|
/// `REAL_PROP_EQ_SQRT`
pub fn real_prop_eq_sqrt() -> @kernel.Thm {
  real_prop_eq_sqrt_c.get()
}

///|
/// REAL_MK_LE_SQUARE
fn step_10() -> Unit {
  real_mk_le_square_c.set(@analysis.real_le_square_pow())
}

///|
let real_mk_le_square_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_LE_SQUARE")

///|
/// `REAL_MK_LE_SQUARE`
pub fn real_mk_le_square() -> @kernel.Thm {
  real_mk_le_square_c.get()
}

///|
/// REAL_MUL_LTIMES_LE
fn step_11() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([@real.real_le_lmul_eq()]))
  real_mul_ltimes_le_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, x * a <= x * b → real_of_num(0) < x → a <= b"), t3))
}

///|
let real_mul_ltimes_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MUL_LTIMES_LE")

///|
/// `REAL_MUL_LTIMES_LE`
pub fn real_mul_ltimes_le() -> @kernel.Thm {
  real_mul_ltimes_le_c.get()
}

///|
/// REAL_MUL_RTIMES_LE
fn step_12() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([@analysis.real_le_rmul_eq()]))
  real_mul_rtimes_le_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, a * x <= b * x → real_of_num(0) < x → a <= b"), t4))
}

///|
let real_mul_rtimes_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MUL_RTIMES_LE")

///|
/// `REAL_MUL_RTIMES_LE`
pub fn real_mul_rtimes_le() -> @kernel.Thm {
  real_mul_rtimes_le_c.get()
}

///|
/// REAL_PROP_LE_LCANCEL
fn step_13() -> Unit {
  real_prop_le_lcancel_c.set(real_mul_ltimes_le())
}

///|
let real_prop_le_lcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_LCANCEL")

///|
/// `REAL_PROP_LE_LCANCEL`
pub fn real_prop_le_lcancel() -> @kernel.Thm {
  real_prop_le_lcancel_c.get()
}

///|
/// REAL_PROP_LE_RCANCEL
fn step_14() -> Unit {
  real_prop_le_rcancel_c.set(real_mul_rtimes_le())
}

///|
let real_prop_le_rcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_RCANCEL")

///|
/// `REAL_PROP_LE_RCANCEL`
pub fn real_prop_le_rcancel() -> @kernel.Thm {
  real_prop_le_rcancel_c.get()
}

///|
/// REAL_PROP_LE_LMUL
fn step_15() -> Unit {
  real_prop_le_lmul_c.set(@real.real_le_lmul())
}

///|
let real_prop_le_lmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_LMUL")

///|
/// `REAL_PROP_LE_LMUL`
pub fn real_prop_le_lmul() -> @kernel.Thm {
  real_prop_le_lmul_c.get()
}

///|
/// REAL_PROP_LE_RMUL
fn step_16() -> Unit {
  real_prop_le_rmul_c.set(@real.real_le_rmul())
}

///|
let real_prop_le_rmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_RMUL")

///|
/// `REAL_PROP_LE_RMUL`
pub fn real_prop_le_rmul() -> @kernel.Thm {
  real_prop_le_rmul_c.get()
}

///|
/// REAL_PROP_LE_LRMUL
fn step_17() -> Unit {
  real_prop_le_lrmul_c.set(@real.real_le_mul2())
}

///|
let real_prop_le_lrmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_LRMUL")

///|
/// `REAL_PROP_LE_LRMUL`
pub fn real_prop_le_lrmul() -> @kernel.Thm {
  real_prop_le_lrmul_c.get()
}

///|
/// REAL_PROP_LE_POW
fn step_18() -> Unit {
  real_prop_le_pow_c.set(@analysis.pow_le())
}

///|
let real_prop_le_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_POW")

///|
/// `REAL_PROP_LE_POW`
pub fn real_prop_le_pow() -> @kernel.Thm {
  real_prop_le_pow_c.get()
}

///|
/// REAL_PROP_LE_SQRT
fn step_19() -> Unit {
  real_prop_le_sqrt_c.set(@real.sqrt_mono_le_eq())
}

///|
let real_prop_le_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LE_SQRT")

///|
/// `REAL_PROP_LE_SQRT`
pub fn real_prop_le_sqrt() -> @kernel.Thm {
  real_prop_le_sqrt_c.get()
}

///|
/// REAL_MK_LT_SQUARE
fn step_20() -> Unit {
  real_mk_lt_square_c.set(@real.real_lt_square())
}

///|
let real_mk_lt_square_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_LT_SQUARE")

///|
/// `REAL_MK_LT_SQUARE`
pub fn real_mk_lt_square() -> @kernel.Thm {
  real_mk_lt_square_c.get()
}

///|
/// REAL_PROP_LT_LCANCEL
fn step_21() -> Unit {
  real_prop_lt_lcancel_c.set(@real.real_lt_lcancel_imp())
}

///|
let real_prop_lt_lcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_LCANCEL")

///|
/// `REAL_PROP_LT_LCANCEL`
pub fn real_prop_lt_lcancel() -> @kernel.Thm {
  real_prop_lt_lcancel_c.get()
}

///|
/// REAL_PROP_LT_RCANCEL
fn step_22() -> Unit {
  real_prop_lt_rcancel_c.set(@real.real_lt_rcancel_imp())
}

///|
let real_prop_lt_rcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_RCANCEL")

///|
/// `REAL_PROP_LT_RCANCEL`
pub fn real_prop_lt_rcancel() -> @kernel.Thm {
  real_prop_lt_rcancel_c.get()
}

///|
/// REAL_PROP_LT_LMUL
fn step_23() -> Unit {
  real_prop_lt_lmul_c.set(@real.real_lt_lmul())
}

///|
let real_prop_lt_lmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_LMUL")

///|
/// `REAL_PROP_LT_LMUL`
pub fn real_prop_lt_lmul() -> @kernel.Thm {
  real_prop_lt_lmul_c.get()
}

///|
/// REAL_PROP_LT_RMUL
fn step_24() -> Unit {
  real_prop_lt_rmul_c.set(@real.real_lt_rmul())
}

///|
let real_prop_lt_rmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_RMUL")

///|
/// `REAL_PROP_LT_RMUL`
pub fn real_prop_lt_rmul() -> @kernel.Thm {
  real_prop_lt_rmul_c.get()
}

///|
/// REAL_PROP_LT_LRMUL
fn step_25() -> Unit {
  real_prop_lt_lrmul_c.set(@real.real_lt_mul2())
}

///|
let real_prop_lt_lrmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_LRMUL")

///|
/// `REAL_PROP_LT_LRMUL`
pub fn real_prop_lt_lrmul() -> @kernel.Thm {
  real_prop_lt_lrmul_c.get()
}

///|
/// REAL_PROP_LT_SQRT
fn step_26() -> Unit {
  real_prop_lt_sqrt_c.set(@real.sqrt_mono_lt_eq())
}

///|
let real_prop_lt_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_LT_SQRT")

///|
/// `REAL_PROP_LT_SQRT`
pub fn real_prop_lt_sqrt() -> @kernel.Thm {
  real_prop_lt_sqrt_c.get()
}

///|
/// REAL_MK_NN_SQUARE
fn step_27() -> Unit {
  real_mk_nn_square_c.set(@analysis.real_le_square())
}

///|
let real_mk_nn_square_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_NN_SQUARE")

///|
/// `REAL_MK_NN_SQUARE`
pub fn real_mk_nn_square() -> @kernel.Thm {
  real_mk_nn_square_c.get()
}

///|
/// REAL_MK_NN_ABS
fn step_28() -> Unit {
  real_mk_nn_abs_c.set(@analysis.abs_pos())
}

///|
let real_mk_nn_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_NN_ABS")

///|
/// `REAL_MK_NN_ABS`
pub fn real_mk_nn_abs() -> @kernel.Thm {
  real_mk_nn_abs_c.get()
}

///|
/// REAL_PROP_NN_POS
fn step_29() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([@analysis.real_lt_le()]))
  real_prop_nn_pos_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → x <= y"), t5))
}

///|
let real_prop_nn_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_POS")

///|
/// `REAL_PROP_NN_POS`
pub fn real_prop_nn_pos() -> @kernel.Thm {
  real_prop_nn_pos_c.get()
}

///|
/// REAL_PROP_NN_ADD2
fn step_30() -> Unit {
  real_prop_nn_add2_c.set(@realarith.real_le_add())
}

///|
let real_prop_nn_add2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_ADD2")

///|
/// `REAL_PROP_NN_ADD2`
pub fn real_prop_nn_add2() -> @kernel.Thm {
  real_prop_nn_add2_c.get()
}

///|
/// REAL_PROP_NN_DOUBLE
fn step_31() -> Unit {
  real_prop_nn_double_c.set(@analysis.real_le_double())
}

///|
let real_prop_nn_double_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_DOUBLE")

///|
/// `REAL_PROP_NN_DOUBLE`
pub fn real_prop_nn_double() -> @kernel.Thm {
  real_prop_nn_double_c.get()
}

///|
/// REAL_PROP_NN_RCANCEL
fn step_32() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([real_prop_le_rcancel(), @analysis.real_mul_lzero()]))
  real_prop_nn_rcancel_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) <= y * x → real_of_num(0) <= y"), t6))
}

///|
let real_prop_nn_rcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_RCANCEL")

///|
/// `REAL_PROP_NN_RCANCEL`
pub fn real_prop_nn_rcancel() -> @kernel.Thm {
  real_prop_nn_rcancel_c.get()
}

///|
/// REAL_PROP_NN_LCANCEL
fn step_33() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([real_prop_le_lcancel(), @analysis.real_mul_rzero()]))
  real_prop_nn_lcancel_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) <= x * y → real_of_num(0) <= y"), t7))
}

///|
let real_prop_nn_lcancel_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_LCANCEL")

///|
/// `REAL_PROP_NN_LCANCEL`
pub fn real_prop_nn_lcancel() -> @kernel.Thm {
  real_prop_nn_lcancel_c.get()
}

///|
/// REAL_PROP_NN_MUL2
fn step_34() -> Unit {
  real_prop_nn_mul2_c.set(@analysis.real_le_mul())
}

///|
let real_prop_nn_mul2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_MUL2")

///|
/// `REAL_PROP_NN_MUL2`
pub fn real_prop_nn_mul2() -> @kernel.Thm {
  real_prop_nn_mul2_c.get()
}

///|
/// REAL_PROP_NN_POW
fn step_35() -> Unit {
  real_prop_nn_pow_c.set(@real.real_pow_le())
}

///|
let real_prop_nn_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_POW")

///|
/// `REAL_PROP_NN_POW`
pub fn real_prop_nn_pow() -> @kernel.Thm {
  real_prop_nn_pow_c.get()
}

///|
/// REAL_PROP_NN_SQUARE
fn step_36() -> Unit {
  real_prop_nn_square_c.set(@real.real_le_pow_2())
}

///|
let real_prop_nn_square_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_SQUARE")

///|
/// `REAL_PROP_NN_SQUARE`
pub fn real_prop_nn_square() -> @kernel.Thm {
  real_prop_nn_square_c.get()
}

///|
/// REAL_PROP_NN_SQRT
fn step_37() -> Unit {
  real_prop_nn_sqrt_c.set(@real.sqrt_pos_le())
}

///|
let real_prop_nn_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_SQRT")

///|
/// `REAL_PROP_NN_SQRT`
pub fn real_prop_nn_sqrt() -> @kernel.Thm {
  real_prop_nn_sqrt_c.get()
}

///|
/// REAL_PROP_NN_INV
fn step_38() -> Unit {
  real_prop_nn_inv_c.set(@real.real_le_inv_eq())
}

///|
let real_prop_nn_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_INV")

///|
/// `REAL_PROP_NN_INV`
pub fn real_prop_nn_inv() -> @kernel.Thm {
  real_prop_nn_inv_c.get()
}

///|
/// REAL_PROP_NN_SIN
fn step_39() -> Unit {
  real_prop_nn_sin_c.set(@transc.sin_pos_pi_le())
}

///|
let real_prop_nn_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_SIN")

///|
/// `REAL_PROP_NN_SIN`
pub fn real_prop_nn_sin() -> @kernel.Thm {
  real_prop_nn_sin_c.get()
}

///|
/// REAL_PROP_NN_ATN
fn step_40() -> Unit {
  real_prop_nn_atn_c.set(@transc.atn_pos_le())
}

///|
let real_prop_nn_atn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NN_ATN")

///|
/// `REAL_PROP_NN_ATN`
pub fn real_prop_nn_atn() -> @kernel.Thm {
  real_prop_nn_atn_c.get()
}

///|
/// REAL_MK_POS_ABS
fn step_41() -> Unit {
  real_mk_pos_abs_c.set(@real.real_abs_nz())
}

///|
let real_mk_pos_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_POS_ABS")

///|
/// `REAL_MK_POS_ABS`
pub fn real_mk_pos_abs() -> @kernel.Thm {
  real_mk_pos_abs_c.get()
}

///|
/// REAL_MK_POS_EXP
fn step_42() -> Unit {
  real_mk_pos_exp_c.set(@transc.real_exp_pos_lt())
}

///|
let real_mk_pos_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_POS_EXP")

///|
/// `REAL_MK_POS_EXP`
pub fn real_mk_pos_exp() -> @kernel.Thm {
  real_mk_pos_exp_c.get()
}

///|
/// REAL_MK_POS_LN
fn step_43() -> Unit {
  real_mk_pos_ln_c.set(@transc.ln_pos_lt())
}

///|
let real_mk_pos_ln_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_POS_LN")

///|
/// `REAL_MK_POS_LN`
pub fn real_mk_pos_ln() -> @kernel.Thm {
  real_mk_pos_ln_c.get()
}

///|
/// REAL_MK_POS_PI
fn step_44() -> Unit {
  real_mk_pos_pi_c.set(@transc.pi_pos())
}

///|
let real_mk_pos_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_POS_PI")

///|
/// `REAL_MK_POS_PI`
pub fn real_mk_pos_pi() -> @kernel.Thm {
  real_mk_pos_pi_c.get()
}

///|
/// REAL_PROP_POS_ADD2
fn step_45() -> Unit {
  real_prop_pos_add2_c.set(@analysis.real_lt_add())
}

///|
let real_prop_pos_add2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_ADD2")

///|
/// `REAL_PROP_POS_ADD2`
pub fn real_prop_pos_add2() -> @kernel.Thm {
  real_prop_pos_add2_c.get()
}

///|
/// REAL_PROP_POS_LADD
fn step_46() -> Unit {
  real_prop_pos_ladd_c.set(@realarith.real_let_add())
}

///|
let real_prop_pos_ladd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_LADD")

///|
/// `REAL_PROP_POS_LADD`
pub fn real_prop_pos_ladd() -> @kernel.Thm {
  real_prop_pos_ladd_c.get()
}

///|
/// REAL_PROP_POS_RADD
fn step_47() -> Unit {
  real_prop_pos_radd_c.set(@analysis.real_lte_add())
}

///|
let real_prop_pos_radd_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_RADD")

///|
/// `REAL_PROP_POS_RADD`
pub fn real_prop_pos_radd() -> @kernel.Thm {
  real_prop_pos_radd_c.get()
}

///|
/// REAL_PROP_POS_LMUL
fn step_48() -> Unit {
  real_prop_pos_lmul_c.set(@analysis.real_lt_lmul_0())
}

///|
let real_prop_pos_lmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_LMUL")

///|
/// `REAL_PROP_POS_LMUL`
pub fn real_prop_pos_lmul() -> @kernel.Thm {
  real_prop_pos_lmul_c.get()
}

///|
/// REAL_PROP_POS_RMUL
fn step_49() -> Unit {
  real_prop_pos_rmul_c.set(@analysis.real_lt_rmul_0())
}

///|
let real_prop_pos_rmul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_RMUL")

///|
/// `REAL_PROP_POS_RMUL`
pub fn real_prop_pos_rmul() -> @kernel.Thm {
  real_prop_pos_rmul_c.get()
}

///|
/// REAL_PROP_POS_MUL2
fn step_50() -> Unit {
  real_prop_pos_mul2_c.set(@real.real_lt_mul())
}

///|
let real_prop_pos_mul2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_MUL2")

///|
/// `REAL_PROP_POS_MUL2`
pub fn real_prop_pos_mul2() -> @kernel.Thm {
  real_prop_pos_mul2_c.get()
}

///|
/// REAL_PROP_POS_SQRT
fn step_51() -> Unit {
  real_prop_pos_sqrt_c.set(@real.sqrt_pos_lt())
}

///|
let real_prop_pos_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_SQRT")

///|
/// `REAL_PROP_POS_SQRT`
pub fn real_prop_pos_sqrt() -> @kernel.Thm {
  real_prop_pos_sqrt_c.get()
}

///|
/// REAL_PROP_POS_POW
fn step_52() -> Unit {
  real_prop_pos_pow_c.set(@real.real_pow_lt())
}

///|
let real_prop_pos_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_POW")

///|
/// `REAL_PROP_POS_POW`
pub fn real_prop_pos_pow() -> @kernel.Thm {
  real_prop_pos_pow_c.get()
}

///|
/// REAL_PROP_POS_INV
fn step_53() -> Unit {
  real_prop_pos_inv_c.set(@real.real_lt_inv())
}

///|
let real_prop_pos_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_INV")

///|
/// `REAL_PROP_POS_INV`
pub fn real_prop_pos_inv() -> @kernel.Thm {
  real_prop_pos_inv_c.get()
}

///|
/// REAL_PROP_POS_SIN
fn step_54() -> Unit {
  real_prop_pos_sin_c.set(@transc.sin_pos_pi())
}

///|
let real_prop_pos_sin_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_SIN")

///|
/// `REAL_PROP_POS_SIN`
pub fn real_prop_pos_sin() -> @kernel.Thm {
  real_prop_pos_sin_c.get()
}

///|
/// REAL_PROP_POS_TAN
fn step_55() -> Unit {
  real_prop_pos_tan_c.set(@transc.tan_pos_pi2())
}

///|
let real_prop_pos_tan_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_TAN")

///|
/// `REAL_PROP_POS_TAN`
pub fn real_prop_pos_tan() -> @kernel.Thm {
  real_prop_pos_tan_c.get()
}

///|
/// REAL_PROP_POS_ATN
fn step_56() -> Unit {
  real_prop_pos_atn_c.set(@transc.atn_pos_lt())
}

///|
let real_prop_pos_atn_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_POS_ATN")

///|
/// `REAL_PROP_POS_ATN`
pub fn real_prop_pos_atn() -> @kernel.Thm {
  real_prop_pos_atn_c.get()
}

///|
/// REAL_MK_NZ_POS
fn step_57() -> Unit {
  real_mk_nz_pos_c.set(@analysis.real_lt_imp_nz())
}

///|
let real_mk_nz_pos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_NZ_POS")

///|
/// `REAL_MK_NZ_POS`
pub fn real_mk_nz_pos() -> @kernel.Thm {
  real_mk_nz_pos_c.get()
}

///|
/// REAL_MK_NZ_EXP
fn step_58() -> Unit {
  real_mk_nz_exp_c.set(@transc.real_exp_nz())
}

///|
let real_mk_nz_exp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_MK_NZ_EXP")

///|
/// `REAL_MK_NZ_EXP`
pub fn real_mk_nz_exp() -> @kernel.Thm {
  real_mk_nz_exp_c.get()
}

///|
/// REAL_PROP_NZ_ABS
fn step_59() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@analysis.abs_zero()]))
  real_prop_nz_abs_c.set(@tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → !(abs(x) == real_of_num(0))"), t8))
}

///|
let real_prop_nz_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NZ_ABS")

///|
/// `REAL_PROP_NZ_ABS`
pub fn real_prop_nz_abs() -> @kernel.Thm {
  real_prop_nz_abs_c.get()
}

///|
/// REAL_PROP_NZ_POW
fn step_60() -> Unit {
  real_prop_nz_pow_c.set(@real.real_pow_nz())
}

///|
let real_prop_nz_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NZ_POW")

///|
/// `REAL_PROP_NZ_POW`
pub fn real_prop_nz_pow() -> @kernel.Thm {
  real_prop_nz_pow_c.get()
}

///|
/// REAL_PROP_NZ_INV
fn step_61() -> Unit {
  real_prop_nz_inv_c.set(@analysis.real_inv_nz())
}

///|
let real_prop_nz_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_NZ_INV")

///|
/// `REAL_PROP_NZ_INV`
pub fn real_prop_nz_inv() -> @kernel.Thm {
  real_prop_nz_inv_c.get()
}

///|
/// REAL_PROP_ZERO_ABS
fn step_62() -> Unit {
  real_prop_zero_abs_c.set(@real.real_abs_zero())
}

///|
let real_prop_zero_abs_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_ABS")

///|
/// `REAL_PROP_ZERO_ABS`
pub fn real_prop_zero_abs() -> @kernel.Thm {
  real_prop_zero_abs_c.get()
}

///|
/// REAL_PROP_ZERO_NEG
fn step_63() -> Unit {
  real_prop_zero_neg_v1_c.set(@real.real_neg_eq_0())
}

///|
let real_prop_zero_neg_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_NEG")

///|
/// `REAL_PROP_ZERO_NEG`
pub fn real_prop_zero_neg_v1() -> @kernel.Thm {
  real_prop_zero_neg_v1_c.get()
}

///|
/// REAL_PROP_ZERO_INV
fn step_64() -> Unit {
  real_prop_zero_inv_c.set(@real.real_inv_eq_0())
}

///|
let real_prop_zero_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_INV")

///|
/// `REAL_PROP_ZERO_INV`
pub fn real_prop_zero_inv() -> @kernel.Thm {
  real_prop_zero_inv_c.get()
}

///|
/// REAL_PROP_ZERO_NEG
fn step_65() -> Unit {
  real_prop_zero_neg_c.set(@analysis.real_neg_eq0())
}

///|
let real_prop_zero_neg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_NEG")

///|
/// `REAL_PROP_ZERO_NEG`
pub fn real_prop_zero_neg() -> @kernel.Thm {
  real_prop_zero_neg_c.get()
}

///|
/// REAL_PROP_ZERO_SUMSQ
fn step_66() -> Unit {
  real_prop_zero_sumsq_c.set(@analysis.real_sumsq())
}

///|
let real_prop_zero_sumsq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_SUMSQ")

///|
/// `REAL_PROP_ZERO_SUMSQ`
pub fn real_prop_zero_sumsq() -> @kernel.Thm {
  real_prop_zero_sumsq_c.get()
}

///|
/// REAL_PROP_ZERO_POW
fn step_67() -> Unit {
  real_prop_zero_pow_c.set(@real.real_pow_eq_0())
}

///|
let real_prop_zero_pow_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_POW")

///|
/// `REAL_PROP_ZERO_POW`
pub fn real_prop_zero_pow() -> @kernel.Thm {
  real_prop_zero_pow_c.get()
}

///|
/// REAL_PROP_ZERO_SQRT
fn step_68() -> Unit {
  real_prop_zero_sqrt_c.set(@real.sqrt_eq_0())
}

///|
let real_prop_zero_sqrt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_PROP_ZERO_SQRT")

///|
/// `REAL_PROP_ZERO_SQRT`
pub fn real_prop_zero_sqrt() -> @kernel.Thm {
  real_prop_zero_sqrt_c.get()
}

///|
/// REAL_SV_LADD_0
fn step_69() -> Unit {
  real_sv_ladd_0_c.set(@realax.real_add_lid())
}

///|
let real_sv_ladd_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_LADD_0")

///|
/// `REAL_SV_LADD_0`
pub fn real_sv_ladd_0() -> @kernel.Thm {
  real_sv_ladd_0_c.get()
}

///|
/// REAL_SV_INV_0
fn step_70() -> Unit {
  real_sv_inv_0_c.set(@realax.real_inv_0())
}

///|
let real_sv_inv_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_INV_0")

///|
/// `REAL_SV_INV_0`
pub fn real_sv_inv_0() -> @kernel.Thm {
  real_sv_inv_0_c.get()
}

///|
/// REAL_SV_RMUL_0
fn step_71() -> Unit {
  real_sv_rmul_0_c.set(@analysis.real_mul_rzero())
}

///|
let real_sv_rmul_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_RMUL_0")

///|
/// `REAL_SV_RMUL_0`
pub fn real_sv_rmul_0() -> @kernel.Thm {
  real_sv_rmul_0_c.get()
}

///|
/// REAL_SV_LMUL_0
fn step_72() -> Unit {
  real_sv_lmul_0_c.set(@analysis.real_mul_lzero())
}

///|
let real_sv_lmul_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_LMUL_0")

///|
/// `REAL_SV_LMUL_0`
pub fn real_sv_lmul_0() -> @kernel.Thm {
  real_sv_lmul_0_c.get()
}

///|
/// REAL_SV_NEG_0
fn step_73() -> Unit {
  real_sv_neg_0_c.set(@analysis.real_neg_0())
}

///|
let real_sv_neg_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_NEG_0")

///|
/// `REAL_SV_NEG_0`
pub fn real_sv_neg_0() -> @kernel.Thm {
  real_sv_neg_0_c.get()
}

///|
/// REAL_SV_ABS_0
fn step_74() -> Unit {
  real_sv_abs_0_c.set(@real.real_abs_0())
}

///|
let real_sv_abs_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_ABS_0")

///|
/// `REAL_SV_ABS_0`
pub fn real_sv_abs_0() -> @kernel.Thm {
  real_sv_abs_0_c.get()
}

///|
/// REAL_SV_EXP_0
fn step_75() -> Unit {
  real_sv_exp_0_c.set(@transc.real_exp_0())
}

///|
let real_sv_exp_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_EXP_0")

///|
/// `REAL_SV_EXP_0`
pub fn real_sv_exp_0() -> @kernel.Thm {
  real_sv_exp_0_c.get()
}

///|
/// REAL_SV_LN_1
fn step_76() -> Unit {
  real_sv_ln_1_c.set(@transc.ln_1())
}

///|
let real_sv_ln_1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_LN_1")

///|
/// `REAL_SV_LN_1`
pub fn real_sv_ln_1() -> @kernel.Thm {
  real_sv_ln_1_c.get()
}

///|
/// REAL_SV_SQRT_0
fn step_77() -> Unit {
  real_sv_sqrt_0_c.set(@real.sqrt_0())
}

///|
let real_sv_sqrt_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_SQRT_0")

///|
/// `REAL_SV_SQRT_0`
pub fn real_sv_sqrt_0() -> @kernel.Thm {
  real_sv_sqrt_0_c.get()
}

///|
/// REAL_SV_TAN_0
fn step_78() -> Unit {
  real_sv_tan_0_c.set(@transc.tan_0())
}

///|
let real_sv_tan_0_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_TAN_0")

///|
/// `REAL_SV_TAN_0`
pub fn real_sv_tan_0() -> @kernel.Thm {
  real_sv_tan_0_c.get()
}

///|
/// REAL_SV_TAN_PI
fn step_79() -> Unit {
  real_sv_tan_pi_c.set(@transc.tan_pi())
}

///|
let real_sv_tan_pi_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("REAL_SV_TAN_PI")

///|
/// `REAL_SV_TAN_PI`
pub fn real_sv_tan_pi() -> @kernel.Thm {
  real_sv_tan_pi_c.get()
}

///|
/// `REAL_LMUL_TAC`
pub fn real_lmul_tac(x9 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x9
  let t11 = @meson.meson_tac(@list.List([@real.real_eq_mul_lcancel()]))
  let real_mul_ltimes_1 = @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, (!(x == real_of_num(0)) → x * a == x * b) && !(x == real_of_num(0)) → a == b"), t11)
  @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(t, real_mul_ltimes_1)), @tactics.conj_tac), @list.List([@tactics.disch_tac, @tactics.all_tac]))
}

///|
/// `REAL_RMUL_TAC`
pub fn real_rmul_tac(x12 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x12
  let t14 = @meson.meson_tac(@list.List([@real.real_eq_mul_rcancel()]))
  let real_mul_rtimes_1 = @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, (!(x == real_of_num(0)) → a * x == b * x) && !(x == real_of_num(0)) → a == b"), t14)
  @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(t, real_mul_rtimes_1)), @tactics.conj_tac), @list.List([@tactics.disch_tac, @tactics.all_tac]))
}

///|
/// Jordan/real_ext.ml:218
fn step_80() -> Unit raise {
  @parse_ext_override_interface.pop_priority(())
}

///|
fn load_steps() -> Unit raise {
  step_1()
  step_2()
  step_3()
  step_4()
  step_5()
  step_6()
  step_7()
  step_8()
  step_9()
  step_10()
  step_11()
  step_12()
  step_13()
  step_14()
  step_15()
  step_16()
  step_17()
  step_18()
  step_19()
  step_20()
  step_21()
  step_22()
  step_23()
  step_24()
  step_25()
  step_26()
  step_27()
  step_28()
  step_29()
  step_30()
  step_31()
  step_32()
  step_33()
  step_34()
  step_35()
  step_36()
  step_37()
  step_38()
  step_39()
  step_40()
  step_41()
  step_42()
  step_43()
  step_44()
  step_45()
  step_46()
  step_47()
  step_48()
  step_49()
  step_50()
  step_51()
  step_52()
  step_53()
  step_54()
  step_55()
  step_56()
  step_57()
  step_58()
  step_59()
  step_60()
  step_61()
  step_62()
  step_63()
  step_64()
  step_65()
  step_66()
  step_67()
  step_68()
  step_69()
  step_70()
  step_71()
  step_72()
  step_73()
  step_74()
  step_75()
  step_76()
  step_77()
  step_78()
  step_79()
  step_80()
}
