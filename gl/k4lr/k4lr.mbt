// Translated from upstream GL/k4lr.ml; edit this file directly.

///|
let k4lraxiom_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRaxiom_RULES")

///|
/// `K4LRaxiom_RULES`
pub fn k4lraxiom_rules() -> @kernel.Thm {
  k4lraxiom_rules_c.get()
}

///|
let k4lraxiom_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRaxiom_INDUCT")

///|
/// `K4LRaxiom_INDUCT`
pub fn k4lraxiom_induct() -> @kernel.Thm {
  k4lraxiom_induct_c.get()
}

///|
let k4lraxiom_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRaxiom_CASES")

///|
/// `K4LRaxiom_CASES`
pub fn k4lraxiom_cases() -> @kernel.Thm {
  k4lraxiom_cases_c.get()
}

///|
/// K4LRaxiom_RULES, K4LRaxiom_INDUCT, K4LRaxiom_CASES
fn step_1() -> Unit raise {
  let (k4lraxiom_rules, k4lraxiom_induct, k4lraxiom_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ p : Form, ∀ q : Form, (K4LRaxiom : (Form) -> Bool)(op_minus_minus_gt(p, op_minus_minus_gt(q, p)))) && (∀ p : Form, ∀ q : Form, ∀ r : Form, K4LRaxiom(op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, r)), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r))))) && (∀ p : Form, K4LRaxiom(op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, False), False), p))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(p, q)))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(q, p)))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(op_minus_minus_gt(q, p), op_lt_minus_gt(p, q))))) && K4LRaxiom(op_lt_minus_gt(True, op_minus_minus_gt(False, False))) && (∀ p : Form, K4LRaxiom(op_lt_minus_gt(Not(p), op_minus_minus_gt(p, False)))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_lt_minus_gt(op_amp_amp(p, q), op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, False)), False)))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_lt_minus_gt(op_bar_bar(p, q), Not(op_amp_amp(Not(p), Not(q)))))) && (∀ p : Form, ∀ q : Form, K4LRaxiom(op_minus_minus_gt(Box(op_minus_minus_gt(p, q)), op_minus_minus_gt(Box(p), Box(q))))) && (∀ p : Form, K4LRaxiom(op_minus_minus_gt(Box(p), Box(Box(p)))))"))
  k4lraxiom_rules_c.set(k4lraxiom_rules)
  k4lraxiom_induct_c.set(k4lraxiom_induct)
  k4lraxiom_cases_c.set(k4lraxiom_cases)
}

///|
let k4lrproves_rules_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRproves_RULES")

///|
/// `K4LRproves_RULES`
pub fn k4lrproves_rules() -> @kernel.Thm {
  k4lrproves_rules_c.get()
}

///|
let k4lrproves_induct_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRproves_INDUCT")

///|
/// `K4LRproves_INDUCT`
pub fn k4lrproves_induct() -> @kernel.Thm {
  k4lrproves_induct_c.get()
}

///|
let k4lrproves_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRproves_CASES")

///|
/// `K4LRproves_CASES`
pub fn k4lrproves_cases() -> @kernel.Thm {
  k4lrproves_cases_c.get()
}

///|
/// K4LRproves_RULES, K4LRproves_INDUCT, K4LRproves_CASES
fn step_2() -> Unit raise {
  let (k4lrproves_rules, k4lrproves_induct, k4lrproves_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ p : Form, K4LRaxiom(p) → (op_bar_tilde : (Form) -> Bool)(p)) && (∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(p) → op_bar_tilde(q)) && (∀ p : Form, op_bar_tilde(p) → op_bar_tilde(Box(p))) && (∀ p : Form, op_bar_tilde(op_minus_minus_gt(Box(p), p)) → op_bar_tilde(p))"))
  k4lrproves_rules_c.set(k4lrproves_rules)
  k4lrproves_induct_c.set(k4lrproves_induct)
  k4lrproves_cases_c.set(k4lrproves_cases)
}

///|
/// K4LR_axiom_addimp
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_addimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, p)))"), t1))
}

///|
let k4lr_axiom_addimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_addimp")

///|
/// `K4LR_axiom_addimp`
pub fn k4lr_axiom_addimp() -> @kernel.Thm {
  k4lr_axiom_addimp_c.get()
}

///|
/// K4LR_axiom_distribimp
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_distribimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, r)), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r))))"), t2))
}

///|
let k4lr_axiom_distribimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_distribimp")

///|
/// `K4LR_axiom_distribimp`
pub fn k4lr_axiom_distribimp() -> @kernel.Thm {
  k4lr_axiom_distribimp_c.get()
}

///|
/// K4LR_axiom_doubleneg
fn step_5() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_doubleneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, False), False), p))"), t3))
}

///|
let k4lr_axiom_doubleneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_doubleneg")

///|
/// `K4LR_axiom_doubleneg`
pub fn k4lr_axiom_doubleneg() -> @kernel.Thm {
  k4lr_axiom_doubleneg_c.get()
}

///|
/// K4LR_axiom_iffimp1
fn step_6() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_iffimp1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(p, q)))"), t4))
}

///|
let k4lr_axiom_iffimp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_iffimp1")

///|
/// `K4LR_axiom_iffimp1`
pub fn k4lr_axiom_iffimp1() -> @kernel.Thm {
  k4lr_axiom_iffimp1_c.get()
}

///|
/// K4LR_axiom_iffimp2
fn step_7() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_iffimp2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(q, p)))"), t5))
}

///|
let k4lr_axiom_iffimp2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_iffimp2")

///|
/// `K4LR_axiom_iffimp2`
pub fn k4lr_axiom_iffimp2() -> @kernel.Thm {
  k4lr_axiom_iffimp2_c.get()
}

///|
/// K4LR_axiom_impiff
fn step_8() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_impiff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(op_minus_minus_gt(q, p), op_lt_minus_gt(p, q))))"), t6))
}

///|
let k4lr_axiom_impiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_impiff")

///|
/// `K4LR_axiom_impiff`
pub fn k4lr_axiom_impiff() -> @kernel.Thm {
  k4lr_axiom_impiff_c.get()
}

///|
/// K4LR_axiom_true
fn step_9() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_true_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_tilde(op_lt_minus_gt(True, op_minus_minus_gt(False, False)))"), t7))
}

///|
let k4lr_axiom_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_true")

///|
/// `K4LR_axiom_true`
pub fn k4lr_axiom_true() -> @kernel.Thm {
  k4lr_axiom_true_c.get()
}

///|
/// K4LR_axiom_not
fn step_10() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(Not(p), op_minus_minus_gt(p, False)))"), t8))
}

///|
let k4lr_axiom_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_not")

///|
/// `K4LR_axiom_not`
pub fn k4lr_axiom_not() -> @kernel.Thm {
  k4lr_axiom_not_c.get()
}

///|
/// K4LR_axiom_and
fn step_11() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_and_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(p, q), op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, False)), False)))"), t9))
}

///|
let k4lr_axiom_and_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_and")

///|
/// `K4LR_axiom_and`
pub fn k4lr_axiom_and() -> @kernel.Thm {
  k4lr_axiom_and_c.get()
}

///|
/// K4LR_axiom_or
fn step_12() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_or_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_bar_bar(p, q), Not(op_amp_amp(Not(p), Not(q)))))"), t10))
}

///|
let k4lr_axiom_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_or")

///|
/// `K4LR_axiom_or`
pub fn k4lr_axiom_or() -> @kernel.Thm {
  k4lr_axiom_or_c.get()
}

///|
/// K4LR_axiom_boximp
fn step_13() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_boximp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(Box(op_minus_minus_gt(p, q)), op_minus_minus_gt(Box(p), Box(q))))"), t11))
}

///|
let k4lr_axiom_boximp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_boximp")

///|
/// `K4LR_axiom_boximp`
pub fn k4lr_axiom_boximp() -> @kernel.Thm {
  k4lr_axiom_boximp_c.get()
}

///|
/// K4LR_axiom_4
fn step_14() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules()]))
  k4lr_axiom_4_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(Box(p), Box(Box(p))))"), t12))
}

///|
let k4lr_axiom_4_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_axiom_4")

///|
/// `K4LR_axiom_4`
pub fn k4lr_axiom_4() -> @kernel.Thm {
  k4lr_axiom_4_c.get()
}

///|
/// K4LR_modusponens
fn step_15() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([k4lrproves_rules()]))
  k4lr_modusponens_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(p, (q : Form))) && op_bar_tilde(p) → op_bar_tilde(q)"), t13))
}

///|
let k4lr_modusponens_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_modusponens")

///|
/// `K4LR_modusponens`
pub fn k4lr_modusponens() -> @kernel.Thm {
  k4lr_modusponens_c.get()
}

///|
/// K4LR_necessitation
fn step_16() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([k4lrproves_rules()]))
  k4lr_necessitation_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(p) → op_bar_tilde(Box(p))"), t14))
}

///|
let k4lr_necessitation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_necessitation")

///|
/// `K4LR_necessitation`
pub fn k4lr_necessitation() -> @kernel.Thm {
  k4lr_necessitation_c.get()
}

///|
/// K4LR_lobrule
fn step_17() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([k4lrproves_rules()]))
  k4lr_lobrule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(Box(p), p)) → op_bar_tilde(p)"), t15))
}

///|
let k4lr_lobrule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_lobrule")

///|
/// `K4LR_lobrule`
pub fn k4lr_lobrule() -> @kernel.Thm {
  k4lr_lobrule_c.get()
}

///|
/// K4LR_iff_imp1
fn step_18() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_iffimp1()]))
  k4lr_iff_imp1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(p, q))"), t16))
}

///|
let k4lr_iff_imp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_imp1")

///|
/// `K4LR_iff_imp1`
pub fn k4lr_iff_imp1() -> @kernel.Thm {
  k4lr_iff_imp1_c.get()
}

///|
/// K4LR_iff_imp2
fn step_19() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_iffimp2()]))
  k4lr_iff_imp2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(q, p))"), t17))
}

///|
let k4lr_iff_imp2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_imp2")

///|
/// `K4LR_iff_imp2`
pub fn k4lr_iff_imp2() -> @kernel.Thm {
  k4lr_iff_imp2_c.get()
}

///|
/// K4LR_imp_antisym
fn step_20() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_impiff()]))
  k4lr_imp_antisym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(op_minus_minus_gt(q, p)) → op_bar_tilde(op_lt_minus_gt(p, q))"), t18))
}

///|
let k4lr_imp_antisym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_antisym")

///|
/// `K4LR_imp_antisym`
pub fn k4lr_imp_antisym() -> @kernel.Thm {
  k4lr_imp_antisym_c.get()
}

///|
/// K4LR_add_assum
fn step_21() -> Unit raise {
  let t19 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_addimp()]))
  k4lr_add_assum_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(q) → op_bar_tilde(op_minus_minus_gt(p, q))"), t19))
}

///|
let k4lr_add_assum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_add_assum")

///|
/// `K4LR_add_assum`
pub fn k4lr_add_assum() -> @kernel.Thm {
  k4lr_add_assum_c.get()
}

///|
/// K4LR_imp_refl_th
fn step_22() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_distribimp(), k4lr_axiom_addimp()]))
  k4lr_imp_refl_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(p, p))"), t20))
}

///|
let k4lr_imp_refl_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_refl_th")

///|
/// `K4LR_imp_refl_th`
pub fn k4lr_imp_refl_th() -> @kernel.Thm {
  k4lr_imp_refl_th_c.get()
}

///|
/// K4LR_imp_add_assum
fn step_23() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_distribimp(), k4lr_add_assum()]))
  k4lr_imp_add_assum_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(q, r)) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r)))"), t21))
}

///|
let k4lr_imp_add_assum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_add_assum")

///|
/// `K4LR_imp_add_assum`
pub fn k4lr_imp_add_assum() -> @kernel.Thm {
  k4lr_imp_add_assum_c.get()
}

///|
/// K4LR_imp_unduplicate
fn step_24() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_distribimp(), k4lr_imp_refl_th()]))
  k4lr_imp_unduplicate_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(p, q))) → op_bar_tilde(op_minus_minus_gt(p, q))"), t22))
}

///|
let k4lr_imp_unduplicate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_unduplicate")

///|
/// `K4LR_imp_unduplicate`
pub fn k4lr_imp_unduplicate() -> @kernel.Thm {
  k4lr_imp_unduplicate_c.get()
}

///|
/// K4LR_imp_trans
fn step_25() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_imp_add_assum()]))
  k4lr_imp_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(op_minus_minus_gt(q, (r : Form))) → op_bar_tilde(op_minus_minus_gt(p, r))"), t23))
}

///|
let k4lr_imp_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_trans")

///|
/// `K4LR_imp_trans`
pub fn k4lr_imp_trans() -> @kernel.Thm {
  k4lr_imp_trans_c.get()
}

///|
/// K4LR_imp_swap
fn step_26() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_axiom_addimp(), k4lr_modusponens(), k4lr_axiom_distribimp()]))
  k4lr_imp_swap_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r))) → op_bar_tilde(op_minus_minus_gt(q, op_minus_minus_gt(p, r)))"), t24))
}

///|
let k4lr_imp_swap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_swap")

///|
/// `K4LR_imp_swap`
pub fn k4lr_imp_swap() -> @kernel.Thm {
  k4lr_imp_swap_c.get()
}

///|
/// K4LR_imp_trans_chain_2
fn step_27() -> Unit raise {
  let t25 = @meson.asm_meson_tac(@list.List([k4lr_imp_trans(), k4lr_imp_swap(), k4lr_imp_unduplicate()]))
  k4lr_imp_trans_chain_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q1 : Form, ∀ q2 : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, q1)) && op_bar_tilde(op_minus_minus_gt(p, q2)) && op_bar_tilde(op_minus_minus_gt(q1, op_minus_minus_gt(q2, r))) → op_bar_tilde(op_minus_minus_gt(p, r))"), t25))
}

///|
let k4lr_imp_trans_chain_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_trans_chain_2")

///|
/// `K4LR_imp_trans_chain_2`
pub fn k4lr_imp_trans_chain_2() -> @kernel.Thm {
  k4lr_imp_trans_chain_2_c.get()
}

///|
/// K4LR_imp_trans_th
fn step_28() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_axiom_addimp(), k4lr_axiom_distribimp()]))
  k4lr_imp_trans_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(q, r), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r))))"), t26))
}

///|
let k4lr_imp_trans_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_trans_th")

///|
/// `K4LR_imp_trans_th`
pub fn k4lr_imp_trans_th() -> @kernel.Thm {
  k4lr_imp_trans_th_c.get()
}

///|
/// K4LR_imp_add_concl
fn step_29() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_imp_swap(), k4lr_imp_trans_th()]))
  k4lr_imp_add_concl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(q, r), op_minus_minus_gt(p, r)))"), t27))
}

///|
let k4lr_imp_add_concl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_add_concl")

///|
/// `K4LR_imp_add_concl`
pub fn k4lr_imp_add_concl() -> @kernel.Thm {
  k4lr_imp_add_concl_c.get()
}

///|
/// K4LR_imp_trans2
fn step_30() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([k4lr_imp_add_assum(), k4lr_modusponens(), k4lr_imp_trans_th()]))
  k4lr_imp_trans2_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, ∀ s : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r))) && op_bar_tilde(op_minus_minus_gt(r, s)) → op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, s)))"), t28))
}

///|
let k4lr_imp_trans2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_trans2")

///|
/// `K4LR_imp_trans2`
pub fn k4lr_imp_trans2() -> @kernel.Thm {
  k4lr_imp_trans2_c.get()
}

///|
/// K4LR_imp_swap_th
fn step_31() -> Unit raise {
  let t29 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_axiom_distribimp(), k4lr_imp_add_concl(), k4lr_axiom_addimp()]))
  k4lr_imp_swap_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, r)), op_minus_minus_gt(q, op_minus_minus_gt(p, r))))"), t29))
}

///|
let k4lr_imp_swap_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_swap_th")

///|
/// `K4LR_imp_swap_th`
pub fn k4lr_imp_swap_th() -> @kernel.Thm {
  k4lr_imp_swap_th_c.get()
}

///|
/// K4LR_contrapos
fn step_32() -> Unit raise {
  let t30 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_iff_imp1(), k4lr_axiom_not(), k4lr_imp_add_concl(), k4lr_iff_imp2()]))
  k4lr_contrapos_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(Not(q), Not(p)))"), t30))
}

///|
let k4lr_contrapos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_contrapos")

///|
/// `K4LR_contrapos`
pub fn k4lr_contrapos() -> @kernel.Thm {
  k4lr_contrapos_c.get()
}

///|
/// K4LR_imp_truefalse_th
fn step_33() -> Unit raise {
  let t31 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_imp_trans_th(), k4lr_imp_swap_th()]))
  k4lr_imp_truefalse_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(q, False), op_minus_minus_gt(p, op_minus_minus_gt(op_minus_minus_gt(p, q), False))))"), t31))
}

///|
let k4lr_imp_truefalse_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_truefalse_th")

///|
/// `K4LR_imp_truefalse_th`
pub fn k4lr_imp_truefalse_th() -> @kernel.Thm {
  k4lr_imp_truefalse_th_c.get()
}

///|
/// K4LR_imp_insert
fn step_34() -> Unit raise {
  let t32 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_axiom_addimp()]))
  k4lr_imp_insert_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, r)) → op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r)))"), t32))
}

///|
let k4lr_imp_insert_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_insert")

///|
/// `K4LR_imp_insert`
pub fn k4lr_imp_insert() -> @kernel.Thm {
  k4lr_imp_insert_c.get()
}

///|
/// K4LR_imp_mono_th
fn step_35() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_imp_swap(), k4lr_imp_trans_th()]))
  k4lr_imp_mono_th_v1_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt((p' : Form), (p : Form)), op_minus_minus_gt(op_minus_minus_gt((q : Form), (q' : Form)), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q')))))"), t33))
}

///|
let k4lr_imp_mono_th_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_mono_th")

///|
/// `K4LR_imp_mono_th`
pub fn k4lr_imp_mono_th_v1() -> @kernel.Thm {
  k4lr_imp_mono_th_v1_c.get()
}

///|
/// K4LR_ex_falso_th
fn step_36() -> Unit raise {
  let t34 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_axiom_addimp(), k4lr_axiom_doubleneg()]))
  k4lr_ex_falso_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(False, p))"), t34))
}

///|
let k4lr_ex_falso_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_ex_falso_th")

///|
/// `K4LR_ex_falso_th`
pub fn k4lr_ex_falso_th() -> @kernel.Thm {
  k4lr_ex_falso_th_c.get()
}

///|
/// K4LR_ex_falso
fn step_37() -> Unit raise {
  let t35 = @meson.meson_tac(@list.List([k4lr_ex_falso_th(), k4lr_modusponens()]))
  k4lr_ex_falso_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(False) → op_bar_tilde(p)"), t35))
}

///|
let k4lr_ex_falso_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_ex_falso")

///|
/// `K4LR_ex_falso`
pub fn k4lr_ex_falso() -> @kernel.Thm {
  k4lr_ex_falso_c.get()
}

///|
/// K4LR_imp_contr_th
fn step_38() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([k4lr_imp_add_assum(), k4lr_ex_falso_th()]))
  k4lr_imp_contr_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, False), op_minus_minus_gt(p, q)))"), t36))
}

///|
let k4lr_imp_contr_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_contr_th")

///|
/// `K4LR_imp_contr_th`
pub fn k4lr_imp_contr_th() -> @kernel.Thm {
  k4lr_imp_contr_th_c.get()
}

///|
/// K4LR_contrad
fn step_39() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_distribimp(), k4lr_imp_refl_th(), k4lr_axiom_doubleneg()]))
  k4lr_contrad_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, False), p)) → op_bar_tilde(p)"), t37))
}

///|
let k4lr_contrad_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_contrad")

///|
/// `K4LR_contrad`
pub fn k4lr_contrad() -> @kernel.Thm {
  k4lr_contrad_c.get()
}

///|
/// K4LR_bool_cases
fn step_40() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([k4lr_contrad(), k4lr_imp_trans(), k4lr_imp_add_concl()]))
  k4lr_bool_cases_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, False), q)) → op_bar_tilde(q)"), t38))
}

///|
let k4lr_bool_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_bool_cases")

///|
/// `K4LR_bool_cases`
pub fn k4lr_bool_cases() -> @kernel.Thm {
  k4lr_bool_cases_c.get()
}

///|
/// K4LR_imp_false_rule
fn step_41() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([k4lr_imp_add_concl(), k4lr_imp_add_assum(), k4lr_ex_falso_th(), k4lr_axiom_addimp(), k4lr_imp_swap(), k4lr_imp_trans(), k4lr_axiom_doubleneg(), k4lr_imp_unduplicate()]))
  k4lr_imp_false_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(q, False), op_minus_minus_gt(p, r))) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, q), False), r))"), t39))
}

///|
let k4lr_imp_false_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_false_rule")

///|
/// `K4LR_imp_false_rule`
pub fn k4lr_imp_false_rule() -> @kernel.Thm {
  k4lr_imp_false_rule_c.get()
}

///|
/// K4LR_imp_true_rule
fn step_42() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([k4lr_imp_insert(), k4lr_imp_swap(), k4lr_modusponens(), k4lr_imp_trans_th(), k4lr_bool_cases()]))
  k4lr_imp_true_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, False), r)) && op_bar_tilde(op_minus_minus_gt(q, r)) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), r))"), t40))
}

///|
let k4lr_imp_true_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_true_rule")

///|
/// `K4LR_imp_true_rule`
pub fn k4lr_imp_true_rule() -> @kernel.Thm {
  k4lr_imp_true_rule_c.get()
}

///|
/// K4LR_truth_th
fn step_43() -> Unit raise {
  let t41 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_true(), k4lr_imp_refl_th(), k4lr_iff_imp2()]))
  k4lr_truth_th_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_tilde(True)"), t41))
}

///|
let k4lr_truth_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_truth_th")

///|
/// `K4LR_truth_th`
pub fn k4lr_truth_th() -> @kernel.Thm {
  k4lr_truth_th_c.get()
}

///|
/// K4LR_and_left_th
fn step_44() -> Unit raise {
  let t42 = @meson.meson_tac(@list.List([k4lr_imp_add_assum(), k4lr_axiom_addimp(), k4lr_imp_trans(), k4lr_imp_add_concl(), k4lr_axiom_doubleneg(), k4lr_imp_trans(), k4lr_iff_imp1(), k4lr_axiom_and()]))
  k4lr_and_left_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), p))"), t42))
}

///|
let k4lr_and_left_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_left_th")

///|
/// `K4LR_and_left_th`
pub fn k4lr_and_left_th() -> @kernel.Thm {
  k4lr_and_left_th_c.get()
}

///|
/// K4LR_and_right_th
fn step_45() -> Unit raise {
  let t43 = @meson.meson_tac(@list.List([k4lr_axiom_addimp(), k4lr_imp_trans(), k4lr_imp_add_concl(), k4lr_axiom_doubleneg(), k4lr_iff_imp1(), k4lr_axiom_and()]))
  k4lr_and_right_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), q))"), t43))
}

///|
let k4lr_and_right_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_right_th")

///|
/// `K4LR_and_right_th`
pub fn k4lr_and_right_th() -> @kernel.Thm {
  k4lr_and_right_th_c.get()
}

///|
/// K4LR_and_pair_th
fn step_46() -> Unit raise {
  let t44 = @meson.meson_tac(@list.List([k4lr_iff_imp2(), k4lr_axiom_and(), k4lr_imp_swap_th(), k4lr_imp_add_assum(), k4lr_imp_trans2(), k4lr_modusponens(), k4lr_imp_swap(), k4lr_imp_refl_th()]))
  k4lr_and_pair_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, op_amp_amp(p, q))))"), t44))
}

///|
let k4lr_and_pair_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_pair_th")

///|
/// `K4LR_and_pair_th`
pub fn k4lr_and_pair_th() -> @kernel.Thm {
  k4lr_and_pair_th_c.get()
}

///|
/// K4LR_and
fn step_47() -> Unit raise {
  let t45 = @meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_and_pair_th(), k4lr_modusponens()]))
  k4lr_and_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_amp_amp(p, q)) == (op_bar_tilde(p) && op_bar_tilde(q))"), t45))
}

///|
let k4lr_and_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and")

///|
/// `K4LR_and`
pub fn k4lr_and() -> @kernel.Thm {
  k4lr_and_c.get()
}

///|
/// K4LR_and_elim
fn step_48() -> Unit raise {
  let t46 = @meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_imp_trans()]))
  k4lr_and_elim_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(r, op_amp_amp(p, q))) → op_bar_tilde(op_minus_minus_gt(r, q)) && op_bar_tilde(op_minus_minus_gt(r, p))"), t46))
}

///|
let k4lr_and_elim_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_elim")

///|
/// `K4LR_and_elim`
pub fn k4lr_and_elim() -> @kernel.Thm {
  k4lr_and_elim_c.get()
}

///|
/// K4LR_shunt
fn step_49() -> Unit raise {
  let t47 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_imp_add_assum(), k4lr_and_pair_th()]))
  k4lr_shunt_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), r)) → op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r)))"), t47))
}

///|
let k4lr_shunt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_shunt")

///|
/// `K4LR_shunt`
pub fn k4lr_shunt() -> @kernel.Thm {
  k4lr_shunt_c.get()
}

///|
/// K4LR_ante_conj
fn step_50() -> Unit raise {
  let t48 = @meson.meson_tac(@list.List([k4lr_imp_trans_chain_2(), k4lr_and_left_th(), k4lr_and_right_th()]))
  k4lr_ante_conj_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r))) → op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), r))"), t48))
}

///|
let k4lr_ante_conj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_ante_conj")

///|
/// `K4LR_ante_conj`
pub fn k4lr_ante_conj() -> @kernel.Thm {
  k4lr_ante_conj_c.get()
}

///|
/// K4LR_modusponens_th
fn step_51() -> Unit raise {
  let t49 = @meson.meson_tac(@list.List([k4lr_imp_refl_th(), k4lr_ante_conj()]))
  k4lr_modusponens_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(op_minus_minus_gt(p, q), p), q))"), t49))
}

///|
let k4lr_modusponens_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_modusponens_th")

///|
/// `K4LR_modusponens_th`
pub fn k4lr_modusponens_th() -> @kernel.Thm {
  k4lr_modusponens_th_c.get()
}

///|
/// K4LR_not_not_false_th
fn step_52() -> Unit raise {
  let t50 = @meson.meson_tac(@list.List([k4lr_imp_antisym(), k4lr_axiom_doubleneg(), k4lr_imp_swap(), k4lr_imp_refl_th()]))
  k4lr_not_not_false_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, False), False), p))"), t50))
}

///|
let k4lr_not_not_false_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_not_not_false_th")

///|
/// `K4LR_not_not_false_th`
pub fn k4lr_not_not_false_th() -> @kernel.Thm {
  k4lr_not_not_false_th_c.get()
}

///|
/// K4LR_iff_sym
fn step_53() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([k4lr_iff_imp1(), k4lr_iff_imp2(), k4lr_imp_antisym()]))
  k4lr_iff_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) == op_bar_tilde(op_lt_minus_gt(q, p))"), t51))
}

///|
let k4lr_iff_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_sym")

///|
/// `K4LR_iff_sym`
pub fn k4lr_iff_sym() -> @kernel.Thm {
  k4lr_iff_sym_c.get()
}

///|
/// K4LR_iff_trans
fn step_54() -> Unit raise {
  let t52 = @meson.meson_tac(@list.List([k4lr_iff_imp1(), k4lr_iff_imp2(), k4lr_imp_trans(), k4lr_imp_antisym()]))
  k4lr_iff_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_lt_minus_gt(p, q)) && op_bar_tilde(op_lt_minus_gt(q, r)) → op_bar_tilde(op_lt_minus_gt(p, r))"), t52))
}

///|
let k4lr_iff_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_trans")

///|
/// `K4LR_iff_trans`
pub fn k4lr_iff_trans() -> @kernel.Thm {
  k4lr_iff_trans_c.get()
}

///|
/// K4LR_not_not_th
fn step_55() -> Unit raise {
  let t53 = @meson.meson_tac(@list.List([k4lr_iff_trans(), k4lr_not_not_false_th(), k4lr_axiom_not(), k4lr_imp_antisym(), k4lr_imp_add_concl(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
  k4lr_not_not_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(Not(Not(p)), p))"), t53))
}

///|
let k4lr_not_not_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_not_not_th")

///|
/// `K4LR_not_not_th`
pub fn k4lr_not_not_th() -> @kernel.Thm {
  k4lr_not_not_th_c.get()
}

///|
/// K4LR_contrapos_eq
fn step_56() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([k4lr_contrapos(), k4lr_not_not_th(), k4lr_iff_imp1(), k4lr_iff_imp2(), k4lr_imp_trans()]))
  k4lr_contrapos_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(Not(p), Not(q))) == op_bar_tilde(op_minus_minus_gt(q, p))"), t54))
}

///|
let k4lr_contrapos_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_contrapos_eq")

///|
/// `K4LR_contrapos_eq`
pub fn k4lr_contrapos_eq() -> @kernel.Thm {
  k4lr_contrapos_eq_c.get()
}

///|
/// K4LR_or_left_th
fn step_57() -> Unit raise {
  let t55 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_not_not_th(), k4lr_iff_imp2(), k4lr_and_right_th(), k4lr_contrapos(), k4lr_axiom_or()]))
  k4lr_or_left_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(q, op_bar_bar(p, q)))"), t55))
}

///|
let k4lr_or_left_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_left_th")

///|
/// `K4LR_or_left_th`
pub fn k4lr_or_left_th() -> @kernel.Thm {
  k4lr_or_left_th_c.get()
}

///|
/// K4LR_or_right_th
fn step_58() -> Unit raise {
  let t56 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_not_not_th(), k4lr_iff_imp2(), k4lr_and_left_th(), k4lr_contrapos(), k4lr_axiom_or()]))
  k4lr_or_right_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, op_bar_bar(p, q)))"), t56))
}

///|
let k4lr_or_right_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_right_th")

///|
/// `K4LR_or_right_th`
pub fn k4lr_or_right_th() -> @kernel.Thm {
  k4lr_or_right_th_c.get()
}

///|
/// K4LR_ante_disj
fn step_59() -> Unit raise {
  let t58 = @meson.meson_tac(@list.List([k4lr_imp_trans(), k4lr_imp_trans_chain_2(), k4lr_and_pair_th(), k4lr_contrapos_eq(), k4lr_not_not_th(), k4lr_axiom_or(), k4lr_iff_imp1(), k4lr_iff_imp2(), k4lr_imp_trans()]))
  let t57 = @simp.once_rewrite_tac(@list.List([@equal.gsym(k4lr_contrapos_eq())]))
  let t59 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t57), t58)
  k4lr_ante_disj_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, r)) && op_bar_tilde(op_minus_minus_gt(q, r)) → op_bar_tilde(op_minus_minus_gt(op_bar_bar(p, q), r))"), t59))
}

///|
let k4lr_ante_disj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_ante_disj")

///|
/// `K4LR_ante_disj`
pub fn k4lr_ante_disj() -> @kernel.Thm {
  k4lr_ante_disj_c.get()
}

///|
/// K4LR_iff_def_th
fn step_60() -> Unit raise {
  let t60 = @meson.meson_tac(@list.List([k4lr_imp_antisym(), k4lr_imp_trans_chain_2(), k4lr_axiom_iffimp1(), k4lr_axiom_iffimp2(), k4lr_and_pair_th(), k4lr_axiom_impiff(), k4lr_imp_trans_chain_2(), k4lr_and_left_th(), k4lr_and_right_th()]))
  k4lr_iff_def_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_lt_minus_gt(p, q), op_amp_amp(op_minus_minus_gt(p, q), op_minus_minus_gt(q, p))))"), t60))
}

///|
let k4lr_iff_def_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_def_th")

///|
/// `K4LR_iff_def_th`
pub fn k4lr_iff_def_th() -> @kernel.Thm {
  k4lr_iff_def_th_c.get()
}

///|
/// K4LR_iff_refl_th
fn step_61() -> Unit raise {
  let t61 = @meson.meson_tac(@list.List([k4lr_imp_antisym(), k4lr_imp_refl_th()]))
  k4lr_iff_refl_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(p, p))"), t61))
}

///|
let k4lr_iff_refl_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_refl_th")

///|
/// `K4LR_iff_refl_th`
pub fn k4lr_iff_refl_th() -> @kernel.Thm {
  k4lr_iff_refl_th_c.get()
}

///|
/// K4LR_imp_box
fn step_62() -> Unit raise {
  let t62 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_necessitation(), k4lr_axiom_boximp()]))
  k4lr_imp_box_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(Box(p), Box(q)))"), t62))
}

///|
let k4lr_imp_box_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_box")

///|
/// `K4LR_imp_box`
pub fn k4lr_imp_box() -> @kernel.Thm {
  k4lr_imp_box_c.get()
}

///|
/// K4LR_box_moduspones
fn step_63() -> Unit raise {
  let t63 = @meson.meson_tac(@list.List([k4lr_imp_box(), k4lr_modusponens()]))
  k4lr_box_moduspones_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(Box(p)) → op_bar_tilde(Box(q))"), t63))
}

///|
let k4lr_box_moduspones_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_box_moduspones")

///|
/// `K4LR_box_moduspones`
pub fn k4lr_box_moduspones() -> @kernel.Thm {
  k4lr_box_moduspones_c.get()
}

///|
/// K4LR_box_and
fn step_64() -> Unit raise {
  let t64 = @meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_imp_box(), k4lr_box_moduspones(), k4lr_and()]))
  k4lr_box_and_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(Box(op_amp_amp(p, q))) → op_bar_tilde(op_amp_amp(Box(p), Box(q)))"), t64))
}

///|
let k4lr_box_and_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_box_and")

///|
/// `K4LR_box_and`
pub fn k4lr_box_and() -> @kernel.Thm {
  k4lr_box_and_c.get()
}

///|
/// K4LR_box_and_inv
fn step_65() -> Unit raise {
  let t65 = @meson.meson_tac(@list.List([k4lr_and_pair_th(), k4lr_imp_box(), k4lr_axiom_boximp(), k4lr_imp_trans(), k4lr_ante_conj(), k4lr_modusponens()]))
  k4lr_box_and_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_amp_amp(Box(p), Box(q))) → op_bar_tilde(Box(op_amp_amp(p, q)))"), t65))
}

///|
let k4lr_box_and_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_box_and_inv")

///|
/// `K4LR_box_and_inv`
pub fn k4lr_box_and_inv() -> @kernel.Thm {
  k4lr_box_and_inv_c.get()
}

///|
/// K4LR_and_comm
fn step_66() -> Unit raise {
  let t66 = @meson.meson_tac(@list.List([k4lr_and()]))
  k4lr_and_comm_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_amp_amp(p, q)) == op_bar_tilde(op_amp_amp(q, p))"), t66))
}

///|
let k4lr_and_comm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_comm")

///|
/// `K4LR_and_comm`
pub fn k4lr_and_comm() -> @kernel.Thm {
  k4lr_and_comm_c.get()
}

///|
/// K4LR_and_assoc
fn step_67() -> Unit raise {
  let t67 = @meson.meson_tac(@list.List([k4lr_and()]))
  k4lr_and_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_amp_amp(op_amp_amp(p, q), r)) == op_bar_tilde(op_amp_amp(p, op_amp_amp(q, r)))"), t67))
}

///|
let k4lr_and_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_assoc")

///|
/// `K4LR_and_assoc`
pub fn k4lr_and_assoc() -> @kernel.Thm {
  k4lr_and_assoc_c.get()
}

///|
/// K4LR_disj_imp
fn step_68() -> Unit raise {
  let t68 = @meson.meson_tac(@list.List([k4lr_ante_disj(), k4lr_or_right_th(), k4lr_or_left_th(), k4lr_imp_trans()]))
  k4lr_disj_imp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_bar_bar(p, q), r)) == (op_bar_tilde(op_minus_minus_gt(p, r)) && op_bar_tilde(op_minus_minus_gt(q, r)))"), t68))
}

///|
let k4lr_disj_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_disj_imp")

///|
/// `K4LR_disj_imp`
pub fn k4lr_disj_imp() -> @kernel.Thm {
  k4lr_disj_imp_c.get()
}

///|
/// K4LR_or_elim
fn step_69() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([k4lr_disj_imp(), k4lr_modusponens()]))
  k4lr_or_elim_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_bar_bar(p, q)) && op_bar_tilde(op_minus_minus_gt(p, r)) && op_bar_tilde(op_minus_minus_gt(q, r)) → op_bar_tilde(r)"), t69))
}

///|
let k4lr_or_elim_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_elim")

///|
/// `K4LR_or_elim`
pub fn k4lr_or_elim() -> @kernel.Thm {
  k4lr_or_elim_c.get()
}

///|
/// K4LR_or_comm
fn step_70() -> Unit raise {
  let t70 = @meson.meson_tac(@list.List([k4lr_or_right_th(), k4lr_or_left_th(), k4lr_modusponens(), k4lr_disj_imp()]))
  k4lr_or_comm_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_bar_bar(p, q)) == op_bar_tilde(op_bar_bar(q, p))"), t70))
}

///|
let k4lr_or_comm_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_comm")

///|
/// `K4LR_or_comm`
pub fn k4lr_or_comm() -> @kernel.Thm {
  k4lr_or_comm_c.get()
}

///|
/// K4LR_or_assoc
fn step_71() -> Unit raise {
  let t71 = @meson.meson_tac(@list.List([k4lr_or_right_th(), k4lr_or_left_th(), k4lr_modusponens(), k4lr_disj_imp()]))
  k4lr_or_assoc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_bar_bar(op_bar_bar(p, q), r)) == op_bar_tilde(op_bar_bar(p, op_bar_bar(q, r)))"), t71))
}

///|
let k4lr_or_assoc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_assoc")

///|
/// `K4LR_or_assoc`
pub fn k4lr_or_assoc() -> @kernel.Thm {
  k4lr_or_assoc_c.get()
}

///|
/// K4LR_or_intror
fn step_72() -> Unit raise {
  let t72 = @meson.meson_tac(@list.List([k4lr_or_left_th(), k4lr_modusponens()]))
  k4lr_or_intror_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(q) → op_bar_tilde(op_bar_bar(p, q))"), t72))
}

///|
let k4lr_or_intror_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_intror")

///|
/// `K4LR_or_intror`
pub fn k4lr_or_intror() -> @kernel.Thm {
  k4lr_or_intror_c.get()
}

///|
/// K4LR_or_introl
fn step_73() -> Unit raise {
  let t73 = @meson.meson_tac(@list.List([k4lr_or_right_th(), k4lr_modusponens()]))
  k4lr_or_introl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(p) → op_bar_tilde(op_bar_bar(p, q))"), t73))
}

///|
let k4lr_or_introl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_introl")

///|
/// `K4LR_or_introl`
pub fn k4lr_or_introl() -> @kernel.Thm {
  k4lr_or_introl_c.get()
}

///|
/// K4LR_or_transl
fn step_74() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([k4lr_or_right_th(), k4lr_imp_trans()]))
  k4lr_or_transl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(p, op_bar_bar(q, r)))"), t74))
}

///|
let k4lr_or_transl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_transl")

///|
/// `K4LR_or_transl`
pub fn k4lr_or_transl() -> @kernel.Thm {
  k4lr_or_transl_c.get()
}

///|
/// K4LR_or_transr
fn step_75() -> Unit raise {
  let t75 = @meson.meson_tac(@list.List([k4lr_or_left_th(), k4lr_imp_trans()]))
  k4lr_or_transr_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, r)) → op_bar_tilde(op_minus_minus_gt(p, op_bar_bar(q, r)))"), t75))
}

///|
let k4lr_or_transr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_transr")

///|
/// `K4LR_or_transr`
pub fn k4lr_or_transr() -> @kernel.Thm {
  k4lr_or_transr_c.get()
}

///|
/// K4LR_frege
fn step_76() -> Unit raise {
  let t76 = @meson.meson_tac(@list.List([k4lr_axiom_distribimp(), k4lr_modusponens(), k4lr_shunt(), k4lr_ante_conj()]))
  k4lr_frege_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r))) && op_bar_tilde(op_minus_minus_gt(p, q)) → op_bar_tilde(op_minus_minus_gt(p, r))"), t76))
}

///|
let k4lr_frege_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_frege")

///|
/// `K4LR_frege`
pub fn k4lr_frege() -> @kernel.Thm {
  k4lr_frege_c.get()
}

///|
/// K4LR_and_intro
fn step_77() -> Unit raise {
  let t77 = @meson.meson_tac(@list.List([k4lr_and_pair_th(), k4lr_imp_trans_chain_2()]))
  k4lr_and_intro_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(op_minus_minus_gt(p, r)) → op_bar_tilde(op_minus_minus_gt(p, op_amp_amp(q, r)))"), t77))
}

///|
let k4lr_and_intro_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_intro")

///|
/// `K4LR_and_intro`
pub fn k4lr_and_intro() -> @kernel.Thm {
  k4lr_and_intro_c.get()
}

///|
/// K4LR_not_def
fn step_78() -> Unit raise {
  let t78 = @meson.meson_tac(@list.List([k4lr_axiom_not(), k4lr_modusponens(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
  k4lr_not_def_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(Not(p)) == op_bar_tilde(op_minus_minus_gt(p, False))"), t78))
}

///|
let k4lr_not_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_not_def")

///|
/// `K4LR_not_def`
pub fn k4lr_not_def() -> @kernel.Thm {
  k4lr_not_def_c.get()
}

///|
/// K4LR_NC
fn step_79() -> Unit raise {
  let t79 = @meson.meson_tac(@list.List([k4lr_not_def(), k4lr_modusponens(), k4lr_and(), k4lr_ex_falso()]))
  k4lr_nc_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_amp_amp(p, Not(p))) == op_bar_tilde(False)"), t79))
}

///|
let k4lr_nc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_NC")

///|
/// `K4LR_NC`
pub fn k4lr_nc() -> @kernel.Thm {
  k4lr_nc_c.get()
}

///|
/// K4LR_nc_th
fn step_80() -> Unit raise {
  let t80 = @meson.meson_tac(@list.List([k4lr_ante_conj(), k4lr_imp_swap(), k4lr_axiom_not(), k4lr_axiom_iffimp1(), k4lr_modusponens()]))
  k4lr_nc_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, Not(p)), False))"), t80))
}

///|
let k4lr_nc_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_nc_th")

///|
/// `K4LR_nc_th`
pub fn k4lr_nc_th() -> @kernel.Thm {
  k4lr_nc_th_c.get()
}

///|
/// K4LR_imp_clauses
fn step_81() -> Unit raise {
  let t81 = @meson.meson_tac(@list.List([k4lr_add_assum()]))
  let t82 = @list.List([@meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_truth_th()])), t81])
  let t83 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([k4lr_truth_th(), k4lr_add_assum(), k4lr_not_def(), k4lr_ex_falso_th()])), @tactics.gen_tac), @tactics.eq_tac), t82)
  k4lr_imp_clauses_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Form, op_bar_tilde(op_minus_minus_gt(p, True))) && (∀ p : Form, op_bar_tilde(op_minus_minus_gt(p, False)) == op_bar_tilde(Not(p))) && (∀ p : Form, op_bar_tilde(op_minus_minus_gt(True, p)) == op_bar_tilde(p)) && (∀ p : Form, op_bar_tilde(op_minus_minus_gt(False, p)))"), t83))
}

///|
let k4lr_imp_clauses_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_clauses")

///|
/// `K4LR_imp_clauses`
pub fn k4lr_imp_clauses() -> @kernel.Thm {
  k4lr_imp_clauses_c.get()
}

///|
/// K4LR_and_left_true_th
fn step_82() -> Unit raise {
  let t86 = @simp.rewrite_tac(@list.List([k4lr_imp_refl_th(), k4lr_imp_clauses()]))
  let t85 = @tactics.match_mp_tac(k4lr_and_intro())
  let t84 = @list.List([@tactics.match_accept_tac(k4lr_and_right_th()), @tactics.all_tac])
  let t87 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(k4lr_imp_antisym())), @tactics.conj_tac), t84), t85), t86)
  k4lr_and_left_true_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(True, p), p))"), t87))
}

///|
let k4lr_and_left_true_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_left_true_th")

///|
/// `K4LR_and_left_true_th`
pub fn k4lr_and_left_true_th() -> @kernel.Thm {
  k4lr_and_left_true_th_c.get()
}

///|
/// K4LR_or_and_distr
fn step_83() -> Unit raise {
  let t98 = @simp.asm_simp_tac(@list.List([k4lr_add_assum()]))
  let t97 = @simp.rewrite_tac(@list.List([k4lr_imp_refl_th()]))
  let t96 = @tactics.match_mp_tac(k4lr_and_intro())
  let t99 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_or_transr()), t96), t97), t98)
  let t95 = @simp.asm_simp_tac(@list.List([k4lr_add_assum()]))
  let t94 = @simp.rewrite_tac(@list.List([k4lr_imp_refl_th()]))
  let t93 = @tactics.match_mp_tac(k4lr_and_intro())
  let t100 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_or_transl()), t93), t94), t95), t99])
  let t92 = @simp.asm_rewrite_tac(@list.List([]))
  let t91 = @tactics.exists_tac(@term_syntax.parse_term("(q : Form)"))
  let t90 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form)"))
  let t89 = @tactics.match_mp_tac(k4lr_or_elim())
  let t88 = @simp.once_rewrite_tac(@list.List([k4lr_and()]))
  let t101 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t88), @tactics.strip_tac), t89), t90), t91), t92), @tactics.conj_tac), t100)
  k4lr_or_and_distr_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_amp_amp(op_bar_bar(p, q), r)) → op_bar_tilde(op_bar_bar(op_amp_amp(p, r), op_amp_amp(q, r)))"), t101))
}

///|
let k4lr_or_and_distr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_and_distr")

///|
/// `K4LR_or_and_distr`
pub fn k4lr_or_and_distr() -> @kernel.Thm {
  k4lr_or_and_distr_c.get()
}

///|
/// K4LR_and_or_distr
fn step_84() -> Unit raise {
  let t111 = @simp.asm_rewrite_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th()]))
  let t110 = @tactics.match_mp_tac(k4lr_or_transl())
  let t109 = @simp.asm_rewrite_tac(@list.List([k4lr_or_left_th()]))
  let t107 = @term_syntax.parse_term("(r : Form)")
  let t108 = @tactics.map_every(fn(x104 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s105 = @tactics.exists_tac(x104)
    fn(x106 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s105(x106)
    }
  }, @list.List([@term_syntax.parse_term("op_amp_amp((p : Form), (q : Form))"), t107]))
  let t103 = @tactics.match_mp_tac(k4lr_or_elim())
  let t102 = @simp.once_rewrite_tac(@list.List([k4lr_and()]))
  let t112 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t102), @tactics.disch_tac), @tactics.conj_tac), t103), t108), t109), t110), t111)
  k4lr_and_or_distr_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_bar_bar(op_amp_amp(p, q), r)) → op_bar_tilde(op_amp_amp(op_bar_bar(p, r), op_bar_bar(q, r)))"), t112))
}

///|
let k4lr_and_or_distr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_or_distr")

///|
/// `K4LR_and_or_distr`
pub fn k4lr_and_or_distr() -> @kernel.Thm {
  k4lr_and_or_distr_c.get()
}

///|
/// K4LR_or_and_distr_inv
fn step_85() -> Unit raise {
  let t125 = @tactics.match_accept_tac(k4lr_and_left_th())
  let t126 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_or_transr()), t125)
  let t124 = @tactics.match_accept_tac(k4lr_and_left_th())
  let t127 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_or_transl()), t124), t126])
  let t123 = @simp.rewrite_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th()]))
  let t122 = @tactics.match_mp_tac(k4lr_and_intro())
  let t121 = @tactics.pop_assum(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t119 = @simp.asm_rewrite_tac(@list.List([]))
  let t117 = @term_syntax.parse_term("op_amp_amp((q : Form), (r : Form))")
  let t118 = @tactics.map_every(fn(x114 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s115 = @tactics.exists_tac(x114)
    fn(x116 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s115(x116)
    }
  }, @list.List([@term_syntax.parse_term("op_amp_amp((p : Form), (r : Form))"), t117]))
  let t113 = @tactics.match_mp_tac(k4lr_or_elim())
  let t128 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.disch_tac), t113), t118), t119), t121), @tactics.conj_tac), t122), @tactics.conj_tac), t123), t127)
  k4lr_or_and_distr_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_bar_bar(op_amp_amp(p, r), op_amp_amp(q, r))) → op_bar_tilde(op_amp_amp(op_bar_bar(p, q), r))"), t128))
}

///|
let k4lr_or_and_distr_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_and_distr_inv")

///|
/// `K4LR_or_and_distr_inv`
pub fn k4lr_or_and_distr_inv() -> @kernel.Thm {
  k4lr_or_and_distr_inv_c.get()
}

///|
/// K4LR_or_and_distr_equiv
fn step_86() -> Unit raise {
  let t129 = @meson.meson_tac(@list.List([k4lr_or_and_distr(), k4lr_or_and_distr_inv()]))
  k4lr_or_and_distr_equiv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_amp_amp(op_bar_bar(p, q), r)) == op_bar_tilde(op_bar_bar(op_amp_amp(p, r), op_amp_amp(q, r)))"), t129))
}

///|
let k4lr_or_and_distr_equiv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_and_distr_equiv")

///|
/// `K4LR_or_and_distr_equiv`
pub fn k4lr_or_and_distr_equiv() -> @kernel.Thm {
  k4lr_or_and_distr_equiv_c.get()
}

///|
/// K4LR_and_or_distr_inv_prelim
fn step_87() -> Unit raise {
  let t140 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t139 = @tactics.match_mp_tac(k4lr_imp_insert())
  let t137 = @tactics.match_accept_tac(k4lr_or_right_th())
  let t138 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_shunt()), t137), @tactics.all_tac])
  let t136 = @tactics.remove_then("pr", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t134 = @simp.asm_rewrite_tac(@list.List([]))
  let t132 = @term_syntax.parse_term("(r : Form)")
  let t133 = @tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Form)"), t132]), k4lr_or_elim()))
  let t131 = @theorems.intro_tac("pr qr")
  let t130 = @simp.rewrite_tac(@list.List([k4lr_and()]))
  let t141 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t130), t131), t133), t134), t136), @tactics.conj_tac), t138), t139), t140)
  k4lr_and_or_distr_inv_prelim_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_amp_amp(op_bar_bar(p, r), op_bar_bar(q, r))) → op_bar_tilde(op_minus_minus_gt(q, op_bar_bar(op_amp_amp(p, q), r)))"), t141))
}

///|
let k4lr_and_or_distr_inv_prelim_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_or_distr_inv_prelim")

///|
/// `K4LR_and_or_distr_inv_prelim`
pub fn k4lr_and_or_distr_inv_prelim() -> @kernel.Thm {
  k4lr_and_or_distr_inv_prelim_c.get()
}

///|
/// K4LR_and_or_distr_inv
fn step_88() -> Unit raise {
  let t157 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t158 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_insert()), t157)
  let t156 = @tactics.match_accept_tac(k4lr_or_right_th())
  let t155 = @tactics.match_mp_tac(k4lr_shunt())
  let t159 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_swap()), t155), t156), t158])
  let t154 = @tactics.remove_then("qr", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t152 = @simp.asm_rewrite_tac(@list.List([]))
  let t150 = @term_syntax.parse_term("(r : Form)")
  let t151 = @tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(q : Form)"), t150]), k4lr_or_elim()))
  let t149 = @simp.rewrite_tac(@list.List([k4lr_or_left_th()]))
  let t148 = @tactics.remove_then("pr", fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t146 = @simp.asm_rewrite_tac(@list.List([]))
  let t144 = @term_syntax.parse_term("(r : Form)")
  let t145 = @tactics.match_mp_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : Form)"), t144]), k4lr_or_elim()))
  let t143 = @theorems.intro_tac("pr qr")
  let t142 = @simp.rewrite_tac(@list.List([k4lr_and()]))
  let t160 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t142), t143), t145), t146), t148), t149), t151), t152), t154), @tactics.conj_tac), t159)
  k4lr_and_or_distr_inv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_amp_amp(op_bar_bar(p, r), op_bar_bar(q, r))) → op_bar_tilde(op_bar_bar(op_amp_amp(p, q), r))"), t160))
}

///|
let k4lr_and_or_distr_inv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_or_distr_inv")

///|
/// `K4LR_and_or_distr_inv`
pub fn k4lr_and_or_distr_inv() -> @kernel.Thm {
  k4lr_and_or_distr_inv_c.get()
}

///|
/// K4LR_and_or_distr_equiv
fn step_89() -> Unit raise {
  let t161 = @meson.meson_tac(@list.List([k4lr_and_or_distr(), k4lr_and_or_distr_inv()]))
  k4lr_and_or_distr_equiv_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_bar_bar(op_amp_amp(p, q), r)) == op_bar_tilde(op_amp_amp(op_bar_bar(p, r), op_bar_bar(q, r)))"), t161))
}

///|
let k4lr_and_or_distr_equiv_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_or_distr_equiv")

///|
/// `K4LR_and_or_distr_equiv`
pub fn k4lr_and_or_distr_equiv() -> @kernel.Thm {
  k4lr_and_or_distr_equiv_c.get()
}

///|
/// K4LR_DOUBLENEG_CL
fn step_90() -> Unit raise {
  let t162 = @meson.meson_tac(@list.List([k4lr_not_not_th(), k4lr_modusponens(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
  k4lr_doubleneg_cl_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(Not(Not(p))) → op_bar_tilde(p)"), t162))
}

///|
let k4lr_doubleneg_cl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_DOUBLENEG_CL")

///|
/// `K4LR_DOUBLENEG_CL`
pub fn k4lr_doubleneg_cl() -> @kernel.Thm {
  k4lr_doubleneg_cl_c.get()
}

///|
/// K4LR_DOUBLENEG
fn step_91() -> Unit raise {
  let t163 = @meson.meson_tac(@list.List([k4lr_not_not_th(), k4lr_modusponens(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
  k4lr_doubleneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(p) → op_bar_tilde(Not(Not(p)))"), t163))
}

///|
let k4lr_doubleneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_DOUBLENEG")

///|
/// `K4LR_DOUBLENEG`
pub fn k4lr_doubleneg() -> @kernel.Thm {
  k4lr_doubleneg_c.get()
}

///|
/// K4LR_and_eq_or
fn step_92() -> Unit raise {
  let t164 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_axiom_or(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
  k4lr_and_eq_or_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_bar_bar(p, q)) == op_bar_tilde(Not(op_amp_amp(Not(p), Not(q))))"), t164))
}

///|
let k4lr_and_eq_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_eq_or")

///|
/// `K4LR_and_eq_or`
pub fn k4lr_and_eq_or() -> @kernel.Thm {
  k4lr_and_eq_or_c.get()
}

///|
/// K4LR_tnd_th
fn step_93() -> Unit raise {
  let t166 = @meson.meson_tac(@list.List([k4lr_nc_th()]))
  let t165 = @simp.rewrite_tac(@list.List([k4lr_not_def()]))
  let t167 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([k4lr_and_eq_or()]))), t165), t166)
  k4lr_tnd_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_bar_bar(p, Not(p)))"), t167))
}

///|
let k4lr_tnd_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_tnd_th")

///|
/// `K4LR_tnd_th`
pub fn k4lr_tnd_th() -> @kernel.Thm {
  k4lr_tnd_th_c.get()
}

///|
/// K4LR_iff_mp
fn step_94() -> Unit raise {
  let t168 = @meson.meson_tac(@list.List([k4lr_iff_imp1(), k4lr_modusponens()]))
  k4lr_iff_mp_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) && op_bar_tilde(p) → op_bar_tilde(q)"), t168))
}

///|
let k4lr_iff_mp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_mp")

///|
/// `K4LR_iff_mp`
pub fn k4lr_iff_mp() -> @kernel.Thm {
  k4lr_iff_mp_c.get()
}

///|
/// K4LR_and_subst
fn step_95() -> Unit raise {
  let t170 = @meson.asm_meson_tac(@list.List([k4lr_iff_mp(), k4lr_iff_sym()]))
  let t169 = @simp.rewrite_tac(@list.List([k4lr_and()]))
  let t171 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t169), t170)
  k4lr_and_subst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_amp_amp(p, q)) == op_bar_tilde(op_amp_amp(p', q'))"), t171))
}

///|
let k4lr_and_subst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_subst")

///|
/// `K4LR_and_subst`
pub fn k4lr_and_subst() -> @kernel.Thm {
  k4lr_and_subst_c.get()
}

///|
/// K4LR_imp_mono_th
fn step_96() -> Unit raise {
  let t173 = @tactics.match_accept_tac(k4lr_imp_mono_th_v1())
  let t172 = @tactics.match_mp_tac(k4lr_ante_conj())
  let t174 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t172), t173)
  k4lr_imp_mono_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(op_minus_minus_gt(p', p), op_minus_minus_gt(q, q')), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q'))))"), t174))
}

///|
let k4lr_imp_mono_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_mono_th")

///|
/// `K4LR_imp_mono_th`
pub fn k4lr_imp_mono_th() -> @kernel.Thm {
  k4lr_imp_mono_th_c.get()
}

///|
/// K4LR_imp_mono
fn step_97() -> Unit raise {
  let t175 = @meson.meson_tac(@list.List([k4lr_modusponens(), k4lr_imp_mono_th()]))
  let t176 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(k4lr_and())])), t175)
  k4lr_imp_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_minus_minus_gt(p', p)) && op_bar_tilde(op_minus_minus_gt(q, q')) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q')))"), t176))
}

///|
let k4lr_imp_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_mono")

///|
/// `K4LR_imp_mono`
pub fn k4lr_imp_mono() -> @kernel.Thm {
  k4lr_imp_mono_c.get()
}

///|
/// K4LR_iff
fn step_98() -> Unit raise {
  let t177 = @meson.meson_tac(@list.List([k4lr_iff_imp1(), k4lr_iff_imp2(), k4lr_modusponens()]))
  k4lr_iff_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) → op_bar_tilde(p) == op_bar_tilde(q)"), t177))
}

///|
let k4lr_iff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff")

///|
/// `K4LR_iff`
pub fn k4lr_iff() -> @kernel.Thm {
  k4lr_iff_c.get()
}

///|
/// K4LR_iff_def
fn step_99() -> Unit raise {
  let t178 = @tactics.match_accept_tac(k4lr_imp_antisym())
  let t179 = @list.List([@meson.meson_tac(@list.List([k4lr_iff_imp1(), k4lr_iff_imp2()])), t178])
  let t180 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t179)
  k4lr_iff_def_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) == (op_bar_tilde(op_minus_minus_gt(p, q)) && op_bar_tilde(op_minus_minus_gt(q, p)))"), t180))
}

///|
let k4lr_iff_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_def")

///|
/// `K4LR_iff_def`
pub fn k4lr_iff_def() -> @kernel.Thm {
  k4lr_iff_def_c.get()
}

///|
/// K4LR_not_subst
fn step_100() -> Unit raise {
  let t181 = @meson.meson_tac(@list.List([k4lr_iff_def(), k4lr_iff_imp2(), k4lr_contrapos()]))
  k4lr_not_subst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(p, q)) → op_bar_tilde(op_lt_minus_gt(Not(p), Not(q)))"), t181))
}

///|
let k4lr_not_subst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_not_subst")

///|
/// `K4LR_not_subst`
pub fn k4lr_not_subst() -> @kernel.Thm {
  k4lr_not_subst_c.get()
}

///|
/// K4LR_and_rigth_true_th
fn step_101() -> Unit raise {
  let t186 = @tactics.match_accept_tac(k4lr_truth_th())
  let t185 = @tactics.match_mp_tac(k4lr_add_assum())
  let t184 = @simp.rewrite_tac(@list.List([k4lr_imp_refl_th()]))
  let t183 = @tactics.match_mp_tac(k4lr_and_intro())
  let t182 = @list.List([@tactics.match_accept_tac(k4lr_and_left_th()), @tactics.all_tac])
  let t187 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([k4lr_iff_def()]))), @tactics.conj_tac), t182), t183), t184), t185), t186)
  k4lr_and_rigth_true_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(p, True), p))"), t187))
}

///|
let k4lr_and_rigth_true_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_rigth_true_th")

///|
/// `K4LR_and_rigth_true_th`
pub fn k4lr_and_rigth_true_th() -> @kernel.Thm {
  k4lr_and_rigth_true_th_c.get()
}

///|
/// K4LR_and_comm_th
fn step_102() -> Unit raise {
  let t190 = @meson.meson_tac(@list.List([k4lr_and_intro(), k4lr_and_left_th(), k4lr_and_right_th()]))
  let t191 = @tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), op_amp_amp(q, p)))"), fn(x188 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x188
    @meson.meson_tac(@list.List([th, k4lr_iff_def()]))
  }), t190)
  k4lr_and_comm_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(p, q), op_amp_amp(q, p)))"), t191))
}

///|
let k4lr_and_comm_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_comm_th")

///|
/// `K4LR_and_comm_th`
pub fn k4lr_and_comm_th() -> @kernel.Thm {
  k4lr_and_comm_th_c.get()
}

///|
/// K4LR_and_assoc_th
fn step_103() -> Unit raise {
  let t194 = @meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_imp_trans(), k4lr_and_intro()]))
  let t193 = @tactics.match_mp_tac(k4lr_and_intro())
  let t192 = @tactics.match_mp_tac(k4lr_imp_antisym())
  let t195 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t192), @tactics.conj_tac), t193), t194)
  k4lr_and_assoc_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(op_amp_amp(p, q), r), op_amp_amp(p, op_amp_amp(q, r))))"), t195))
}

///|
let k4lr_and_assoc_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_assoc_th")

///|
/// `K4LR_and_assoc_th`
pub fn k4lr_and_assoc_th() -> @kernel.Thm {
  k4lr_and_assoc_th_c.get()
}

///|
/// K4LR_and_subst_th
fn step_104() -> Unit raise {
  let t205 = @simp.asm_simp_tac(@list.List([k4lr_iff_imp1()]))
  let t204 = @simp.rewrite_tac(@list.List([k4lr_and_right_th()]))
  let t203 = @tactics.exists_tac(@term_syntax.parse_term("(q : Form)"))
  let t206 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_trans()), t203), t204), t205)
  let t202 = @simp.asm_simp_tac(@list.List([k4lr_iff_imp1()]))
  let t201 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t200 = @tactics.exists_tac(@term_syntax.parse_term("(p : Form)"))
  let t207 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_trans()), t200), t201), t202), t206])
  let t199 = @tactics.match_mp_tac(k4lr_and_intro())
  let t198 = @tactics.repeat_tac(@tactics.strip_tac)
  let t208 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_minus_minus_gt(op_amp_amp(p, q), op_amp_amp(p', q')))"), fn(x196 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x196
    @meson.meson_tac(@list.List([th, k4lr_iff_def()]))
  }), t198), t199), @tactics.conj_tac), t207)
  k4lr_and_subst_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_lt_minus_gt(op_amp_amp(p, q), op_amp_amp(p', q')))"), t208))
}

///|
let k4lr_and_subst_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_subst_th")

///|
/// `K4LR_and_subst_th`
pub fn k4lr_and_subst_th() -> @kernel.Thm {
  k4lr_and_subst_th_c.get()
}

///|
/// K4LR_imp_subst
fn step_105() -> Unit raise {
  let t221 = @meson.asm_meson_tac(@list.List([k4lr_iff_imp1(), k4lr_iff_sym()]))
  let t220 = @tactics.match_mp_tac(k4lr_imp_mono())
  let t219 = @tactics.repeat_tac(@tactics.gen_tac)
  let t218 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ p' : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q')))"), fn(x216 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x216
    @meson.meson_tac(@list.List([th, k4lr_iff_sym()]))
  })
  let t215 = @tactics.pop_assum_list(fn(x214 : @list.List[@kernel.Thm]) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x210 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s211 = @tactics.mp_tac(x210)
      fn(x212 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s211(x212)
      }
    })(((x213 : @list.List[@kernel.Thm]) => @lib.end_itlist(@bool.conj, x213))(x214))
  })
  let t209 = @simp.rewrite_tac(@list.List([k4lr_iff_def()]))
  let t222 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t209), t215), t218), t219), @tactics.strip_tac), t220), t221)
  k4lr_imp_subst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_lt_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q')))"), t222))
}

///|
let k4lr_imp_subst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_imp_subst")

///|
/// `K4LR_imp_subst`
pub fn k4lr_imp_subst() -> @kernel.Thm {
  k4lr_imp_subst_c.get()
}

///|
/// K4LR_de_morgan_and_th
fn step_106() -> Unit raise {
  let t228 = @tactics.match_accept_tac(k4lr_axiom_or())
  let t229 = @tactics.then_tac(@simp.once_rewrite_tac(@list.List([k4lr_iff_sym()])), t228)
  let t227 = @tactics.match_accept_tac(k4lr_not_not_th())
  let t226 = @tactics.match_mp_tac(k4lr_and_subst_th())
  let t225 = @simp.once_rewrite_tac(@list.List([k4lr_iff_sym()]))
  let t230 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_not_subst()), t225), t226), @tactics.conj_tac), t227), t229])
  let t224 = @tactics.exists_tac(@term_syntax.parse_term("Not(op_amp_amp(Not(Not((p : Form))), Not(Not((q : Form)))))"))
  let t223 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t231 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t223), t224), @tactics.conj_tac), t230)
  k4lr_de_morgan_and_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(Not(op_amp_amp(p, q)), op_bar_bar(Not(p), Not(q))))"), t231))
}

///|
let k4lr_de_morgan_and_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_de_morgan_and_th")

///|
/// `K4LR_de_morgan_and_th`
pub fn k4lr_de_morgan_and_th() -> @kernel.Thm {
  k4lr_de_morgan_and_th_c.get()
}

///|
/// K4LR_iff_sym_th
fn step_107() -> Unit raise {
  let t238 = @simp.rewrite_tac(@list.List([k4lr_iff_def_th(), k4lr_and_comm_th()]))
  let t237 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((q : Form), (p : Form)), op_minus_minus_gt(p, q))"))
  let t236 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t235 = @simp.once_rewrite_tac(@list.List([k4lr_iff_sym()]))
  let t234 = @simp.asm_rewrite_tac(@list.List([k4lr_iff_def_th()]))
  let t233 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p : Form), (q : Form)), op_minus_minus_gt(q, p))"))
  let t232 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t239 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t232), t233), t234), t235), t236), t237), t238)
  k4lr_iff_sym_th_v1_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_lt_minus_gt(p, q), op_lt_minus_gt(q, p)))"), t239))
}

///|
let k4lr_iff_sym_th_v1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_sym_th")

///|
/// `K4LR_iff_sym_th`
pub fn k4lr_iff_sym_th_v1() -> @kernel.Thm {
  k4lr_iff_sym_th_v1_c.get()
}

///|
/// K4LR_iff_true_th
fn step_108() -> Unit raise {
  let t260 = @simp.asm_rewrite_tac(@list.List([k4lr_iff_sym_th_v1()]))
  let t259 = @tactics.exists_tac(@term_syntax.parse_term("op_lt_minus_gt((p : Form), True)"))
  let t258 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t257 = @simp.asm_rewrite_tac(@list.List([]))
  let t255 = @simp.simp_tac(@list.List([k4lr_add_assum(), k4lr_truth_th()]))
  let t254 = @simp.rewrite_tac(@list.List([k4lr_axiom_addimp()]))
  let t253 = @tactics.match_mp_tac(k4lr_and_intro())
  let t252 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([k4lr_iff_def_th(), k4lr_iff_imp2()]))])
  let t251 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p : Form), True), op_minus_minus_gt(True, p))"))
  let t250 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t248 = @tactics.match_accept_tac(k4lr_truth_th())
  let t247 = @tactics.match_mp_tac(k4lr_add_assum())
  let t246 = @simp.rewrite_tac(@list.List([k4lr_imp_refl_th()]))
  let t245 = @tactics.match_mp_tac(k4lr_and_intro())
  let t244 = @simp.rewrite_tac(@list.List([k4lr_modusponens_th()]))
  let t243 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt(True, (p : Form)), True)"))
  let t242 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t241 = @list.List([@tactics.match_accept_tac(k4lr_axiom_iffimp2()), @tactics.all_tac])
  let t240 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(True, (p : Form))"))
  let t249 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_trans()), t240), @tactics.conj_tac), t241), t242), t243), t244), t245), t246), t247), t248), @tactics.all_tac])
  let t256 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(k4lr_imp_antisym())), @tactics.conj_tac), t249), t250), t251), @tactics.conj_tac), t252), t253), t254), t255), @tactics.all_tac])
  let t261 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@theorems.claim_tac("1", @term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_lt_minus_gt(p, True), p))")), t256), t257), @tactics.gen_tac), t258), t259), t260)
  k4lr_iff_true_th_c.set(@tactics.prove(@term_syntax.parse_term("(∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_lt_minus_gt(p, True), p))) && (∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_lt_minus_gt(True, p), p)))"), t261))
}

///|
let k4lr_iff_true_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_true_th")

///|
/// `K4LR_iff_true_th`
pub fn k4lr_iff_true_th() -> @kernel.Thm {
  k4lr_iff_true_th_c.get()
}

///|
/// K4LR_or_subst_th
fn step_109() -> Unit raise {
  let t271 = @simp.asm_simp_tac(@list.List([k4lr_iff_imp1()]))
  let t270 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t272 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_add_assum()), t270), t271])
  let t273 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(q' : Form)")), @tactics.conj_tac), t272)
  let t268 = @simp.asm_simp_tac(@list.List([k4lr_iff_imp1()]))
  let t267 = @tactics.match_accept_tac(k4lr_or_right_th())
  let t269 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_add_assum()), t267), t268])
  let t274 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(p' : Form)")), @tactics.conj_tac), t269), t273])
  let t266 = @tactics.match_mp_tac(k4lr_frege())
  let t265 = @simp.rewrite_tac(@list.List([k4lr_disj_imp()]))
  let t264 = @tactics.repeat_tac(@tactics.strip_tac)
  let t275 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_minus_minus_gt(op_bar_bar(p, q), op_bar_bar(p', q')))"), fn(x262 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x262
    @meson.meson_tac(@list.List([th, k4lr_iff_sym(), k4lr_iff_def()]))
  }), t264), t265), @tactics.conj_tac), t266), t274)
  k4lr_or_subst_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ p' : Form, ∀ q : Form, ∀ q' : Form, op_bar_tilde(op_lt_minus_gt(p, p')) && op_bar_tilde(op_lt_minus_gt(q, q')) → op_bar_tilde(op_lt_minus_gt(op_bar_bar(p, q), op_bar_bar(p', q')))"), t275))
}

///|
let k4lr_or_subst_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_subst_th")

///|
/// `K4LR_or_subst_th`
pub fn k4lr_or_subst_th() -> @kernel.Thm {
  k4lr_or_subst_th_c.get()
}

///|
/// K4LR_or_subst_right
fn step_110() -> Unit raise {
  let t277 = @simp.asm_rewrite_tac(@list.List([k4lr_iff_refl_th()]))
  let t276 = @tactics.match_mp_tac(k4lr_or_subst_th())
  let t278 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t276), t277)
  k4lr_or_subst_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q1 : Form, ∀ q2 : Form, op_bar_tilde(op_lt_minus_gt(q1, q2)) → op_bar_tilde(op_lt_minus_gt(op_bar_bar(p, q1), op_bar_bar(p, q2)))"), t278))
}

///|
let k4lr_or_subst_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_subst_right")

///|
/// `K4LR_or_subst_right`
pub fn k4lr_or_subst_right() -> @kernel.Thm {
  k4lr_or_subst_right_c.get()
}

///|
/// K4LR_or_rid_th
fn step_111() -> Unit raise {
  let t279 = @tactics.match_accept_tac(k4lr_or_right_th())
  let t280 = @list.List([@simp.rewrite_tac(@list.List([k4lr_disj_imp(), k4lr_imp_refl_th(), k4lr_ex_falso_th()])), t279])
  let t281 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([k4lr_iff_def()]))), @tactics.conj_tac), t280)
  k4lr_or_rid_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_bar_bar(p, False), p))"), t281))
}

///|
let k4lr_or_rid_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_rid_th")

///|
/// `K4LR_or_rid_th`
pub fn k4lr_or_rid_th() -> @kernel.Thm {
  k4lr_or_rid_th_c.get()
}

///|
/// K4LR_or_lid_th
fn step_112() -> Unit raise {
  let t282 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t283 = @list.List([@simp.rewrite_tac(@list.List([k4lr_disj_imp(), k4lr_imp_refl_th(), k4lr_ex_falso_th()])), t282])
  let t284 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([k4lr_iff_def()]))), @tactics.conj_tac), t283)
  k4lr_or_lid_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_lt_minus_gt(op_bar_bar(False, p), p))"), t284))
}

///|
let k4lr_or_lid_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_lid_th")

///|
/// `K4LR_or_lid_th`
pub fn k4lr_or_lid_th() -> @kernel.Thm {
  k4lr_or_lid_th_c.get()
}

///|
/// K4LR_or_assoc_left_th
fn step_113() -> Unit raise {
  let t286 = @meson.meson_tac(@list.List([k4lr_or_left_th(), k4lr_or_right_th(), k4lr_imp_trans()]))
  let t285 = @simp.rewrite_tac(@list.List([k4lr_disj_imp()]))
  let t287 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t285), t286)
  k4lr_or_assoc_left_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_bar_bar(p, op_bar_bar(q, r)), op_bar_bar(op_bar_bar(p, q), r)))"), t287))
}

///|
let k4lr_or_assoc_left_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_assoc_left_th")

///|
/// `K4LR_or_assoc_left_th`
pub fn k4lr_or_assoc_left_th() -> @kernel.Thm {
  k4lr_or_assoc_left_th_c.get()
}

///|
/// K4LR_or_assoc_right_th
fn step_114() -> Unit raise {
  let t289 = @meson.meson_tac(@list.List([k4lr_or_left_th(), k4lr_or_right_th(), k4lr_imp_trans()]))
  let t288 = @simp.rewrite_tac(@list.List([k4lr_disj_imp()]))
  let t290 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t288), t289)
  k4lr_or_assoc_right_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(op_bar_bar(op_bar_bar(p, q), r), op_bar_bar(p, op_bar_bar(q, r))))"), t290))
}

///|
let k4lr_or_assoc_right_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_assoc_right_th")

///|
/// `K4LR_or_assoc_right_th`
pub fn k4lr_or_assoc_right_th() -> @kernel.Thm {
  k4lr_or_assoc_right_th_c.get()
}

///|
/// K4LR_or_assoc_th
fn step_115() -> Unit raise {
  let t291 = @simp.rewrite_tac(@list.List([k4lr_iff_def(), k4lr_or_assoc_left_th(), k4lr_or_assoc_right_th()]))
  k4lr_or_assoc_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_lt_minus_gt(op_bar_bar(p, op_bar_bar(q, r)), op_bar_bar(op_bar_bar(p, q), r)))"), t291))
}

///|
let k4lr_or_assoc_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_or_assoc_th")

///|
/// `K4LR_or_assoc_th`
pub fn k4lr_or_assoc_th() -> @kernel.Thm {
  k4lr_or_assoc_th_c.get()
}

///|
/// K4LR_and_or_ldistrib_th
fn step_116() -> Unit raise {
  let t303 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t304 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_add_assum()), t303)
  let t305 = @tactics.match_accept_tac(k4lr_axiom_addimp())
  let t302 = @tactics.match_accept_tac(k4lr_or_right_th())
  let t306 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_add_assum()), t302)
  let t307 = @tactics.match_accept_tac(k4lr_axiom_addimp())
  let t300 = @tactics.match_accept_tac(k4lr_or_left_th())
  let t301 = @list.List([@tactics.match_accept_tac(k4lr_or_right_th()), t300])
  let t299 = @tactics.match_mp_tac(k4lr_shunt())
  let t298 = @tactics.match_mp_tac(k4lr_imp_swap())
  let t297 = @simp.rewrite_tac(@list.List([k4lr_disj_imp()]))
  let t308 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_swap()), t297), @tactics.conj_tac), t298), t299), t301), t307, t306, t305, t304])
  let t296 = @tactics.match_mp_tac(k4lr_ante_conj())
  let t295 = @tactics.repeat_tac(@tactics.conj_tac)
  let t294 = @tactics.try_tac(@tactics.match_mp_tac(k4lr_and_intro()))
  let t293 = @tactics.repeat_tac(@tactics.conj_tac)
  let t292 = @simp.rewrite_tac(@list.List([k4lr_iff_def(), k4lr_disj_imp()]))
  let t309 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t292), t293), t294), t295), t296), t308)
  k4lr_and_or_ldistrib_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_lt_minus_gt(op_amp_amp(p, op_bar_bar(q, r)), op_bar_bar(op_amp_amp(p, q), op_amp_amp(p, r))))"), t309))
}

///|
let k4lr_and_or_ldistrib_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_or_ldistrib_th")

///|
/// `K4LR_and_or_ldistrib_th`
pub fn k4lr_and_or_ldistrib_th() -> @kernel.Thm {
  k4lr_and_or_ldistrib_th_c.get()
}

///|
/// K4LR_not_true_th
fn step_117() -> Unit raise {
  let t314 = @tactics.match_accept_tac(k4lr_not_not_th())
  let t313 = @simp.once_rewrite_tac(@list.List([k4lr_iff_sym()]))
  let t312 = @simp.rewrite_tac(@list.List([k4lr_truth_th()]))
  let t311 = @tactics.exists_tac(@term_syntax.parse_term("True"))
  let t310 = @tactics.match_mp_tac(k4lr_iff_mp())
  let t315 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([k4lr_iff_def(), k4lr_ex_falso_th(), @equal.gsym(k4lr_not_def())])), t310), t311), t312), t313), t314)
  k4lr_not_true_th_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_tilde(op_lt_minus_gt(Not(True), False))"), t315))
}

///|
let k4lr_not_true_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_not_true_th")

///|
/// `K4LR_not_true_th`
pub fn k4lr_not_true_th() -> @kernel.Thm {
  k4lr_not_true_th_c.get()
}

///|
/// K4LR_and_subst_right_th
fn step_118() -> Unit raise {
  let t343 = @tactics.match_accept_tac(k4lr_iff_def_th())
  let t342 = @tactics.match_mp_tac(k4lr_iff_imp1())
  let t341 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t340 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((q1 : Form), (q2 : Form)), op_minus_minus_gt(q2, q1))"))
  let t339 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t338 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t337 = @tactics.exists_tac(@term_syntax.parse_term("op_lt_minus_gt((q1 : Form), (q2 : Form))"))
  let t336 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t335 = @simp.rewrite_tac(@list.List([k4lr_and_right_th()]))
  let t334 = @tactics.match_mp_tac(k4lr_and_intro())
  let t333 = @simp.rewrite_tac(@list.List([k4lr_modusponens_th()]))
  let t332 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((q1 : Form), (q2 : Form)), q1)"))
  let t344 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_trans()), t332), t333), t334), t335), t336), t337), t338), t339), t340), t341), t342), t343)
  let t331 = @meson.meson_tac(@list.List([k4lr_and_right_th(), k4lr_imp_trans()]))
  let t330 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t345 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_and_intro()), t330), t331), t344])
  let t329 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_lt_minus_gt((q1 : Form), (q2 : Form)), q1)"))
  let t328 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t327 = @list.List([@meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_imp_trans()])), @tactics.all_tac])
  let t326 = @tactics.match_mp_tac(k4lr_and_intro())
  let t325 = @tactics.match_mp_tac(k4lr_shunt())
  let t324 = @tactics.repeat_tac(@tactics.gen_tac)
  let t323 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ q1 : Form, ∀ q2 : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(q1, q2), op_minus_minus_gt(op_amp_amp(p, q1), op_amp_amp(p, q2))))"), fn(x320 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x320
    let t322 = @meson.meson_tac(@list.List([th, k4lr_and_comm_th(), k4lr_imp_trans(), k4lr_iff_def_th(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
    @tactics.then_tac(@tactics.match_mp_tac(k4lr_and_intro()), t322)
  })
  let t318 = @tactics.match_accept_tac(k4lr_iff_def_th())
  let t319 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(k4lr_iff_imp2()), t318)])
  let t317 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt(op_amp_amp((p : Form), (q1 : Form)), op_amp_amp(p, (q2 : Form))), op_minus_minus_gt(op_amp_amp(p, q2), op_amp_amp(p, q1)))"))
  let t316 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t346 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t316), t317), @tactics.conj_tac), t319), t323), t324), t325), t326), @tactics.conj_tac), t327), t328), t329), @tactics.conj_tac), t345)
  k4lr_and_subst_right_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q1 : Form, ∀ q2 : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(q1, q2), op_lt_minus_gt(op_amp_amp(p, q1), op_amp_amp(p, q2))))"), t346))
}

///|
let k4lr_and_subst_right_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_subst_right_th")

///|
/// `K4LR_and_subst_right_th`
pub fn k4lr_and_subst_right_th() -> @kernel.Thm {
  k4lr_and_subst_right_th_c.get()
}

///|
/// K4LR_and_subst_left_th
fn step_119() -> Unit raise {
  let t374 = @tactics.match_accept_tac(k4lr_iff_def_th())
  let t373 = @tactics.match_mp_tac(k4lr_iff_imp1())
  let t372 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t371 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p1 : Form), (p2 : Form)), op_minus_minus_gt(p2, p1))"))
  let t370 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t369 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t368 = @tactics.exists_tac(@term_syntax.parse_term("op_lt_minus_gt((p1 : Form), (p2 : Form))"))
  let t367 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t366 = @simp.rewrite_tac(@list.List([k4lr_and_right_th()]))
  let t365 = @tactics.match_mp_tac(k4lr_and_intro())
  let t364 = @simp.rewrite_tac(@list.List([k4lr_modusponens_th()]))
  let t363 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p1 : Form), (p2 : Form)), p1)"))
  let t375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_trans()), t363), t364), t365), t366), t367), t368), t369), t370), t371), t372), t373), t374)
  let t362 = @meson.meson_tac(@list.List([k4lr_and_right_th(), k4lr_and_left_th(), k4lr_imp_trans()]))
  let t361 = @simp.rewrite_tac(@list.List([k4lr_and_left_th()]))
  let t376 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_and_intro()), t361), t362), t375])
  let t360 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_lt_minus_gt((p1 : Form), (p2 : Form)), p1)"))
  let t359 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t358 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([k4lr_and_left_th(), k4lr_and_right_th(), k4lr_imp_trans()]))])
  let t357 = @tactics.match_mp_tac(k4lr_and_intro())
  let t356 = @tactics.match_mp_tac(k4lr_shunt())
  let t355 = @tactics.repeat_tac(@tactics.gen_tac)
  let t354 = @tactics.subgoal_then(@term_syntax.parse_term("∀ p1 : Form, ∀ p2 : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(p1, p2), op_minus_minus_gt(op_amp_amp(p1, q), op_amp_amp(p2, q))))"), fn(x351 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x351
    let t353 = @meson.meson_tac(@list.List([th, k4lr_and_comm_th(), k4lr_imp_trans(), k4lr_iff_def_th(), k4lr_iff_imp1(), k4lr_iff_imp2()]))
    @tactics.then_tac(@tactics.match_mp_tac(k4lr_and_intro()), t353)
  })
  let t349 = @tactics.match_accept_tac(k4lr_iff_def_th())
  let t350 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.match_mp_tac(k4lr_iff_imp2()), t349)])
  let t348 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt(op_amp_amp((p1 : Form), (q : Form)), op_amp_amp((p2 : Form), q)), op_minus_minus_gt(op_amp_amp(p2, q), op_amp_amp(p1, q)))"))
  let t347 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t377 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t347), t348), @tactics.conj_tac), t350), t354), t355), t356), t357), @tactics.conj_tac), t358), t359), t360), @tactics.conj_tac), t376)
  k4lr_and_subst_left_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p1 : Form, ∀ p2 : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(p1, p2), op_lt_minus_gt(op_amp_amp(p1, q), op_amp_amp(p2, q))))"), t377))
}

///|
let k4lr_and_subst_left_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_and_subst_left_th")

///|
/// `K4LR_and_subst_left_th`
pub fn k4lr_and_subst_left_th() -> @kernel.Thm {
  k4lr_and_subst_left_th_c.get()
}

///|
/// K4LR_contrapos_th
fn step_120() -> Unit raise {
  let t384 = @meson.meson_tac(@list.List([k4lr_axiom_not(), k4lr_iff_imp2()]))
  let t385 = @list.List([@meson.meson_tac(@list.List([k4lr_ante_conj(), k4lr_imp_trans_th()])), t384])
  let t383 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt((p : Form), False)"))
  let t382 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t386 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_shunt()), t382), t383), @tactics.conj_tac), t385)
  let t381 = @tactics.match_accept_tac(k4lr_axiom_not())
  let t387 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_iff_imp1()), t381), t386])
  let t380 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt((q : Form), False)"))
  let t379 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t378 = @tactics.match_mp_tac(k4lr_imp_swap())
  let t388 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t378), t379), t380), @tactics.conj_tac), t387)
  k4lr_contrapos_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(Not(q), Not(p))))"), t388))
}

///|
let k4lr_contrapos_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_contrapos_th")

///|
/// `K4LR_contrapos_th`
pub fn k4lr_contrapos_th() -> @kernel.Thm {
  k4lr_contrapos_th_c.get()
}

///|
/// K4LR_contrapos_eq_th
fn step_121() -> Unit raise {
  let t396 = @meson.meson_tac(@list.List([k4lr_not_not_th()]))
  let t395 = @tactics.match_mp_tac(k4lr_imp_subst())
  let t394 = @tactics.match_mp_tac(k4lr_iff_imp1())
  let t393 = @list.List([@tactics.match_accept_tac(k4lr_contrapos_th()), @tactics.all_tac])
  let t392 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(Not(Not((p : Form))), Not(Not((q : Form))))"))
  let t391 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t397 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(Not(q), Not(p)), op_minus_minus_gt(p, q)))"), fn(x389 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x389
    @meson.meson_tac(@list.List([th, k4lr_iff_def(), k4lr_contrapos_th()]))
  }), @tactics.gen_tac), @tactics.gen_tac), t391), t392), @tactics.conj_tac), t393), t394), t395), t396)
  k4lr_contrapos_eq_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(Not(q), Not(p))))"), t397))
}

///|
let k4lr_contrapos_eq_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_contrapos_eq_th")

///|
/// `K4LR_contrapos_eq_th`
pub fn k4lr_contrapos_eq_th() -> @kernel.Thm {
  k4lr_contrapos_eq_th_c.get()
}

///|
/// K4LR_iff_sym_th
fn step_122() -> Unit raise {
  let t403 = @meson.meson_tac(@list.List([k4lr_iff_def_th(), k4lr_iff_imp2()]))
  let t404 = @list.List([@meson.meson_tac(@list.List([k4lr_and_comm_th(), k4lr_iff_imp1()])), t403])
  let t402 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((q : Form), (p : Form)), op_minus_minus_gt(p, q))"))
  let t401 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t400 = @list.List([@meson.meson_tac(@list.List([k4lr_iff_def_th(), k4lr_iff_imp1()])), @tactics.all_tac])
  let t399 = @tactics.exists_tac(@term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p : Form), (q : Form)), op_minus_minus_gt(q, p))"))
  let t398 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t405 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t398), t399), @tactics.conj_tac), t400), t401), t402), @tactics.conj_tac), t404)
  k4lr_iff_sym_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_minus_minus_gt(op_lt_minus_gt(p, q), op_lt_minus_gt(q, p)))"), t405))
}

///|
let k4lr_iff_sym_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_iff_sym_th")

///|
/// `K4LR_iff_sym_th`
pub fn k4lr_iff_sym_th() -> @kernel.Thm {
  k4lr_iff_sym_th_c.get()
}

///|
/// K4LR_de_morgan_or_th
fn step_123() -> Unit raise {
  let t409 = @tactics.match_accept_tac(k4lr_not_not_th())
  let t408 = @tactics.match_accept_tac(k4lr_axiom_or())
  let t410 = @list.List([@tactics.then_tac(@tactics.match_mp_tac(k4lr_not_subst()), t408), t409])
  let t407 = @tactics.exists_tac(@term_syntax.parse_term("Not(Not(op_amp_amp(Not((p : Form)), Not((q : Form)))))"))
  let t406 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t411 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t406), t407), @tactics.conj_tac), t410)
  k4lr_de_morgan_or_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(Not(op_bar_bar(p, q)), op_amp_amp(Not(p), Not(q))))"), t411))
}

///|
let k4lr_de_morgan_or_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_de_morgan_or_th")

///|
/// `K4LR_de_morgan_or_th`
pub fn k4lr_de_morgan_or_th() -> @kernel.Thm {
  k4lr_de_morgan_or_th_c.get()
}

///|
/// K4LR_crysippus_th
fn step_124() -> Unit raise {
  let t423 = @tactics.match_accept_tac(k4lr_axiom_not())
  let t424 = @list.List([@meson.meson_tac(@list.List([k4lr_not_not_th(), k4lr_iff_sym()])), t423])
  let t422 = @tactics.exists_tac(@term_syntax.parse_term("Not(Not((q : Form)))"))
  let t421 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t420 = @list.List([@tactics.match_accept_tac(k4lr_iff_refl_th()), @tactics.all_tac])
  let t419 = @tactics.match_mp_tac(k4lr_imp_subst())
  let t418 = @tactics.match_mp_tac(k4lr_not_subst())
  let t417 = @list.List([@tactics.all_tac, @tactics.match_accept_tac(k4lr_axiom_not())])
  let t416 = @tactics.exists_tac(@term_syntax.parse_term("Not(op_minus_minus_gt((p : Form), op_minus_minus_gt(Not((q : Form)), False)))"))
  let t415 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t414 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([k4lr_axiom_and(), k4lr_iff_sym()]))])
  let t413 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(op_minus_minus_gt((p : Form), op_minus_minus_gt(Not((q : Form)), False)), False)"))
  let t412 = @tactics.match_mp_tac(k4lr_iff_trans())
  let t425 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t412), t413), @tactics.conj_tac), t414), t415), t416), @tactics.conj_tac), t417), t418), t419), @tactics.conj_tac), t420), t421), t422), @tactics.conj_tac), t424)
  k4lr_crysippus_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_tilde(op_lt_minus_gt(Not(op_minus_minus_gt(p, q)), op_amp_amp(p, Not(q))))"), t425))
}

///|
let k4lr_crysippus_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_crysippus_th")

///|
/// `K4LR_crysippus_th`
pub fn k4lr_crysippus_th() -> @kernel.Thm {
  k4lr_crysippus_th_c.get()
}

///|
/// K4LR_frege_th
fn step_125() -> Unit raise {
  let t426 = @meson.meson_tac(@list.List([k4lr_axiom_distribimp(), k4lr_modusponens()]))
  k4lr_frege_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_tilde(op_minus_minus_gt(p, op_minus_minus_gt(q, r))) → op_bar_tilde(op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r)))"), t426))
}

///|
let k4lr_frege_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_frege_th")

///|
/// `K4LR_frege_th`
pub fn k4lr_frege_th() -> @kernel.Thm {
  k4lr_frege_th_c.get()
}

///|
/// GL_proves_K4LRaxioms
fn step_126() -> Unit raise {
  let t427 = @meson.meson_tac(@list.List([@gl.glproves_rules(), @gl.glaxiom_rules(), @gl.gl_schema_4()]))
  let t428 = @tactics.then_tac(@tactics.match_mp_tac(k4lraxiom_induct()), t427)
  gl_proves_k4lraxioms_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, K4LRaxiom(p) → op_bar_minus_minus(p)"), t428))
}

///|
let gl_proves_k4lraxioms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_proves_K4LRaxioms")

///|
/// `GL_proves_K4LRaxioms`
pub fn gl_proves_k4lraxioms() -> @kernel.Thm {
  gl_proves_k4lraxioms_c.get()
}

///|
/// GL_proves_Lob_rule
fn step_127() -> Unit raise {
  let t429 = @meson.meson_tac(@list.List([@gl.gl_necessitation(), @gl.gl_modusponens(), @gl.gl_axiom_lob()]))
  gl_proves_lob_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_minus_minus(op_minus_minus_gt(Box(p), p)) → op_bar_minus_minus(p)"), t429))
}

///|
let gl_proves_lob_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_proves_Lob_rule")

///|
/// `GL_proves_Lob_rule`
pub fn gl_proves_lob_rule() -> @kernel.Thm {
  gl_proves_lob_rule_c.get()
}

///|
/// K4LRproves_subset_GLproves
fn step_128() -> Unit raise {
  let t430 = @meson.meson_tac(@list.List([gl_proves_k4lraxioms(), @gl.gl_modusponens(), @gl.gl_necessitation(), gl_proves_lob_rule()]))
  let t431 = @tactics.then_tac(@tactics.match_mp_tac(k4lrproves_induct()), t430)
  k4lrproves_subset_glproves_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(p) → op_bar_minus_minus(p)"), t431))
}

///|
let k4lrproves_subset_glproves_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LRproves_subset_GLproves")

///|
/// `K4LRproves_subset_GLproves`
pub fn k4lrproves_subset_glproves() -> @kernel.Thm {
  k4lrproves_subset_glproves_c.get()
}

///|
/// K4LR_proves_Lob_axiom
fn step_129() -> Unit raise {
  let t439 = @meson.meson_tac(@list.List([k4lr_axiom_boximp()]))
  let t440 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_frege_th()), t439)
  let t436 = @meson.meson_tac(@list.List([k4lr_axiom_boximp()]))
  let t437 = @tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_swap()), t436)
  let t438 = @list.List([@meson.meson_tac(@list.List([k4lr_axiom_4()])), t437])
  let t435 = @tactics.exists_tac(@term_syntax.parse_term("Box(Box(op_minus_minus_gt(Box((p : Form)), p)))"))
  let t434 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t441 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(k4lr_imp_swap()), t434), t435), @tactics.conj_tac), t438), t440])
  let t433 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(Box(op_minus_minus_gt(Box((p : Form)), p)), Box(Box(p)))"))
  let t432 = @tactics.match_mp_tac(k4lr_imp_trans())
  let t442 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.match_mp_tac(k4lr_lobrule())), t432), t433), @tactics.conj_tac), t441)
  k4lr_proves_lob_axiom_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_tilde(op_minus_minus_gt(Box(op_minus_minus_gt(Box(p), p)), Box(p)))"), t442))
}

///|
let k4lr_proves_lob_axiom_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_proves_Lob_axiom")

///|
/// `K4LR_proves_Lob_axiom`
pub fn k4lr_proves_lob_axiom() -> @kernel.Thm {
  k4lr_proves_lob_axiom_c.get()
}

///|
/// K4LR_proves_GLaxioms
fn step_130() -> Unit raise {
  let t443 = @meson.meson_tac(@list.List([k4lrproves_rules(), k4lraxiom_rules(), k4lr_proves_lob_axiom()]))
  let t444 = @tactics.then_tac(@tactics.match_mp_tac(@gl.glaxiom_induct()), t443)
  k4lr_proves_glaxioms_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, GLaxiom(p) → op_bar_tilde(p)"), t444))
}

///|
let k4lr_proves_glaxioms_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("K4LR_proves_GLaxioms")

///|
/// `K4LR_proves_GLaxioms`
pub fn k4lr_proves_glaxioms() -> @kernel.Thm {
  k4lr_proves_glaxioms_c.get()
}

///|
/// GLproves_subset_K4LRproves
fn step_131() -> Unit raise {
  let t445 = @meson.meson_tac(@list.List([k4lr_proves_glaxioms(), k4lr_modusponens(), k4lr_necessitation(), k4lr_proves_lob_axiom()]))
  let t446 = @tactics.then_tac(@tactics.match_mp_tac(@gl.glproves_induct()), t445)
  glproves_subset_k4lrproves_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_minus_minus(p) → op_bar_tilde(p)"), t446))
}

///|
let glproves_subset_k4lrproves_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GLproves_subset_K4LRproves")

///|
/// `GLproves_subset_K4LRproves`
pub fn glproves_subset_k4lrproves() -> @kernel.Thm {
  glproves_subset_k4lrproves_c.get()
}

///|
/// GL_equiv_K4LR
fn step_132() -> Unit raise {
  let t447 = @meson.meson_tac(@list.List([glproves_subset_k4lrproves(), k4lrproves_subset_glproves()]))
  gl_equiv_k4lr_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, op_bar_minus_minus(p) == op_bar_tilde(p)"), t447))
}

///|
let gl_equiv_k4lr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("GL_equiv_K4LR")

///|
/// `GL_equiv_K4LR`
pub fn gl_equiv_k4lr() -> @kernel.Thm {
  gl_equiv_k4lr_c.get()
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
  step_81()
  step_82()
  step_83()
  step_84()
  step_85()
  step_86()
  step_87()
  step_88()
  step_89()
  step_90()
  step_91()
  step_92()
  step_93()
  step_94()
  step_95()
  step_96()
  step_97()
  step_98()
  step_99()
  step_100()
  step_101()
  step_102()
  step_103()
  step_104()
  step_105()
  step_106()
  step_107()
  step_108()
  step_109()
  step_110()
  step_111()
  step_112()
  step_113()
  step_114()
  step_115()
  step_116()
  step_117()
  step_118()
  step_119()
  step_120()
  step_121()
  step_122()
  step_123()
  step_124()
  step_125()
  step_126()
  step_127()
  step_128()
  step_129()
  step_130()
  step_131()
  step_132()
}
