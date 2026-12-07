// Translated from upstream Rqe/testform_thms.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Rqe/testform_thms")

///|
/// t_thm
fn step_1() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([]))
  thm_store.set("t_thm", @tactics.prove(@term_syntax.parse_term("∀ set : (Real) -> Bool, ∀ x : Real, set(x) → true"), t1))
}

///|
/// `t_thm`
pub fn t_thm() -> @kernel.Thm {
  thm_store.get("t_thm")
}

///|
/// f_thm
fn step_2() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([]))
  thm_store.set("f_thm", @tactics.prove(@term_syntax.parse_term("∀ set : (Real) -> Bool, !(∃ x : Real, set(x) && false)"), t2))
}

///|
/// `f_thm`
pub fn f_thm() -> @kernel.Thm {
  thm_store.get("f_thm")
}

///|
/// neg_thm_p
fn step_3() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([]))
  thm_store.set("neg_thm_p", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && !P(x))"), t3))
}

///|
/// `neg_thm_p`
pub fn neg_thm_p() -> @kernel.Thm {
  thm_store.get("neg_thm_p")
}

///|
/// neg_thm_n
fn step_4() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([]))
  thm_store.set("neg_thm_n", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ set : (_) -> Bool, !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → !P(x))"), t4))
}

///|
/// `neg_thm_n`
pub fn neg_thm_n() -> @kernel.Thm {
  thm_store.get("neg_thm_n")
}

///|
/// and_thm_pp
fn step_5() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) && Q(x))"), t5))
}

///|
/// `and_thm_pp`
pub fn and_thm_pp() -> @kernel.Thm {
  thm_store.get("and_thm_pp")
}

///|
/// and_thm_pn
fn step_6() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t6))
}

///|
/// `and_thm_pn`
pub fn and_thm_pn() -> @kernel.Thm {
  thm_store.get("and_thm_pn")
}

///|
/// and_thm_np
fn step_7() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_np", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t7))
}

///|
/// `and_thm_np`
pub fn and_thm_np() -> @kernel.Thm {
  thm_store.get("and_thm_np")
}

///|
/// and_thm_nn
fn step_8() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([]))
  thm_store.set("and_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) && Q(x))"), t8))
}

///|
/// `and_thm_nn`
pub fn and_thm_nn() -> @kernel.Thm {
  thm_store.get("and_thm_nn")
}

///|
/// or_thm_p
fn step_9() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_p", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → P(x) || Q(x))"), t9))
}

///|
/// `or_thm_p`
pub fn or_thm_p() -> @kernel.Thm {
  thm_store.get("or_thm_p")
}

///|
/// or_thm_q
fn step_10() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_q", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) || Q(x))"), t10))
}

///|
/// `or_thm_q`
pub fn or_thm_q() -> @kernel.Thm {
  thm_store.get("or_thm_q")
}

///|
/// or_thm_nn
fn step_11() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([]))
  thm_store.set("or_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && (P(x) || Q(x)))"), t11))
}

///|
/// `or_thm_nn`
pub fn or_thm_nn() -> @kernel.Thm {
  thm_store.get("or_thm_nn")
}

///|
/// imp_thm_pp
fn step_12() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) → Q(x))"), t12))
}

///|
/// `imp_thm_pp`
pub fn imp_thm_pp() -> @kernel.Thm {
  thm_store.get("imp_thm_pp")
}

///|
/// imp_thm_pn
fn step_13() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && (P(x) → Q(x)))"), t13))
}

///|
/// `imp_thm_pn`
pub fn imp_thm_pn() -> @kernel.Thm {
  thm_store.get("imp_thm_pn")
}

///|
/// imp_thm_n
fn step_14() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([]))
  thm_store.set("imp_thm_n", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → P(x) → Q(x))"), t14))
}

///|
/// `imp_thm_n`
pub fn imp_thm_n() -> @kernel.Thm {
  thm_store.get("imp_thm_n")
}

///|
/// iff_thm_pp
fn step_15() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_pp", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → (∀ x : _, set(x) → Q(x)) → (∀ x : _, set(x) → P(x) == Q(x))"), t15))
}

///|
/// `iff_thm_pp`
pub fn iff_thm_pp() -> @kernel.Thm {
  thm_store.get("iff_thm_pp")
}

///|
/// iff_thm_pn
fn step_16() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_pn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → (∀ x : _, set(x) → P(x)) → !(∃ x : _, set(x) && Q(x)) → !(∃ x : _, set(x) && P(x) == Q(x))"), t16))
}

///|
/// `iff_thm_pn`
pub fn iff_thm_pn() -> @kernel.Thm {
  thm_store.get("iff_thm_pn")
}

///|
/// iff_thm_np
fn step_17() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_np", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → (∀ x : _, set(x) → Q(x)) → !(∃ x : _, set(x) && P(x) == Q(x))"), t17))
}

///|
/// `iff_thm_np`
pub fn iff_thm_np() -> @kernel.Thm {
  thm_store.get("iff_thm_np")
}

///|
/// iff_thm_nn
fn step_18() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([]))
  thm_store.set("iff_thm_nn", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ Q : (_) -> Bool, ∀ set : (_) -> Bool, (∃ x : _, set(x)) → !(∃ x : _, set(x) && P(x)) → !(∃ x : _, set(x) && Q(x)) → (∀ x : _, set(x) → P(x) == Q(x))"), t18))
}

///|
/// `iff_thm_nn`
pub fn iff_thm_nn() -> @kernel.Thm {
  thm_store.get("iff_thm_nn")
}

///|
/// eq_lt_thm
fn step_19() -> Unit raise {
  let t19 = @meson.meson_tac(@list.List([@analysis.real_lt_le()]))
  thm_store.set("eq_lt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → !(∃ x : _, set(x) && P(x) < real_of_num(0))"), t19))
}

///|
/// `eq_lt_thm`
pub fn eq_lt_thm() -> @kernel.Thm {
  thm_store.get("eq_lt_thm")
}

///|
/// gt_lt_thm
fn step_20() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([@realax.real_gt(), @realarith.real_lt_refl(), @realarith.real_lt_trans()]))
  thm_store.set("gt_lt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) < real_of_num(0))"), t20))
}

///|
/// `gt_lt_thm`
pub fn gt_lt_thm() -> @kernel.Thm {
  thm_store.get("gt_lt_thm")
}

///|
/// lt_eq_thm
fn step_21() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([@analysis.real_lt_le()]))
  thm_store.set("lt_eq_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) == real_of_num(0))"), t21))
}

///|
/// `lt_eq_thm`
pub fn lt_eq_thm() -> @kernel.Thm {
  thm_store.get("lt_eq_thm")
}

///|
/// gt_eq_thm
fn step_22() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le()]))
  thm_store.set("gt_eq_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) == real_of_num(0))"), t22))
}

///|
/// `gt_eq_thm`
pub fn gt_eq_thm() -> @kernel.Thm {
  thm_store.get("gt_eq_thm")
}

///|
/// eq_gt_thm
fn step_23() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le()]))
  thm_store.set("eq_gt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → !(∃ x : _, set(x) && P(x) > real_of_num(0))"), t23))
}

///|
/// `eq_gt_thm`
pub fn eq_gt_thm() -> @kernel.Thm {
  thm_store.get("eq_gt_thm")
}

///|
/// lt_gt_thm
fn step_24() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans()]))
  thm_store.set("lt_gt_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) > real_of_num(0))"), t24))
}

///|
/// `lt_gt_thm`
pub fn lt_gt_thm() -> @kernel.Thm {
  thm_store.get("lt_gt_thm")
}

///|
/// lt_le_thm
fn step_25() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans()]))
  thm_store.set("lt_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → (∀ x : _, set(x) → P(x) <= real_of_num(0))"), t25))
}

///|
/// `lt_le_thm`
pub fn lt_le_thm() -> @kernel.Thm {
  thm_store.get("lt_le_thm")
}

///|
/// eq_le_thm
fn step_26() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans(), @analysis.real_le()]))
  thm_store.set("eq_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → (∀ x : _, set(x) → P(x) <= real_of_num(0))"), t26))
}

///|
/// `eq_le_thm`
pub fn eq_le_thm() -> @kernel.Thm {
  thm_store.get("eq_le_thm")
}

///|
/// gt_le_thm
fn step_27() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans(), @analysis.real_le()]))
  thm_store.set("gt_le_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → !(∃ x : _, set(x) && P(x) <= real_of_num(0))"), t27))
}

///|
/// `gt_le_thm`
pub fn gt_le_thm() -> @kernel.Thm {
  thm_store.get("gt_le_thm")
}

///|
/// lt_ge_thm
fn step_28() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans(), @realax.real_ge()]))
  thm_store.set("lt_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) < real_of_num(0)) → !(∃ x : _, set(x) && P(x) >= real_of_num(0))"), t28))
}

///|
/// `lt_ge_thm`
pub fn lt_ge_thm() -> @kernel.Thm {
  thm_store.get("lt_ge_thm")
}

///|
/// eq_ge_thm
fn step_29() -> Unit raise {
  let t29 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans(), @realax.real_ge(), @analysis.real_le()]))
  thm_store.set("eq_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) == real_of_num(0)) → (∀ x : _, set(x) → P(x) >= real_of_num(0))"), t29))
}

///|
/// `eq_ge_thm`
pub fn eq_ge_thm() -> @kernel.Thm {
  thm_store.get("eq_ge_thm")
}

///|
/// gt_ge_thm
fn step_30() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([@realax.real_gt(), @analysis.real_lt_le(), @realarith.real_lt_trans(), @realax.real_ge(), @analysis.real_le()]))
  thm_store.set("gt_ge_thm", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Real, ∀ set : (_) -> Bool, (∀ x : _, set(x) → P(x) > real_of_num(0)) → (∀ x : _, set(x) → P(x) >= real_of_num(0))"), t30))
}

///|
/// `gt_ge_thm`
pub fn gt_ge_thm() -> @kernel.Thm {
  thm_store.get("gt_ge_thm")
}

///|
/// NOT_EXISTS_CONJ_THM
fn step_31() -> Unit raise {
  let t31 = @list.List([@meson.meson_tac(@list.List([]))])
  thm_store.set("NOT_EXISTS_CONJ_THM", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("!(∃ x : _, (P : (_) -> Bool)(x) && (Q : (_) -> Bool)(x)) → (∀ x : _, P(x) → !Q(x))"), t31))
}

///|
/// `NOT_EXISTS_CONJ_THM`
pub fn not_exists_conj_thm() -> @kernel.Thm {
  thm_store.get("NOT_EXISTS_CONJ_THM")
}

///|
/// testform_itlem
fn step_32() -> Unit raise {
  let t32 = @list.List([@meson.meson_tac(@list.List([]))])
  thm_store.set("testform_itlem", @rqe_tactics_ext.prove_by_refinement(@term_syntax.parse_term("(∀ x : _, (P : (_) -> Bool)(x) → !(Q : (_) -> Bool)(x)) → (∀ x : _, (P2 : (_) -> Bool)(x) → !Q(x)) → (∀ x : _, P(x) || P2(x) → !Q(x))"), t32))
}

///|
/// `testform_itlem`
pub fn testform_itlem() -> @kernel.Thm {
  thm_store.get("testform_itlem")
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
