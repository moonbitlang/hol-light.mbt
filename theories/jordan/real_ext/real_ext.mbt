// Translated from upstream Jordan/real_ext.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Jordan/real_ext")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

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
  let t1 = @meson.meson_tac(@list.List([@real.thm("REAL_EQ_MUL_LCANCEL")]))
  thm_store.set("REAL_MUL_LTIMES", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, x * a == x * b → !(x == real_of_num(0)) → a == b"), t1))
}

///|
/// REAL_MUL_RTIMES
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([@real.thm("REAL_EQ_MUL_RCANCEL")]))
  thm_store.set("REAL_MUL_RTIMES", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, a * x == b * x → !(x == real_of_num(0)) → a == b"), t2))
}

///|
/// REAL_PROP_EQ_LMUL
fn step_5() -> Unit {
  thm_store.set("REAL_PROP_EQ_LMUL", thm_store.get("REAL_MUL_LTIMES"))
}

///|
/// REAL_PROP_EQ_RMUL
fn step_6() -> Unit {
  thm_store.set("REAL_PROP_EQ_RMUL", thm_store.get("REAL_MUL_RTIMES"))
}

///|
/// REAL_PROP_EQ_LMUL_'
fn step_7() -> Unit {
  thm_store.set("REAL_PROP_EQ_LMUL_'", @real.thm("REAL_EQ_MUL_LCANCEL"))
}

///|
/// REAL_PROP_EQ_RMUL_'
fn step_8() -> Unit {
  thm_store.set("REAL_PROP_EQ_RMUL_'", @real.thm("REAL_EQ_MUL_LCANCEL"))
}

///|
/// REAL_PROP_EQ_SQRT
fn step_9() -> Unit {
  thm_store.set("REAL_PROP_EQ_SQRT", @real.thm("SQRT_INJ"))
}

///|
/// REAL_MK_LE_SQUARE
fn step_10() -> Unit {
  thm_store.set("REAL_MK_LE_SQUARE", @analysis.thm("REAL_LE_SQUARE_POW"))
}

///|
/// REAL_MUL_LTIMES_LE
fn step_11() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([@real.thm("REAL_LE_LMUL_EQ")]))
  thm_store.set("REAL_MUL_LTIMES_LE", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, x * a <= x * b → real_of_num(0) < x → a <= b"), t3))
}

///|
/// REAL_MUL_RTIMES_LE
fn step_12() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LE_RMUL_EQ")]))
  thm_store.set("REAL_MUL_RTIMES_LE", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, a * x <= b * x → real_of_num(0) < x → a <= b"), t4))
}

///|
/// REAL_PROP_LE_LCANCEL
fn step_13() -> Unit {
  thm_store.set("REAL_PROP_LE_LCANCEL", thm_store.get("REAL_MUL_LTIMES_LE"))
}

///|
/// REAL_PROP_LE_RCANCEL
fn step_14() -> Unit {
  thm_store.set("REAL_PROP_LE_RCANCEL", thm_store.get("REAL_MUL_RTIMES_LE"))
}

///|
/// REAL_PROP_LE_LMUL
fn step_15() -> Unit {
  thm_store.set("REAL_PROP_LE_LMUL", @real.thm("REAL_LE_LMUL"))
}

///|
/// REAL_PROP_LE_RMUL
fn step_16() -> Unit {
  thm_store.set("REAL_PROP_LE_RMUL", @real.thm("REAL_LE_RMUL"))
}

///|
/// REAL_PROP_LE_LRMUL
fn step_17() -> Unit {
  thm_store.set("REAL_PROP_LE_LRMUL", @real.thm("REAL_LE_MUL2"))
}

///|
/// REAL_PROP_LE_POW
fn step_18() -> Unit {
  thm_store.set("REAL_PROP_LE_POW", @analysis.thm("POW_LE"))
}

///|
/// REAL_PROP_LE_SQRT
fn step_19() -> Unit {
  thm_store.set("REAL_PROP_LE_SQRT", @real.thm("SQRT_MONO_LE_EQ"))
}

///|
/// REAL_MK_LT_SQUARE
fn step_20() -> Unit {
  thm_store.set("REAL_MK_LT_SQUARE", @real.thm("REAL_LT_SQUARE"))
}

///|
/// REAL_PROP_LT_LCANCEL
fn step_21() -> Unit {
  thm_store.set("REAL_PROP_LT_LCANCEL", @real.thm("REAL_LT_LCANCEL_IMP"))
}

///|
/// REAL_PROP_LT_RCANCEL
fn step_22() -> Unit {
  thm_store.set("REAL_PROP_LT_RCANCEL", @real.thm("REAL_LT_RCANCEL_IMP"))
}

///|
/// REAL_PROP_LT_LMUL
fn step_23() -> Unit {
  thm_store.set("REAL_PROP_LT_LMUL", @real.thm("REAL_LT_LMUL"))
}

///|
/// REAL_PROP_LT_RMUL
fn step_24() -> Unit {
  thm_store.set("REAL_PROP_LT_RMUL", @real.thm("REAL_LT_RMUL"))
}

///|
/// REAL_PROP_LT_LRMUL
fn step_25() -> Unit {
  thm_store.set("REAL_PROP_LT_LRMUL", @real.thm("REAL_LT_MUL2"))
}

///|
/// REAL_PROP_LT_SQRT
fn step_26() -> Unit {
  thm_store.set("REAL_PROP_LT_SQRT", @real.thm("SQRT_MONO_LT_EQ"))
}

///|
/// REAL_MK_NN_SQUARE
fn step_27() -> Unit {
  thm_store.set("REAL_MK_NN_SQUARE", @analysis.thm("REAL_LE_SQUARE"))
}

///|
/// REAL_MK_NN_ABS
fn step_28() -> Unit {
  thm_store.set("REAL_MK_NN_ABS", @analysis.thm("ABS_POS"))
}

///|
/// REAL_PROP_NN_POS
fn step_29() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LT_LE")]))
  thm_store.set("REAL_PROP_NN_POS", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, x < y → x <= y"), t5))
}

///|
/// REAL_PROP_NN_ADD2
fn step_30() -> Unit {
  thm_store.set("REAL_PROP_NN_ADD2", @realarith.thm("REAL_LE_ADD"))
}

///|
/// REAL_PROP_NN_DOUBLE
fn step_31() -> Unit {
  thm_store.set("REAL_PROP_NN_DOUBLE", @analysis.thm("REAL_LE_DOUBLE"))
}

///|
/// REAL_PROP_NN_RCANCEL
fn step_32() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([thm_store.get("REAL_PROP_LE_RCANCEL"), @analysis.thm("REAL_MUL_LZERO")]))
  thm_store.set("REAL_PROP_NN_RCANCEL", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) <= y * x → real_of_num(0) <= y"), t6))
}

///|
/// REAL_PROP_NN_LCANCEL
fn step_33() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([thm_store.get("REAL_PROP_LE_LCANCEL"), @analysis.thm("REAL_MUL_RZERO")]))
  thm_store.set("REAL_PROP_NN_LCANCEL", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ y : Real, real_of_num(0) < x && real_of_num(0) <= x * y → real_of_num(0) <= y"), t7))
}

///|
/// REAL_PROP_NN_MUL2
fn step_34() -> Unit {
  thm_store.set("REAL_PROP_NN_MUL2", @analysis.thm("REAL_LE_MUL"))
}

///|
/// REAL_PROP_NN_POW
fn step_35() -> Unit {
  thm_store.set("REAL_PROP_NN_POW", @real.thm("REAL_POW_LE"))
}

///|
/// REAL_PROP_NN_SQUARE
fn step_36() -> Unit {
  thm_store.set("REAL_PROP_NN_SQUARE", @real.thm("REAL_LE_POW_2"))
}

///|
/// REAL_PROP_NN_SQRT
fn step_37() -> Unit {
  thm_store.set("REAL_PROP_NN_SQRT", @real.thm("SQRT_POS_LE"))
}

///|
/// REAL_PROP_NN_INV
fn step_38() -> Unit {
  thm_store.set("REAL_PROP_NN_INV", @real.thm("REAL_LE_INV_EQ"))
}

///|
/// REAL_PROP_NN_SIN
fn step_39() -> Unit {
  thm_store.set("REAL_PROP_NN_SIN", @transc.thm("SIN_POS_PI_LE"))
}

///|
/// REAL_PROP_NN_ATN
fn step_40() -> Unit {
  thm_store.set("REAL_PROP_NN_ATN", @transc.thm("ATN_POS_LE"))
}

///|
/// REAL_MK_POS_ABS
fn step_41() -> Unit {
  thm_store.set("REAL_MK_POS_ABS", @real.thm("REAL_ABS_NZ"))
}

///|
/// REAL_MK_POS_EXP
fn step_42() -> Unit {
  thm_store.set("REAL_MK_POS_EXP", @transc.thm("REAL_EXP_POS_LT"))
}

///|
/// REAL_MK_POS_LN
fn step_43() -> Unit {
  thm_store.set("REAL_MK_POS_LN", @transc.thm("LN_POS_LT"))
}

///|
/// REAL_MK_POS_PI
fn step_44() -> Unit {
  thm_store.set("REAL_MK_POS_PI", @transc.thm("PI_POS"))
}

///|
/// REAL_PROP_POS_ADD2
fn step_45() -> Unit {
  thm_store.set("REAL_PROP_POS_ADD2", @analysis.thm("REAL_LT_ADD"))
}

///|
/// REAL_PROP_POS_LADD
fn step_46() -> Unit {
  thm_store.set("REAL_PROP_POS_LADD", @realarith.thm("REAL_LET_ADD"))
}

///|
/// REAL_PROP_POS_RADD
fn step_47() -> Unit {
  thm_store.set("REAL_PROP_POS_RADD", @analysis.thm("REAL_LTE_ADD"))
}

///|
/// REAL_PROP_POS_LMUL
fn step_48() -> Unit {
  thm_store.set("REAL_PROP_POS_LMUL", @analysis.thm("REAL_LT_LMUL_0"))
}

///|
/// REAL_PROP_POS_RMUL
fn step_49() -> Unit {
  thm_store.set("REAL_PROP_POS_RMUL", @analysis.thm("REAL_LT_RMUL_0"))
}

///|
/// REAL_PROP_POS_MUL2
fn step_50() -> Unit {
  thm_store.set("REAL_PROP_POS_MUL2", @real.thm("REAL_LT_MUL"))
}

///|
/// REAL_PROP_POS_SQRT
fn step_51() -> Unit {
  thm_store.set("REAL_PROP_POS_SQRT", @real.thm("SQRT_POS_LT"))
}

///|
/// REAL_PROP_POS_POW
fn step_52() -> Unit {
  thm_store.set("REAL_PROP_POS_POW", @real.thm("REAL_POW_LT"))
}

///|
/// REAL_PROP_POS_INV
fn step_53() -> Unit {
  thm_store.set("REAL_PROP_POS_INV", @real.thm("REAL_LT_INV"))
}

///|
/// REAL_PROP_POS_SIN
fn step_54() -> Unit {
  thm_store.set("REAL_PROP_POS_SIN", @transc.thm("SIN_POS_PI"))
}

///|
/// REAL_PROP_POS_TAN
fn step_55() -> Unit {
  thm_store.set("REAL_PROP_POS_TAN", @transc.thm("TAN_POS_PI2"))
}

///|
/// REAL_PROP_POS_ATN
fn step_56() -> Unit {
  thm_store.set("REAL_PROP_POS_ATN", @transc.thm("ATN_POS_LT"))
}

///|
/// REAL_MK_NZ_POS
fn step_57() -> Unit {
  thm_store.set("REAL_MK_NZ_POS", @analysis.thm("REAL_LT_IMP_NZ"))
}

///|
/// REAL_MK_NZ_EXP
fn step_58() -> Unit {
  thm_store.set("REAL_MK_NZ_EXP", @transc.thm("REAL_EXP_NZ"))
}

///|
/// REAL_PROP_NZ_ABS
fn step_59() -> Unit raise {
  let t8 = @simp.rewrite_tac(@list.List([@analysis.thm("ABS_ZERO")]))
  thm_store.set("REAL_PROP_NZ_ABS", @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, !(x == real_of_num(0)) → !(abs(x) == real_of_num(0))"), t8))
}

///|
/// REAL_PROP_NZ_POW
fn step_60() -> Unit {
  thm_store.set("REAL_PROP_NZ_POW", @real.thm("REAL_POW_NZ"))
}

///|
/// REAL_PROP_NZ_INV
fn step_61() -> Unit {
  thm_store.set("REAL_PROP_NZ_INV", @analysis.thm("REAL_INV_NZ"))
}

///|
/// REAL_PROP_ZERO_ABS
fn step_62() -> Unit {
  thm_store.set("REAL_PROP_ZERO_ABS", @real.thm("REAL_ABS_ZERO"))
}

///|
/// REAL_PROP_ZERO_NEG
fn step_63() -> Unit {
  thm_store.set("REAL_PROP_ZERO_NEG#v1", @real.thm("REAL_NEG_EQ_0"))
}

///|
/// REAL_PROP_ZERO_INV
fn step_64() -> Unit {
  thm_store.set("REAL_PROP_ZERO_INV", @real.thm("REAL_INV_EQ_0"))
}

///|
/// REAL_PROP_ZERO_NEG
fn step_65() -> Unit {
  thm_store.set("REAL_PROP_ZERO_NEG", @analysis.thm("REAL_NEG_EQ0"))
}

///|
/// REAL_PROP_ZERO_SUMSQ
fn step_66() -> Unit {
  thm_store.set("REAL_PROP_ZERO_SUMSQ", @analysis.thm("REAL_SUMSQ"))
}

///|
/// REAL_PROP_ZERO_POW
fn step_67() -> Unit {
  thm_store.set("REAL_PROP_ZERO_POW", @real.thm("REAL_POW_EQ_0"))
}

///|
/// REAL_PROP_ZERO_SQRT
fn step_68() -> Unit {
  thm_store.set("REAL_PROP_ZERO_SQRT", @real.thm("SQRT_EQ_0"))
}

///|
/// REAL_SV_LADD_0
fn step_69() -> Unit {
  thm_store.set("REAL_SV_LADD_0", @realax.thm("REAL_ADD_LID"))
}

///|
/// REAL_SV_INV_0
fn step_70() -> Unit {
  thm_store.set("REAL_SV_INV_0", @realax.thm("REAL_INV_0"))
}

///|
/// REAL_SV_RMUL_0
fn step_71() -> Unit {
  thm_store.set("REAL_SV_RMUL_0", @analysis.thm("REAL_MUL_RZERO"))
}

///|
/// REAL_SV_LMUL_0
fn step_72() -> Unit {
  thm_store.set("REAL_SV_LMUL_0", @analysis.thm("REAL_MUL_LZERO"))
}

///|
/// REAL_SV_NEG_0
fn step_73() -> Unit {
  thm_store.set("REAL_SV_NEG_0", @analysis.thm("REAL_NEG_0"))
}

///|
/// REAL_SV_ABS_0
fn step_74() -> Unit {
  thm_store.set("REAL_SV_ABS_0", @real.thm("REAL_ABS_0"))
}

///|
/// REAL_SV_EXP_0
fn step_75() -> Unit {
  thm_store.set("REAL_SV_EXP_0", @transc.thm("REAL_EXP_0"))
}

///|
/// REAL_SV_LN_1
fn step_76() -> Unit {
  thm_store.set("REAL_SV_LN_1", @transc.thm("LN_1"))
}

///|
/// REAL_SV_SQRT_0
fn step_77() -> Unit {
  thm_store.set("REAL_SV_SQRT_0", @real.thm("SQRT_0"))
}

///|
/// REAL_SV_TAN_0
fn step_78() -> Unit {
  thm_store.set("REAL_SV_TAN_0", @transc.thm("TAN_0"))
}

///|
/// REAL_SV_TAN_PI
fn step_79() -> Unit {
  thm_store.set("REAL_SV_TAN_PI", @transc.thm("TAN_PI"))
}

///|
/// `REAL_LMUL_TAC`
pub fn real_lmul_tac(x9 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x9
  let t11 = @meson.meson_tac(@list.List([@real.thm("REAL_EQ_MUL_LCANCEL")]))
  let real_mul_ltimes_1 = @tactics_refine.prove(@term_syntax.parse_term("∀ x : Real, ∀ a : Real, ∀ b : Real, (!(x == real_of_num(0)) → x * a == x * b) && !(x == real_of_num(0)) → a == b"), t11)
  @tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(@bool.spec(t, real_mul_ltimes_1)), @tactics.conj_tac), @list.List([@tactics.disch_tac, @tactics.all_tac]))
}

///|
/// `REAL_RMUL_TAC`
pub fn real_rmul_tac(x12 : @kernel.Term) -> @tactics.Tactic raise {
  let t = x12
  let t14 = @meson.meson_tac(@list.List([@real.thm("REAL_EQ_MUL_RCANCEL")]))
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
