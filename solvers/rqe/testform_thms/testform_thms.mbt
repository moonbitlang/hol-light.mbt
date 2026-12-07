// Translated from upstream Rqe/testform_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/testform_thms")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// t_thm
fn step_1() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  thm_store.set("t_thm", @tactics.prove(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ x : Real, set(x) → true"), t1))
}

///|
/// f_thm
fn step_2() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([]))
  thm_store.set("f_thm", @tactics.prove(@term_syntax.parse_term("∀ set : (Real) -> Bool, !(∃ x : Real, set(x) && false)"), t2))
}

///|
/// neg_thm_p
fn step_3() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  thm_store.set("neg_thm_p", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && !P(x))"), t3))
}

///|
/// neg_thm_n
fn step_4() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  thm_store.set("neg_thm_n", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ set : (_) -> Bool, !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → !P(x))"), t4))
}

///|
/// and_thm_pp
fn step_5() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) && Q(x))"), t5))
}

///|
/// and_thm_pn
fn step_6() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t6))
}

///|
/// and_thm_np
fn step_7() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_np", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t7))
}

///|
/// and_thm_nn
fn step_8() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t8))
}

///|
/// or_thm_p
fn step_9() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_p", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → P(x) || Q(x))"), t9))
}

///|
/// or_thm_q
fn step_10() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_q", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) || Q(x))"), t10))
}

///|
/// or_thm_nn
fn step_11() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && (P(x) || Q(x)))"), t11))
}

///|
/// imp_thm_pp
fn step_12() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) → Q(x))"), t12))
}

///|
/// imp_thm_pn
fn step_13() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && (P(x) → Q(x)))"), t13))
}

///|
/// imp_thm_n
fn step_14() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_n", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → P(x) → Q(x))"), t14))
}

///|
/// iff_thm_pp
fn step_15() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) == Q(x))"), t15))
}

///|
/// iff_thm_pn
fn step_16() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) == Q(x))"), t16))
}

///|
/// iff_thm_np
fn step_17() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_np", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → Q(x)) → !(∃ x : _, set(x) && P(x) == Q(x))"), t17))
}

///|
/// iff_thm_nn
fn step_18() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → (∀ x : _, set(x) → P(x) == Q(x))"), t18))
}

///|
/// eq_lt_thm
fn step_19() -> Unit raise {
  let t19 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LT_LE")]))
  thm_store.set("eq_lt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → !(∃ x : _, set(x) && P(x) < real_of_num(0))"), t19))
}

///|
/// gt_lt_thm
fn step_20() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @realarith.thm("REAL_LT_REFL"), @realarith.thm("REAL_LT_TRANS")]))
  thm_store.set("gt_lt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) < real_of_num(0))"), t20))
}

///|
/// lt_eq_thm
fn step_21() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([@analysis.thm("REAL_LT_LE")]))
  thm_store.set("lt_eq_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) == real_of_num(0))"), t21))
}

///|
/// gt_eq_thm
fn step_22() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE")]))
  thm_store.set("gt_eq_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) == real_of_num(0))"), t22))
}

///|
/// eq_gt_thm
fn step_23() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE")]))
  thm_store.set("eq_gt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → !(∃ x : _, set(x) && P(x) > real_of_num(0))"), t23))
}

///|
/// lt_gt_thm
fn step_24() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS")]))
  thm_store.set("lt_gt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) > real_of_num(0))"), t24))
}

///|
/// lt_le_thm
fn step_25() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS")]))
  thm_store.set("lt_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → (∀ x : _, set(x) → P(x) <= real_of_num(0))"), t25))
}

///|
/// eq_le_thm
fn step_26() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS"), @analysis.thm("real_le")]))
  thm_store.set("eq_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → (∀ x : _, set(x) → P(x) <= real_of_num(0))"), t26))
}

///|
/// gt_le_thm
fn step_27() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS"), @analysis.thm("real_le")]))
  thm_store.set("gt_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) <= real_of_num(0))"), t27))
}

///|
/// lt_ge_thm
fn step_28() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS"), @realax.thm("real_ge")]))
  thm_store.set("lt_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) >= real_of_num(0))"), t28))
}

///|
/// eq_ge_thm
fn step_29() -> Unit raise {
  let t29 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS"), @realax.thm("real_ge"), @analysis.thm("real_le")]))
  thm_store.set("eq_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → (∀ x : _, set(x) → P(x) >= real_of_num(0))"), t29))
}

///|
/// gt_ge_thm
fn step_30() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([@realax.thm("real_gt"), @analysis.thm("REAL_LT_LE"), @realarith.thm("REAL_LT_TRANS"), @realax.thm("real_ge"), @analysis.thm("real_le")]))
  thm_store.set("gt_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → (∀ x : _, set(x) → P(x) >= real_of_num(0))"), t30))
}

///|
/// NOT_EXISTS_CONJ_THM
fn step_31() -> Unit raise {
  let t31 = @list.List([@meson.meson_tac(@list.List([]))])
  thm_store.set("NOT_EXISTS_CONJ_THM", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("!(∃ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) → (∀ x : _, P(x) → !Q(x))"), t31))
}

///|
/// testform_itlem
fn step_32() -> Unit raise {
  let t32 = @list.List([@meson.meson_tac(@list.List([]))])
  thm_store.set("testform_itlem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x) → !(Q : (_) -> Bool)(x)) → (∀ x : _, (P2 : (_) -> Bool)(x) → !Q(x)) → (∀ x : _, P(x) || P2(x) → !Q(x))"), t32))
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
}
