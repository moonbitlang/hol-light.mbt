// Translated from upstream Arithmetic/derived.ml; edit this file directly.

///|
/// negativef
fn step_1() -> Unit raise {
  negativef_c.set(@pair.new_definition(@term_syntax.parse_term("(negativef : (Form) -> Bool)((p : Form)) == (∃ q : Form, p == op_minus_minus_gt(q, False))")))
}

///|
let negativef_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("negativef")

///|
/// `negativef`
pub fn negativef() -> @kernel.Thm {
  negativef_c.get()
}

///|
/// negatef
fn step_2() -> Unit raise {
  negatef_c.set(@pair.new_definition(@term_syntax.parse_term("(negatef : (Form) -> Form)((p : Form)) == (if negativef(p) { select((q : Form) => p == op_minus_minus_gt(q, False)) } else { op_minus_minus_gt(p, False) })")))
}

///|
let negatef_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("negatef")

///|
/// `negatef`
pub fn negatef() -> @kernel.Thm {
  negatef_c.get()
}

///|
/// axiom_addimp
fn step_3() -> Unit raise {
  let t1 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_addimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, p)))"), t1))
}

///|
let axiom_addimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_addimp")

///|
/// `axiom_addimp`
pub fn axiom_addimp() -> @kernel.Thm {
  axiom_addimp_c.get()
}

///|
/// axiom_distribimp
fn step_4() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_distribimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, r)), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r))))"), t2))
}

///|
let axiom_distribimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_distribimp")

///|
/// `axiom_distribimp`
pub fn axiom_distribimp() -> @kernel.Thm {
  axiom_distribimp_c.get()
}

///|
/// axiom_doubleneg
fn step_5() -> Unit raise {
  let t3 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_doubleneg_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, False), False), p))"), t3))
}

///|
let axiom_doubleneg_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_doubleneg")

///|
/// `axiom_doubleneg`
pub fn axiom_doubleneg() -> @kernel.Thm {
  axiom_doubleneg_c.get()
}

///|
/// axiom_allimp
fn step_6() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_allimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, op_minus_minus_gt(p, q)), op_minus_minus_gt(op_bang_bang(x, p), op_bang_bang(x, q))))"), t4))
}

///|
let axiom_allimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_allimp")

///|
/// `axiom_allimp`
pub fn axiom_allimp() -> @kernel.Thm {
  axiom_allimp_c.get()
}

///|
/// axiom_impall
fn step_7() -> Unit raise {
  let t5 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_impall_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, !IN(x, FV(p)) → op_bar_minus_minus(A, op_minus_minus_gt(p, op_bang_bang(x, p)))"), t5))
}

///|
let axiom_impall_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_impall")

///|
/// `axiom_impall`
pub fn axiom_impall() -> @kernel.Thm {
  axiom_impall_c.get()
}

///|
/// axiom_existseq
fn step_8() -> Unit raise {
  let t6 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_existseq_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ t : Term, !IN(x, FVT(t)) → op_bar_minus_minus(A, op_q_q(x, op_eq_eq_eq(V(x), t)))"), t6))
}

///|
let axiom_existseq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_existseq")

///|
/// `axiom_existseq`
pub fn axiom_existseq() -> @kernel.Thm {
  axiom_existseq_c.get()
}

///|
/// axiom_eqrefl
fn step_9() -> Unit raise {
  let t7 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_eqrefl_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ t : Term, op_bar_minus_minus(A, op_eq_eq_eq(t, t))"), t7))
}

///|
let axiom_eqrefl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_eqrefl")

///|
/// `axiom_eqrefl`
pub fn axiom_eqrefl() -> @kernel.Thm {
  axiom_eqrefl_c.get()
}

///|
/// axiom_funcong
fn step_10() -> Unit raise {
  let t8 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_funcong_c.set(@tactics.prove(@term_syntax.parse_term("(∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_eq_eq_eq(Suc(s), Suc(t))))) && (∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(u, v), op_eq_eq_eq(op_plus_plus(s, u), op_plus_plus(t, v)))))) && (∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(u, v), op_eq_eq_eq(op_star_star(s, u), op_star_star(t, v))))))"), t8))
}

///|
let axiom_funcong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_funcong")

///|
/// `axiom_funcong`
pub fn axiom_funcong() -> @kernel.Thm {
  axiom_funcong_c.get()
}

///|
/// axiom_predcong
fn step_11() -> Unit raise {
  let t9 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_predcong_c.set(@tactics.prove(@term_syntax.parse_term("(∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(u, v), op_minus_minus_gt(op_eq_eq_eq(s, u), op_eq_eq_eq(t, v)))))) && (∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(u, v), op_minus_minus_gt(op_lt_lt(s, u), op_lt_lt(t, v)))))) && (∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(u, v), op_minus_minus_gt(op_lt_lt_eq(s, u), op_lt_lt_eq(t, v))))))"), t9))
}

///|
let axiom_predcong_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_predcong")

///|
/// `axiom_predcong`
pub fn axiom_predcong() -> @kernel.Thm {
  axiom_predcong_c.get()
}

///|
/// axiom_iffimp1
fn step_12() -> Unit raise {
  let t10 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_iffimp1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(p, q)))"), t10))
}

///|
let axiom_iffimp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_iffimp1")

///|
/// `axiom_iffimp1`
pub fn axiom_iffimp1() -> @kernel.Thm {
  axiom_iffimp1_c.get()
}

///|
/// axiom_iffimp2
fn step_13() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_iffimp2_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_lt_minus_gt(p, q), op_minus_minus_gt(q, p)))"), t11))
}

///|
let axiom_iffimp2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_iffimp2")

///|
/// `axiom_iffimp2`
pub fn axiom_iffimp2() -> @kernel.Thm {
  axiom_iffimp2_c.get()
}

///|
/// axiom_impiff
fn step_14() -> Unit raise {
  let t12 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_impiff_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(op_minus_minus_gt(q, p), op_lt_minus_gt(p, q))))"), t12))
}

///|
let axiom_impiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_impiff")

///|
/// `axiom_impiff`
pub fn axiom_impiff() -> @kernel.Thm {
  axiom_impiff_c.get()
}

///|
/// axiom_true
fn step_15() -> Unit raise {
  let t13 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_true_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_lt_minus_gt(True, op_minus_minus_gt(False, False)))"), t13))
}

///|
let axiom_true_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_true")

///|
/// `axiom_true`
pub fn axiom_true() -> @kernel.Thm {
  axiom_true_c.get()
}

///|
/// axiom_not
fn step_16() -> Unit raise {
  let t14 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_lt_minus_gt(Not(p), op_minus_minus_gt(p, False)))"), t14))
}

///|
let axiom_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_not")

///|
/// `axiom_not`
pub fn axiom_not() -> @kernel.Thm {
  axiom_not_c.get()
}

///|
/// axiom_and
fn step_17() -> Unit raise {
  let t15 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_and_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(op_amp_amp(p, q), op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, False)), False)))"), t15))
}

///|
let axiom_and_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_and")

///|
/// `axiom_and`
pub fn axiom_and() -> @kernel.Thm {
  axiom_and_c.get()
}

///|
/// axiom_or
fn step_18() -> Unit raise {
  let t16 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_or_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(op_bar_bar(p, q), Not(op_amp_amp(Not(p), Not(q)))))"), t16))
}

///|
let axiom_or_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_or")

///|
/// `axiom_or`
pub fn axiom_or() -> @kernel.Thm {
  axiom_or_c.get()
}

///|
/// axiom_exists
fn step_19() -> Unit raise {
  let t17 = @meson.meson_tac(@list.List([@fol.proves_rules(), @fol.axiom_rules()]))
  axiom_exists_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, op_bar_minus_minus(A, op_lt_minus_gt(op_q_q(x, p), Not(op_bang_bang(x, Not(p)))))"), t17))
}

///|
let axiom_exists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("axiom_exists")

///|
/// `axiom_exists`
pub fn axiom_exists() -> @kernel.Thm {
  axiom_exists_c.get()
}

///|
/// assume
fn step_20() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([@fol.proves_rules()]))
  assume_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, IN(p, A) → op_bar_minus_minus(A, p)"), t18))
}

///|
let assume_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("assume")

///|
/// `assume`
pub fn assume_() -> @kernel.Thm {
  assume_c.get()
}

///|
/// modusponens
fn step_21() -> Unit raise {
  let t19 = @meson.meson_tac(@list.List([@fol.proves_rules()]))
  modusponens_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, (q : Form))) && op_bar_minus_minus(A, p) → op_bar_minus_minus(A, q)"), t19))
}

///|
let modusponens_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("modusponens")

///|
/// `modusponens`
pub fn modusponens() -> @kernel.Thm {
  modusponens_c.get()
}

///|
/// gen
fn step_22() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([@fol.proves_rules()]))
  gen_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ x : Num, op_bar_minus_minus(A, p) → op_bar_minus_minus(A, op_bang_bang(x, p))"), t20))
}

///|
let gen_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gen")

///|
/// `gen`
pub fn gen() -> @kernel.Thm {
  gen_c.get()
}

///|
/// iff_imp1
fn step_23() -> Unit raise {
  let t21 = @meson.meson_tac(@list.List([modusponens(), axiom_iffimp1()]))
  iff_imp1_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(p, q))"), t21))
}

///|
let iff_imp1_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_imp1")

///|
/// `iff_imp1`
pub fn iff_imp1() -> @kernel.Thm {
  iff_imp1_c.get()
}

///|
/// iff_imp2
fn step_24() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([modusponens(), axiom_iffimp2()]))
  iff_imp2_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(q, p))"), t22))
}

///|
let iff_imp2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_imp2")

///|
/// `iff_imp2`
pub fn iff_imp2() -> @kernel.Thm {
  iff_imp2_c.get()
}

///|
/// imp_antisym
fn step_25() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([modusponens(), axiom_impiff()]))
  imp_antisym_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q)) && op_bar_minus_minus(A, op_minus_minus_gt(q, p)) → op_bar_minus_minus(A, op_lt_minus_gt(p, q))"), t23))
}

///|
let imp_antisym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_antisym")

///|
/// `imp_antisym`
pub fn imp_antisym() -> @kernel.Thm {
  imp_antisym_c.get()
}

///|
/// add_assum
fn step_26() -> Unit raise {
  let t24 = @meson.meson_tac(@list.List([modusponens(), axiom_addimp()]))
  add_assum_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, q) → op_bar_minus_minus(A, op_minus_minus_gt(p, q))"), t24))
}

///|
let add_assum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("add_assum")

///|
/// `add_assum`
pub fn add_assum() -> @kernel.Thm {
  add_assum_c.get()
}

///|
/// imp_refl
fn step_27() -> Unit raise {
  let t25 = @meson.meson_tac(@list.List([modusponens(), axiom_distribimp(), axiom_addimp()]))
  imp_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, p))"), t25))
}

///|
let imp_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_refl")

///|
/// `imp_refl`
pub fn imp_refl() -> @kernel.Thm {
  imp_refl_c.get()
}

///|
/// imp_add_assum
fn step_28() -> Unit raise {
  let t26 = @meson.meson_tac(@list.List([modusponens(), axiom_distribimp(), add_assum()]))
  imp_add_assum_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(q, r)) → op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r)))"), t26))
}

///|
let imp_add_assum_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_add_assum")

///|
/// `imp_add_assum`
pub fn imp_add_assum() -> @kernel.Thm {
  imp_add_assum_c.get()
}

///|
/// imp_unduplicate
fn step_29() -> Unit raise {
  let t27 = @meson.meson_tac(@list.List([modusponens(), axiom_distribimp(), imp_refl()]))
  imp_unduplicate_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(p, q))) → op_bar_minus_minus(A, op_minus_minus_gt(p, q))"), t27))
}

///|
let imp_unduplicate_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_unduplicate")

///|
/// `imp_unduplicate`
pub fn imp_unduplicate() -> @kernel.Thm {
  imp_unduplicate_c.get()
}

///|
/// imp_trans
fn step_30() -> Unit raise {
  let t28 = @meson.meson_tac(@list.List([modusponens(), imp_add_assum()]))
  imp_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q)) && op_bar_minus_minus(A, op_minus_minus_gt(q, (r : Form))) → op_bar_minus_minus(A, op_minus_minus_gt(p, r))"), t28))
}

///|
let imp_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_trans")

///|
/// `imp_trans`
pub fn imp_trans() -> @kernel.Thm {
  imp_trans_c.get()
}

///|
/// imp_swap
fn step_31() -> Unit raise {
  let t29 = @meson.meson_tac(@list.List([imp_trans(), axiom_addimp(), modusponens(), axiom_distribimp()]))
  imp_swap_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, r))) → op_bar_minus_minus(A, op_minus_minus_gt(q, op_minus_minus_gt(p, r)))"), t29))
}

///|
let imp_swap_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_swap")

///|
/// `imp_swap`
pub fn imp_swap() -> @kernel.Thm {
  imp_swap_c.get()
}

///|
/// imp_trans_chain_2
fn step_32() -> Unit raise {
  let t30 = @meson.asm_meson_tac(@list.List([imp_trans(), imp_swap(), imp_unduplicate()]))
  imp_trans_chain_2_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q1 : Form, ∀ q2 : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q1)) && op_bar_minus_minus(A, op_minus_minus_gt(p, q2)) && op_bar_minus_minus(A, op_minus_minus_gt(q1, op_minus_minus_gt(q2, r))) → op_bar_minus_minus(A, op_minus_minus_gt(p, r))"), t30))
}

///|
let imp_trans_chain_2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_trans_chain_2")

///|
/// `imp_trans_chain_2`
pub fn imp_trans_chain_2() -> @kernel.Thm {
  imp_trans_chain_2_c.get()
}

///|
/// imp_trans_th
fn step_33() -> Unit raise {
  let t31 = @meson.meson_tac(@list.List([imp_trans(), axiom_addimp(), axiom_distribimp()]))
  imp_trans_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(q, r), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p, r))))"), t31))
}

///|
let imp_trans_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_trans_th")

///|
/// `imp_trans_th`
pub fn imp_trans_th() -> @kernel.Thm {
  imp_trans_th_c.get()
}

///|
/// imp_add_concl
fn step_34() -> Unit raise {
  let t32 = @meson.meson_tac(@list.List([modusponens(), imp_swap(), imp_trans_th()]))
  imp_add_concl_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(q, r), op_minus_minus_gt(p, r)))"), t32))
}

///|
let imp_add_concl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_add_concl")

///|
/// `imp_add_concl`
pub fn imp_add_concl() -> @kernel.Thm {
  imp_add_concl_c.get()
}

///|
/// imp_trans2
fn step_35() -> Unit raise {
  let t33 = @meson.meson_tac(@list.List([imp_add_assum(), modusponens(), imp_trans_th()]))
  imp_trans2_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, ∀ s : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, r))) && op_bar_minus_minus(A, op_minus_minus_gt(r, s)) → op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, s)))"), t33))
}

///|
let imp_trans2_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_trans2")

///|
/// `imp_trans2`
pub fn imp_trans2() -> @kernel.Thm {
  imp_trans2_c.get()
}

///|
/// imp_swap_th
fn step_36() -> Unit raise {
  let t34 = @meson.meson_tac(@list.List([imp_trans(), axiom_distribimp(), imp_add_concl(), axiom_addimp()]))
  imp_swap_th_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, op_minus_minus_gt(q, r)), op_minus_minus_gt(q, op_minus_minus_gt(p, r))))"), t34))
}

///|
let imp_swap_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_swap_th")

///|
/// `imp_swap_th`
pub fn imp_swap_th() -> @kernel.Thm {
  imp_swap_th_c.get()
}

///|
/// contrapos
fn step_37() -> Unit raise {
  let t35 = @meson.meson_tac(@list.List([imp_trans(), iff_imp1(), axiom_not(), imp_add_concl(), iff_imp2()]))
  contrapos_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(Not(q), Not(p)))"), t35))
}

///|
let contrapos_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("contrapos")

///|
/// `contrapos`
pub fn contrapos() -> @kernel.Thm {
  contrapos_c.get()
}

///|
/// imp_truefalse
fn step_38() -> Unit raise {
  let t36 = @meson.meson_tac(@list.List([imp_trans(), imp_trans_th(), imp_swap_th()]))
  imp_truefalse_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt(q, False), op_minus_minus_gt(p, op_minus_minus_gt(op_minus_minus_gt(p, q), False))))"), t36))
}

///|
let imp_truefalse_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_truefalse")

///|
/// `imp_truefalse`
pub fn imp_truefalse() -> @kernel.Thm {
  imp_truefalse_c.get()
}

///|
/// imp_insert
fn step_39() -> Unit raise {
  let t37 = @meson.meson_tac(@list.List([imp_trans(), axiom_addimp()]))
  imp_insert_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, r)) → op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, r)))"), t37))
}

///|
let imp_insert_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_insert")

///|
/// `imp_insert`
pub fn imp_insert() -> @kernel.Thm {
  imp_insert_c.get()
}

///|
/// imp_mono_th
fn step_40() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([imp_trans(), imp_swap(), imp_trans_th()]))
  imp_mono_th_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt((p' : Form), (p : Form)), op_minus_minus_gt(op_minus_minus_gt((q : Form), (q' : Form)), op_minus_minus_gt(op_minus_minus_gt(p, q), op_minus_minus_gt(p', q')))))"), t38))
}

///|
let imp_mono_th_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_mono_th")

///|
/// `imp_mono_th`
pub fn imp_mono_th() -> @kernel.Thm {
  imp_mono_th_c.get()
}

///|
/// ex_falso
fn step_41() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([imp_trans(), axiom_addimp(), axiom_doubleneg()]))
  ex_falso_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(False, p))"), t39))
}

///|
let ex_falso_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ex_falso")

///|
/// `ex_falso`
pub fn ex_falso() -> @kernel.Thm {
  ex_falso_c.get()
}

///|
/// imp_contr
fn step_42() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([imp_add_assum(), ex_falso()]))
  imp_contr_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : _, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, False), op_minus_minus_gt(p, (r : Form))))"), t40))
}

///|
let imp_contr_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_contr")

///|
/// `imp_contr`
pub fn imp_contr() -> @kernel.Thm {
  imp_contr_c.get()
}

///|
/// imp_contrf
fn step_43() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([imp_contr(), imp_swap()]))
  let t43 = @simp.asm_rewrite_tac(@list.List([@fol.form_inj()]))
  let t42 = @tactics.pop_assum(@tactics.strip_assume_tac)
  let t41 = @simp.rewrite_tac(@list.List([negatef(), negativef()]))
  let t45 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t41), @class.cond_cases_tac), t42), t43), t44)
  imp_contrf_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(negatef(p), r)))"), t45))
}

///|
let imp_contrf_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_contrf")

///|
/// `imp_contrf`
pub fn imp_contrf() -> @kernel.Thm {
  imp_contrf_c.get()
}

///|
/// contrad
fn step_44() -> Unit raise {
  let t46 = @meson.meson_tac(@list.List([modusponens(), axiom_distribimp(), imp_refl(), axiom_doubleneg()]))
  contrad_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, False), p)) → op_bar_minus_minus(A, p)"), t46))
}

///|
let contrad_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("contrad")

///|
/// `contrad`
pub fn contrad() -> @kernel.Thm {
  contrad_c.get()
}

///|
/// bool_cases
fn step_45() -> Unit raise {
  let t47 = @meson.meson_tac(@list.List([contrad(), imp_trans(), imp_add_concl()]))
  bool_cases_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(p, q)) && op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, False), q)) → op_bar_minus_minus(A, q)"), t47))
}

///|
let bool_cases_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("bool_cases")

///|
/// `bool_cases`
pub fn bool_cases() -> @kernel.Thm {
  bool_cases_c.get()
}

///|
/// imp_false_rule
fn step_46() -> Unit raise {
  let t48 = @meson.meson_tac(@list.List([imp_add_concl(), imp_add_assum(), ex_falso(), axiom_addimp(), imp_swap(), imp_trans(), axiom_doubleneg(), imp_unduplicate()]))
  imp_false_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt(q, False), op_minus_minus_gt(p, r))) → op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, q), False), r))"), t48))
}

///|
let imp_false_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_false_rule")

///|
/// `imp_false_rule`
pub fn imp_false_rule() -> @kernel.Thm {
  imp_false_rule_c.get()
}

///|
/// imp_true_rule
fn step_47() -> Unit raise {
  let t49 = @meson.meson_tac(@list.List([imp_insert(), imp_swap(), modusponens(), imp_trans_th(), bool_cases()]))
  imp_true_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, False), r)) && op_bar_minus_minus(A, op_minus_minus_gt(q, r)) → op_bar_minus_minus(A, op_minus_minus_gt(op_minus_minus_gt(p, q), r))"), t49))
}

///|
let imp_true_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("imp_true_rule")

///|
/// `imp_true_rule`
pub fn imp_true_rule() -> @kernel.Thm {
  imp_true_rule_c.get()
}

///|
/// truth
fn step_48() -> Unit raise {
  let t50 = @meson.meson_tac(@list.List([modusponens(), axiom_true(), imp_refl(), iff_imp2()]))
  truth_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, op_bar_minus_minus(A, True)"), t50))
}

///|
let truth_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("truth")

///|
/// `truth`
pub fn truth() -> @kernel.Thm {
  truth_c.get()
}

///|
/// and_left
fn step_49() -> Unit raise {
  let t51 = @meson.meson_tac(@list.List([imp_add_assum(), axiom_addimp(), imp_trans(), imp_add_concl(), axiom_doubleneg(), imp_trans(), iff_imp1(), axiom_and()]))
  and_left_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_amp_amp(p, q), p))"), t51))
}

///|
let and_left_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("and_left")

///|
/// `and_left`
pub fn and_left() -> @kernel.Thm {
  and_left_c.get()
}

///|
/// and_right
fn step_50() -> Unit raise {
  let t52 = @meson.meson_tac(@list.List([axiom_addimp(), imp_trans(), imp_add_concl(), axiom_doubleneg(), iff_imp1(), axiom_and()]))
  and_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_amp_amp(p, q), q))"), t52))
}

///|
let and_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("and_right")

///|
/// `and_right`
pub fn and_right() -> @kernel.Thm {
  and_right_c.get()
}

///|
/// and_pair
fn step_51() -> Unit raise {
  let t53 = @meson.meson_tac(@list.List([iff_imp2(), axiom_and(), imp_swap_th(), imp_add_assum(), imp_trans2(), modusponens(), imp_swap(), imp_refl()]))
  and_pair_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, op_amp_amp(p, q))))"), t53))
}

///|
let and_pair_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("and_pair")

///|
/// `and_pair`
pub fn and_pair() -> @kernel.Thm {
  and_pair_c.get()
}

///|
/// META_AND
fn step_52() -> Unit raise {
  let t54 = @meson.meson_tac(@list.List([and_left(), and_right(), and_pair(), modusponens()]))
  meta_and_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_amp_amp(p, q)) == (op_bar_minus_minus(A, p) && op_bar_minus_minus(A, q))"), t54))
}

///|
let meta_and_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("META_AND")

///|
/// `META_AND`
pub fn meta_and() -> @kernel.Thm {
  meta_and_c.get()
}

///|
/// shunt
fn step_53() -> Unit raise {
  let t55 = @meson.meson_tac(@list.List([modusponens(), imp_add_assum(), and_pair()]))
  shunt_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(op_amp_amp(p, q), r)) → op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, r)))"), t55))
}

///|
let shunt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("shunt")

///|
/// `shunt`
pub fn shunt() -> @kernel.Thm {
  shunt_c.get()
}

///|
/// ante_conj
fn step_54() -> Unit raise {
  let t56 = @meson.meson_tac(@list.List([imp_trans_chain_2(), and_left(), and_right()]))
  ante_conj_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_minus_minus_gt(q, r))) → op_bar_minus_minus(A, op_minus_minus_gt(op_amp_amp(p, q), r))"), t56))
}

///|
let ante_conj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ante_conj")

///|
/// `ante_conj`
pub fn ante_conj() -> @kernel.Thm {
  ante_conj_c.get()
}

///|
/// not_not_false
fn step_55() -> Unit raise {
  let t57 = @meson.meson_tac(@list.List([imp_antisym(), axiom_doubleneg(), imp_swap(), imp_refl()]))
  not_not_false_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_lt_minus_gt(op_minus_minus_gt(op_minus_minus_gt(p, False), False), p))"), t57))
}

///|
let not_not_false_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_not_false")

///|
/// `not_not_false`
pub fn not_not_false() -> @kernel.Thm {
  not_not_false_c.get()
}

///|
/// iff_sym
fn step_56() -> Unit raise {
  let t58 = @meson.meson_tac(@list.List([iff_imp1(), iff_imp2(), imp_antisym()]))
  iff_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) == op_bar_minus_minus(A, op_lt_minus_gt(q, p))"), t58))
}

///|
let iff_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_sym")

///|
/// `iff_sym`
pub fn iff_sym() -> @kernel.Thm {
  iff_sym_c.get()
}

///|
/// iff_trans
fn step_57() -> Unit raise {
  let t59 = @meson.meson_tac(@list.List([iff_imp1(), iff_imp2(), imp_trans(), imp_antisym()]))
  iff_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) && op_bar_minus_minus(A, op_lt_minus_gt(q, r)) → op_bar_minus_minus(A, op_lt_minus_gt(p, r))"), t59))
}

///|
let iff_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_trans")

///|
/// `iff_trans`
pub fn iff_trans() -> @kernel.Thm {
  iff_trans_c.get()
}

///|
/// not_not
fn step_58() -> Unit raise {
  let t60 = @meson.meson_tac(@list.List([iff_trans(), not_not_false(), axiom_not(), imp_antisym(), imp_add_concl(), iff_imp1(), iff_imp2()]))
  not_not_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_lt_minus_gt(Not(Not(p)), p))"), t60))
}

///|
let not_not_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("not_not")

///|
/// `not_not`
pub fn not_not() -> @kernel.Thm {
  not_not_c.get()
}

///|
/// contrapos_eq
fn step_59() -> Unit raise {
  let t61 = @meson.meson_tac(@list.List([contrapos(), not_not(), iff_imp1(), iff_imp2(), imp_trans()]))
  contrapos_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(Not(p), Not(q))) == op_bar_minus_minus(A, op_minus_minus_gt(q, p))"), t61))
}

///|
let contrapos_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("contrapos_eq")

///|
/// `contrapos_eq`
pub fn contrapos_eq() -> @kernel.Thm {
  contrapos_eq_c.get()
}

///|
/// or_left
fn step_60() -> Unit raise {
  let t62 = @meson.meson_tac(@list.List([imp_trans(), not_not(), iff_imp2(), and_right(), contrapos(), axiom_or()]))
  or_left_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(q, op_bar_bar(p, q)))"), t62))
}

///|
let or_left_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("or_left")

///|
/// `or_left`
pub fn or_left() -> @kernel.Thm {
  or_left_c.get()
}

///|
/// or_right
fn step_61() -> Unit raise {
  let t63 = @meson.meson_tac(@list.List([imp_trans(), not_not(), iff_imp2(), and_left(), contrapos(), axiom_or()]))
  or_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, op_bar_bar(p, q)))"), t63))
}

///|
let or_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("or_right")

///|
/// `or_right`
pub fn or_right() -> @kernel.Thm {
  or_right_c.get()
}

///|
/// ante_disj
fn step_62() -> Unit raise {
  let t65 = @meson.meson_tac(@list.List([imp_trans(), imp_trans_chain_2(), and_pair(), contrapos_eq(), not_not(), axiom_or(), iff_imp1(), iff_imp2(), imp_trans()]))
  let t64 = @simp.once_rewrite_tac(@list.List([@equal.gsym(contrapos_eq())]))
  let t66 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t64), t65)
  ante_disj_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ r : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, r)) && op_bar_minus_minus(A, op_minus_minus_gt(q, r)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bar_bar(p, q), r))"), t66))
}

///|
let ante_disj_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ante_disj")

///|
/// `ante_disj`
pub fn ante_disj() -> @kernel.Thm {
  ante_disj_c.get()
}

///|
/// iff_def
fn step_63() -> Unit raise {
  let t67 = @meson.meson_tac(@list.List([imp_antisym(), imp_trans_chain_2(), axiom_iffimp1(), axiom_iffimp2(), and_pair(), axiom_impiff(), imp_trans_chain_2(), and_left(), and_right()]))
  iff_def_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(op_lt_minus_gt(p, q), op_amp_amp(op_minus_minus_gt(p, q), op_minus_minus_gt(q, p))))"), t67))
}

///|
let iff_def_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_def")

///|
/// `iff_def`
pub fn iff_def() -> @kernel.Thm {
  iff_def_c.get()
}

///|
/// iff_refl
fn step_64() -> Unit raise {
  let t68 = @meson.meson_tac(@list.List([imp_antisym(), imp_refl()]))
  iff_refl_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, p))"), t68))
}

///|
let iff_refl_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iff_refl")

///|
/// `iff_refl`
pub fn iff_refl() -> @kernel.Thm {
  iff_refl_c.get()
}

///|
/// eq_sym
fn step_65() -> Unit raise {
  let t69 = @meson.meson_tac(@list.List([axiom_eqrefl(), modusponens(), imp_swap(), axiom_predcong()]))
  eq_sym_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_eq_eq_eq(t, s)))"), t69))
}

///|
let eq_sym_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_sym")

///|
/// `eq_sym`
pub fn eq_sym() -> @kernel.Thm {
  eq_sym_c.get()
}

///|
/// icongruence_general
fn step_66() -> Unit raise {
  let t75 = @meson.meson_tac(@list.List([imp_trans(), axiom_funcong(), imp_swap(), imp_unduplicate()]))
  let t76 = @meson.meson_tac(@list.List([imp_trans(), axiom_funcong(), imp_swap(), imp_unduplicate()]))
  let t77 = @meson.meson_tac(@list.List([imp_trans(), axiom_funcong()]))
  let t74 = @meson.meson_tac(@list.List([axiom_eqrefl(), add_assum()]))
  let t73 = @simp.rewrite_tac(@list.List([imp_refl()]))
  let t78 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@fol.valmod()]))), @class.cond_cases_tac), t73), t74)
  let t79 = @list.List([@meson.meson_tac(@list.List([axiom_eqrefl(), add_assum()])), t78, t77, t76, t75])
  let t72 = @tactics.repeat_tac(@tactics.conj_tac)
  let t71 = @simp.rewrite_tac(@list.List([@fol.termsubst()]))
  let t70 = @tactics.match_mp_tac(@fol.term_induct())
  let t80 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @tactics.gen_tac), @tactics.gen_tac), t70), t71), t72), t79)
  icongruence_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : _, ∀ x : Num, ∀ s : Term, ∀ t : Term, ∀ tm : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_eq_eq_eq(termsubst(op_bar_minus_gt(x, s, (v : (Num) -> Term)), tm), termsubst(op_bar_minus_gt(x, t, v), tm))))"), t80))
}

///|
let icongruence_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("icongruence_general")

///|
/// `icongruence_general`
pub fn icongruence_general() -> @kernel.Thm {
  icongruence_general_c.get()
}

///|
/// icongruence
fn step_67() -> Unit raise {
  let t81 = @simp.rewrite_tac(@list.List([@fol.assign(), icongruence_general()]))
  icongruence_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ s : Term, ∀ t : Term, ∀ tm : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_eq_eq_eq(termsubst(op_bar_eq_gt(x, s), tm), termsubst(op_bar_eq_gt(x, t), tm))))"), t81))
}

///|
let icongruence_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("icongruence")

///|
/// `icongruence`
pub fn icongruence() -> @kernel.Thm {
  icongruence_c.get()
}

///|
/// icongruence_var
fn step_68() -> Unit raise {
  let t82 = @meson.meson_tac(@list.List([icongruence(), @fol.termsubst_triv(), @fol.assign_triv()]))
  icongruence_var_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ t : Term, ∀ tm : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(V(x), t), op_eq_eq_eq(tm, termsubst(op_bar_eq_gt(x, t), tm))))"), t82))
}

///|
let icongruence_var_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("icongruence_var")

///|
/// `icongruence_var`
pub fn icongruence_var() -> @kernel.Thm {
  icongruence_var_c.get()
}

///|
/// gen_right
fn step_69() -> Unit raise {
  let t83 = @meson.meson_tac(@list.List([axiom_allimp(), modusponens(), gen(), imp_trans(), axiom_impall()]))
  gen_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, !IN(x, FV(p)) && op_bar_minus_minus(A, op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(p, op_bang_bang(x, q)))"), t83))
}

///|
let gen_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("gen_right")

///|
/// `gen_right`
pub fn gen_right() -> @kernel.Thm {
  gen_right_c.get()
}

///|
/// genimp
fn step_70() -> Unit raise {
  let t84 = @meson.meson_tac(@list.List([modusponens(), axiom_allimp(), gen()]))
  genimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), op_bang_bang(x, q)))"), t84))
}

///|
let genimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("genimp")

///|
/// `genimp`
pub fn genimp() -> @kernel.Thm {
  genimp_c.get()
}

///|
/// eximp
fn step_71() -> Unit raise {
  let t85 = @meson.meson_tac(@list.List([contrapos(), genimp(), contrapos(), imp_trans(), iff_imp1(), iff_imp2(), axiom_exists()]))
  eximp_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_q_q(x, p), op_q_q(x, q)))"), t85))
}

///|
let eximp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eximp")

///|
/// `eximp`
pub fn eximp() -> @kernel.Thm {
  eximp_c.get()
}

///|
/// exists_imp
fn step_72() -> Unit raise {
  let t103 = @meson.asm_meson_tac(@list.List([imp_trans(), imp_swap(), axiom_doubleneg()]))
  let t102 = @list.List([@meson.asm_meson_tac(@list.List([modusponens(), iff_imp1(), axiom_exists(), axiom_not(), imp_trans_th()])), @tactics.all_tac])
  let t101 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt(op_minus_minus_gt((q : Form), False), op_bang_bang((x : Num), Not(op_minus_minus_gt((p : Form), q)))), op_minus_minus_gt(op_minus_minus_gt(q, False), False)))"), fn(x98 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s99 = @tactics.assume_tac(x98)
    fn(x100 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s99(x100)
    }
  })
  let t97 = @list.List([@meson.asm_meson_tac(@list.List([imp_trans(), axiom_allimp()])), @tactics.all_tac])
  let t96 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt((q : Form), False), op_minus_minus_gt(op_bang_bang((x : Num), (p : Form)), op_bang_bang(x, Not(op_minus_minus_gt(p, q))))))"), fn(x93 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s94 = @tactics.assume_tac(x93)
    fn(x95 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s94(x95)
    }
  })
  let t91 = @meson.asm_meson_tac(@list.List([iff_imp2(), axiom_not(), imp_trans2(), imp_truefalse()]))
  let t90 = @simp.asm_rewrite_tac(@list.List([@fol.fv(), @sets.in_union(), @sets.not_in_empty()]))
  let t92 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(gen_right()), t90), t91), @tactics.all_tac])
  let t89 = @tactics.subgoal_then(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_minus_minus_gt((q : Form), False), op_bang_bang((x : Num), op_minus_minus_gt((p : Form), Not(op_minus_minus_gt(p, q))))))"), fn(x86 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s87 = @tactics.assume_tac(x86)
    fn(x88 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s87(x88)
    }
  })
  let t104 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t89), t92), t96), t97), t101), t102), t103)
  exists_imp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_q_q(x, op_minus_minus_gt(p, q))) && !IN(x, FV(q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), q))"), t104))
}

///|
let exists_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exists_imp")

///|
/// `exists_imp`
pub fn exists_imp() -> @kernel.Thm {
  exists_imp_c.get()
}

///|
/// subspec
fn step_73() -> Unit raise {
  let t105 = @meson.meson_tac(@list.List([exists_imp(), modusponens(), eximp(), axiom_existseq()]))
  subspec_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ t : Term, ∀ p : Form, ∀ q : Form, !IN(x, FVT(t)) && !IN(x, FV(q)) && op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(V(x), t), op_minus_minus_gt(p, q))) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), q))"), t105))
}

///|
let subspec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("subspec")

///|
/// `subspec`
pub fn subspec() -> @kernel.Thm {
  subspec_c.get()
}

///|
/// subalpha
fn step_74() -> Unit raise {
  let t117 = @simp.asm_rewrite_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t116 = @tactics.exists_tac(@term_syntax.parse_term("V((y : Num))"))
  let t115 = @tactics.match_mp_tac(subspec())
  let t114 = @simp.asm_rewrite_tac(@list.List([@fol.fv(), @sets.in_delete()]))
  let t113 = @tactics.match_mp_tac(gen_right())
  let t111 = @meson.asm_meson_tac(@list.List([genimp(), modusponens(), axiom_eqrefl()]))
  let t112 = @list.List([@tactics.then_tac(@tactics.first_x_assum(fn(x108 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s109 = @tactics.subst_all_tac(x108)
    fn(x110 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s109(x110)
    }
  }), t111), @tactics.all_tac])
  let t107 = @simp.asm_rewrite_tac(@list.List([]))
  let t106 = @class.asm_cases_tac(@term_syntax.parse_term("(x : Num) == (y : Num)"))
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t106), t107), @tactics.strip_tac), t112), t113), t114), t115), t116), t117)
  subalpha_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ y : Num, ∀ p : Form, ∀ q : Form, (x == y || !IN(x, FV(q)) && !IN(y, FV(p))) && op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(V(x), V(y)), op_minus_minus_gt(p, q))) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), op_bang_bang(y, q)))"), t118))
}

///|
let subalpha_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("subalpha")

///|
/// `subalpha`
pub fn subalpha() -> @kernel.Thm {
  subalpha_c.get()
}

///|
/// complexity
fn step_75() -> Unit raise {
  let t119 = @term_syntax.parse_term("(complexity : (Form) -> Num)(False) == 1 && complexity(True) == 1 && (∀ s : Term, ∀ t : Term, complexity(op_eq_eq_eq(s, t)) == 1) && (∀ s : Term, ∀ t : Term, complexity(op_lt_lt(s, t)) == 1) && (∀ s : Term, ∀ t : Term, complexity(op_lt_lt_eq(s, t)) == 1) && (∀ p : Form, complexity(Not(p)) == complexity(p) + 3) && (∀ p : Form, ∀ q : Form, complexity(op_amp_amp(p, q)) == complexity(p) + (complexity(q) + 6)) && (∀ p : Form, ∀ q : Form, complexity(op_bar_bar(p, q)) == complexity(p) + (complexity(q) + 16)) && (∀ p : Form, ∀ q : Form, complexity(op_minus_minus_gt(p, q)) == complexity(p) + (complexity(q) + 1)) && (∀ p : Form, ∀ q : Form, complexity(op_lt_minus_gt(p, q)) == 2 * (complexity(p) + complexity(q)) + 9) && (∀ x : Num, ∀ p : Form, complexity(op_bang_bang(x, p)) == complexity(p) + 1) && (∀ x : Num, ∀ p : Form, complexity(op_q_q(x, p)) == complexity(p) + 8)")
  complexity_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t119))
}

///|
let complexity_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("complexity")

///|
/// `complexity`
pub fn complexity() -> @kernel.Thm {
  complexity_c.get()
}

///|
/// COMPLEXITY_FORMSUBST
fn step_76() -> Unit raise {
  let t120 = @simp.simp_tac(@list.List([@fol.formsubst(), complexity(), @pair.let_def(), @pair.let_end_def()]))
  let t121 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induct()), t120)
  complexity_formsubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, complexity(formsubst(i, p)) == complexity(p)"), t121))
}

///|
let complexity_formsubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("COMPLEXITY_FORMSUBST")

///|
/// `COMPLEXITY_FORMSUBST`
pub fn complexity_formsubst() -> @kernel.Thm {
  complexity_formsubst_c.get()
}

///|
/// isubst_general
fn step_77() -> Unit raise {
  let t296 = @simp.asm_rewrite_tac(@list.List([@fol.valmod(), @fol.fvt(), @sets.in_sing()]))
  let t295 = @simp.asm_rewrite_tac(@list.List([@fol.valmod_basic(), @fol.fvt(), @sets.in_sing()]))
  let t294 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Num) == (u : Num)"))
  let t293 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Num)"))
  let t292 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t291 = @tactics.match_mp_tac(@theorems.mono_not())
  let t290 = @simp.asm_rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.fv(), @sets.in_elim_thm(), @sets.in_delete()]))
  let t287 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((y : Num), FV(formsubst(op_bar_minus_gt((v : Num), (t : Term), (i : (Num) -> Term)), op_bang_bang((u : Num), (p : Form)))))"))
  let t286 = @simp.asm_rewrite_tac(@list.List([]))
  let t288 = @tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(z : Num) == (y : Num)")), t286), t287)
  let t285 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((x : Num), FV(formsubst(op_bar_minus_gt((v : Num), (s : Term), (i : (Num) -> Term)), op_bang_bang((u : Num), (p : Form)))))"))
  let t284 = @simp.asm_rewrite_tac(@list.List([]))
  let t289 = @list.List([@tactics.then_tac(@tactics.then_tac(@class.asm_cases_tac(@term_syntax.parse_term("(z : Num) == (x : Num)")), t284), t285), t288])
  let t283 = @simp.asm_simp_tac(@list.List([@arith.le_refl()]))
  let t282 = @tactics.match_mp_tac(subalpha())
  let t281 = @simp.asm_rewrite_tac(@list.List([]))
  let t280 = @tactics.exists_tac(@term_syntax.parse_term("(z : Num)"))
  let t279 = @simp.rewrite_tac(@list.List([@sets.in_union(), @class.de_morgan_thm()]))
  let t274 = @simp.rewrite_tac(@list.List([@sets.finite_union(), @fol.fv_finite(), @fol.fvt_finite()]))
  let t273 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("UNION(FVT((s : Term)), UNION(FVT((t : Term)), UNION(FV(formsubst(op_bar_minus_gt((u : Num), V((x : Num)), op_bar_minus_gt((v : Num), s, (i : (Num) -> Term))), (p : Form))), FV(formsubst(op_bar_minus_gt(u, V((y : Num)), op_bar_minus_gt(v, t, i)), p)))))"), @fol.variant_finite()))
  let t271 = @meson.asm_meson_tac(@list.List([imp_mono_th(), modusponens()]))
  let t270 = @tactics.first_assum(fn(x268 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x268
    @simp.once_rewrite_tac(@list.List([@drule.match_mp(@fol.valmod_swap())(th_1)]))
  })
  let t266 = @simp.asm_simp_tac(@list.List([complexity(), @arith.le_refl(), @fol.fv(), @sets.in_union(), gen_right()]))
  let t265 = @simp.rewrite_tac(@list.List([axiom_allimp()]))
  let t264 = @tactics.exists_tac(@term_syntax.parse_term("op_bang_bang((z : Num), op_minus_minus_gt(formsubst(op_bar_minus_gt((v : Num), (s : Term), op_bar_minus_gt((u : Num), V(z), (i : (Num) -> Term))), (p : Form)), formsubst(op_bar_minus_gt(v, (t : Term), op_bar_minus_gt(u, V(z), i)), p)))"))
  let t267 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(imp_trans()), t264), t265), t266), @tactics.all_tac])
  let t263 = @tactics.exists_tac(@term_syntax.parse_term("op_minus_minus_gt(op_bang_bang((z : Num), formsubst(op_bar_minus_gt((v : Num), (s : Term), op_bar_minus_gt((u : Num), V(z), (i : (Num) -> Term))), (p : Form))), op_bang_bang(z, formsubst(op_bar_minus_gt(v, (t : Term), op_bar_minus_gt(u, V(z), i)), p)))"))
  let t262 = @tactics.match_mp_tac(imp_trans())
  let t272 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(@tactics.x_choose_then(@term_syntax.parse_term("(z : Num)"))(@tactics.strip_assume_tac)), t262), t263), @tactics.conj_tac), t267), t270), t271)])
  let t261 = @tactics.subgoal_then(@term_syntax.parse_term("∃ z : Num, !IN(z, FVT((s : Term))) && !IN(z, FVT((t : Term))) && op_bar_minus_minus((A : (Form) -> Bool), op_minus_minus_gt(op_bang_bang((x : Num), formsubst(op_bar_minus_gt((u : Num), V(x), op_bar_minus_gt((v : Num), s, (i : (Num) -> Term))), (p : Form))), op_bang_bang(z, formsubst(op_bar_minus_gt(u, V(z), op_bar_minus_gt(v, s, i)), p)))) && op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(z, formsubst(op_bar_minus_gt(u, V(z), op_bar_minus_gt(v, t, i)), p)), op_bang_bang((y : Num), formsubst(op_bar_minus_gt(u, V(y), op_bar_minus_gt(v, t, i)), p))))"), fn(x258 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s259 = @tactics.mp_tac(x258)
    fn(x260 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s259(x260)
    }
  })
  let t256 = @simp.asm_rewrite_tac(@list.List([@fol.valmod(), @fol.fvt(), @sets.in_sing()]))
  let t255 = @simp.asm_rewrite_tac(@list.List([@fol.valmod_basic(), @fol.fvt(), @sets.in_sing()]))
  let t254 = @class.asm_cases_tac(@term_syntax.parse_term("(w : Num) == (u : Num)"))
  let t253 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Num)"))
  let t252 = @tactics.match_mp_tac(@theorems.mono_exists())
  let t251 = @tactics.match_mp_tac(@theorems.mono_not())
  let t250 = @simp.asm_rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.fv(), @sets.in_elim_thm(), @sets.in_delete()]))
  let t248 = @tactics.undisch_tac(@term_syntax.parse_term("!IN((y : Num), FV(formsubst(op_bar_minus_gt((v : Num), (t : Term), (i : (Num) -> Term)), op_bang_bang((u : Num), (p : Form)))))"))
  let t249 = @list.List([@tactics.undisch_tac(@term_syntax.parse_term("!IN((x : Num), FV(formsubst(op_bar_minus_gt((v : Num), (s : Term), (i : (Num) -> Term)), op_bang_bang((u : Num), (p : Form)))))")), t248])
  let t247 = @simp.asm_rewrite_tac(@list.List([]))
  let t246 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)"))
  let t245 = @simp.asm_simp_tac(@list.List([@arith.le_refl()]))
  let t244 = @tactics.match_mp_tac(subalpha())
  let t243 = @tactics.match_mp_tac(add_assum())
  let t257 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.valmod_valmod_basic()])), t243), t244), t245), t246), t247), @tactics.conj_tac), t249), t250), t251), t252), t253), t254), t255), t256), @tactics.all_tac])
  let t242 = @class.asm_cases_tac(@term_syntax.parse_term("(v : Num) == (u : Num)"))
  let t239 = @meson.meson_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t238 = @simp.rewrite_tac(@list.List([@fol.valmod()]))
  let t237 = @simp.rewrite_tac(@list.List([@sets.subset(), @fol.formsubst_fv(), @sets.in_elim_thm(), @fol.fv(), @sets.in_delete()]))
  let t236 = @simp.rewrite_tac(@list.List([@fol.fv_finite()]))
  let t235 = @tactics.match_mp_tac(@fol.not_in_variant())
  let t240 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@class.cond_cases_tac, @list.List([@tactics.all_tac, @simp.asm_rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm()]))])), t235), t236), t237), t238), t239)
  let t241 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.map_every(fn(x232 : String) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s233 = @simp.expand_tac(x232)
    fn(x234 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s233(x234)
    }
  }, @list.List(["x", "y"])), @tactics.conj_tac), t240), @tactics.all_tac])
  let t231 = @tactics.subgoal_then(@term_syntax.parse_term("!IN((x : Num), FV(formsubst(op_bar_minus_gt((v : Num), (s : Term), (i : (Num) -> Term)), op_bang_bang((u : Num), (p : Form))))) && !IN((y : Num), FV(formsubst(op_bar_minus_gt(v, (t : Term), i), op_bang_bang(u, p))))"), @tactics.strip_assume_tac)
  let t230 = @simp.rewrite_tac(@list.List([@pair.let_def(), @pair.let_end_def()]))
  let t228 = @term_syntax.parse_term("(y : Num) == (if (∃ y : Num, IN(y, FV(op_bang_bang((u : Num), (p : Form)))) && IN(u, FVT(op_bar_minus_gt((v : Num), (t : Term), (i : (Num) -> Term), y)))) { VARIANT(FV(formsubst(op_bar_minus_gt(u, V(u), op_bar_minus_gt(v, t, i)), p))) } else { u })")
  let t229 = @tactics.map_every(@simp.abbrev_tac, @list.List([@term_syntax.parse_term("(x : Num) == (if (∃ y : Num, IN(y, FV(op_bang_bang((u : Num), (p : Form)))) && IN(u, FVT(op_bar_minus_gt((v : Num), (s : Term), (i : (Num) -> Term), y)))) { VARIANT(FV(formsubst(op_bar_minus_gt(u, V(u), op_bar_minus_gt(v, s, i)), p))) } else { u })"), t228]))
  let t224 = @term_syntax.parse_term("(t : Term)")
  let t225 = @term_syntax.parse_term("(s : Term)")
  let t226 = @term_syntax.parse_term("(i : (Num) -> Term)")
  let t227 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(v : Num)"), t226, t225, t224]))
  let t223 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("((a : Num) < (b : Num) + 1) == (a <= b)"))]))
  let t222 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t219 = @term_syntax.parse_term("(p : Form)")
  let t220 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(u : Num)"), t219]))
  let t207 = @meson.asm_meson_tac(@list.List([axiom_exists(), iff_imp1(), iff_imp2(), imp_swap(), imp_trans(), imp_trans2()]))
  let t206 = @tactics.repeat_tac(@pair.let_tac)
  let t205 = @simp.rewrite_tac(@list.List([@fol.fv()]))
  let t204 = @tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.mono_forall()), @tactics.gen_tac))
  let t203 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t202 = @simp.rewrite_tac(@list.List([complexity()]))
  let t198 = @term_syntax.parse_term("Not(op_bang_bang((x : Num), Not((p : Form))))")
  let t201 = @tactics.disch_then(fn(x200 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x195 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s196 = @tactics.mp_tac(x195)
      fn(x197 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s196(x197)
      }
    })(((x199 : @kernel.Thm) => @bool.spec(t198, x199))(x200))
  })
  let t194 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t192 = @term_syntax.parse_term("(p : Form)")
  let t208 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t192])), t194), t201), t202), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t203), t204), t205), t206), t207)
  let t191 = @meson.meson_tac(@list.List([iff_def(), iff_imp1(), iff_imp2(), imp_swap(), imp_trans(), imp_trans2()]))
  let t190 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t189 = @simp.rewrite_tac(@list.List([complexity()]))
  let t185 = @term_syntax.parse_term("op_amp_amp(op_minus_minus_gt((p : Form), (q : Form)), op_minus_minus_gt(q, p))")
  let t188 = @tactics.disch_then(fn(x187 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x182 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s183 = @tactics.mp_tac(x182)
      fn(x184 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s183(x184)
      }
    })(((x186 : @kernel.Thm) => @bool.spec(t185, x186))(x187))
  })
  let t181 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t179 = @term_syntax.parse_term("(q : Form)")
  let t209 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t179])), t181), t188), t189), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t190), t191)
  let t178 = @meson.meson_tac(@list.List([imp_mono_th(), eq_sym(), imp_trans(), imp_trans_chain_2()]))
  let t177 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(p : Num) < p + ((q : Num) + 1) && q < p + (q + 1)"))]))
  let t176 = @tactics.disch_then(fn(x173 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x173
    let t175 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(q : Form)"), th))
    @tactics.then_tac(@tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(p : Form)"), th)), t175)
  })
  let t172 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t170 = @term_syntax.parse_term("(q : Form)")
  let t210 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t170])), t172), t176), t177), t178)
  let t169 = @meson.meson_tac(@list.List([axiom_or(), iff_imp1(), iff_imp2(), imp_swap(), imp_trans(), imp_trans2()]))
  let t168 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t167 = @simp.rewrite_tac(@list.List([complexity()]))
  let t163 = @term_syntax.parse_term("Not(op_amp_amp(Not((p : Form)), Not((q : Form))))")
  let t166 = @tactics.disch_then(fn(x165 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x160 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s161 = @tactics.mp_tac(x160)
      fn(x162 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s161(x162)
      }
    })(((x164 : @kernel.Thm) => @bool.spec(t163, x164))(x165))
  })
  let t159 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t157 = @term_syntax.parse_term("(q : Form)")
  let t211 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t157])), t159), t166), t167), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t168), t169)
  let t156 = @meson.meson_tac(@list.List([axiom_and(), iff_imp1(), iff_imp2(), imp_swap(), imp_trans(), imp_trans2()]))
  let t155 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t154 = @simp.rewrite_tac(@list.List([complexity()]))
  let t150 = @term_syntax.parse_term("op_minus_minus_gt(op_minus_minus_gt((p : Form), op_minus_minus_gt((q : Form), False)), False)")
  let t153 = @tactics.disch_then(fn(x152 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x147 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s148 = @tactics.mp_tac(x147)
      fn(x149 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s148(x149)
      }
    })(((x151 : @kernel.Thm) => @bool.spec(t150, x151))(x152))
  })
  let t146 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t144 = @term_syntax.parse_term("(q : Form)")
  let t212 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(p : Form)"), t144])), t146), t153), t154), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t155), t156)
  let t143 = @meson.meson_tac(@list.List([axiom_not(), iff_imp1(), iff_imp2(), imp_swap(), imp_trans(), imp_trans2()]))
  let t142 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t141 = @simp.rewrite_tac(@list.List([complexity()]))
  let t137 = @term_syntax.parse_term("op_minus_minus_gt((p : Form), False)")
  let t140 = @tactics.disch_then(fn(x139 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x134 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s135 = @tactics.mp_tac(x134)
      fn(x136 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s135(x136)
      }
    })(((x138 : @kernel.Thm) => @bool.spec(t137, x138))(x139))
  })
  let t133 = @tactics.disch_then(fn(_ : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    @tactics.all_tac
  })
  let t213 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.x_gen_tac(@term_syntax.parse_term("(p : Form)")), t133), t140), t141), @tactics.ants_tac), @list.List([@int.arith_tac, @tactics.all_tac])), t142), t143)
  let t214 = @meson.meson_tac(@list.List([imp_trans_chain_2(), axiom_predcong(), icongruence_general()]))
  let t215 = @meson.meson_tac(@list.List([imp_trans_chain_2(), axiom_predcong(), icongruence_general()]))
  let t216 = @meson.meson_tac(@list.List([imp_trans_chain_2(), axiom_predcong(), icongruence_general()]))
  let t217 = @meson.meson_tac(@list.List([imp_refl(), add_assum()]))
  let t218 = @list.List([@meson.meson_tac(@list.List([imp_refl(), add_assum()])), t217, t216, t215, t214, t213, t212, t211, t210, t209, @tactics.all_tac, t208])
  let t131 = @tactics.repeat_tac(@tactics.conj_tac)
  let t130 = @simp.rewrite_tac(@list.List([@fol.formsubst(), complexity()]))
  let t129 = @tactics.match_mp_tac(@fol.form_induct())
  let t127 = @term_syntax.parse_term("(p : Form)")
  let t128 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t127)
  let t126 = @tactics.pop_assum(fn(x123 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s124 = @tactics.mp_tac(x123)
    fn(x125 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s124(x125)
    }
  })
  let t122 = @wf.wf_induct_tac(@term_syntax.parse_term("complexity((p : Form))"))
  let t297 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t122), t126), t128), t129), t130), t131), t218), t220), t222), t223), @tactics.disch_tac), t227), t229), t230), t231), t241), t242), t257), t261), t272), t273), t274), fn(x278 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x275 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let (_, w) = x275
      let t277 = @equal.lhand(@kernel.rand(@equal.lhand(w)))
      @simp.abbrev_tac(@kernel.mk_comb(@term_syntax.parse_term("op_eq((z : Num))"), t277))
    })(x278)(x278)
  }), t279), @tactics.strip_tac), t280), t281), @tactics.conj_tac), t282), t283), t289), t290), t291), t292), t293), t294), t295), t296)
  isubst_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ x : Num, ∀ v : (Num) -> Term, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(formsubst(op_bar_minus_gt(x, s, v), p), formsubst(op_bar_minus_gt(x, t, v), p))))"), t297))
}

///|
let isubst_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isubst_general")

///|
/// `isubst_general`
pub fn isubst_general() -> @kernel.Thm {
  isubst_general_c.get()
}

///|
/// isubst
fn step_78() -> Unit raise {
  let t298 = @simp.rewrite_tac(@list.List([@fol.assign(), isubst_general()]))
  isubst_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ x : Num, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(formsubst(op_bar_eq_gt(x, s), p), formsubst(op_bar_eq_gt(x, t), p))))"), t298))
}

///|
let isubst_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isubst")

///|
/// `isubst`
pub fn isubst() -> @kernel.Thm {
  isubst_c.get()
}

///|
/// isubst_var
fn step_79() -> Unit raise {
  let t299 = @meson.meson_tac(@list.List([@fol.formsubst_triv(), @fol.assign_triv(), isubst()]))
  isubst_var_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ x : Num, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(V(x), t), op_minus_minus_gt(p, formsubst(op_bar_eq_gt(x, t), p))))"), t299))
}

///|
let isubst_var_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("isubst_var")

///|
/// `isubst_var`
pub fn isubst_var() -> @kernel.Thm {
  isubst_var_c.get()
}

///|
/// alpha
fn step_80() -> Unit raise {
  let t303 = @meson.asm_meson_tac(@list.List([@sets.in_sing(), @fol.fvt()]))
  let t302 = @simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm(), @fol.assign_v1()]))
  let t301 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([isubst_var()]))])
  let t300 = @tactics.match_mp_tac(subalpha())
  let t304 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t300), @tactics.conj_tac), t301), t302), t303)
  alpha_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ z : Num, ∀ p : Form, !IN(z, FV(p)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), op_bang_bang(z, formsubst(op_bar_eq_gt(x, V(z)), p))))"), t304))
}

///|
let alpha_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alpha")

///|
/// `alpha`
pub fn alpha() -> @kernel.Thm {
  alpha_c.get()
}

///|
/// VARS
fn step_81() -> Unit raise {
  let t305 = @term_syntax.parse_term("(VARS : (Form, Num) -> Bool)(False) == {} && VARS(True) == {} && VARS(op_eq_eq_eq((s : Term), (t : Term))) == UNION(FVT(s), FVT(t)) && VARS(op_lt_lt(s, t)) == UNION(FVT(s), FVT(t)) && VARS(op_lt_lt_eq(s, t)) == UNION(FVT(s), FVT(t)) && VARS(Not((p : Form))) == VARS(p) && VARS(op_amp_amp(p, (q : Form))) == UNION(VARS(p), VARS(q)) && VARS(op_bar_bar(p, q)) == UNION(VARS(p), VARS(q)) && VARS(op_minus_minus_gt(p, q)) == UNION(VARS(p), VARS(q)) && VARS(op_lt_minus_gt(p, q)) == UNION(VARS(p), VARS(q)) && VARS(op_bang_bang((x : Num), p)) == INSERT(x, VARS(p)) && VARS(op_q_q(x, p)) == INSERT(x, VARS(p))")
  vars_c.set(@recursion.new_recursive_definition(@fol.form_recursion())(t305))
}

///|
let vars_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARS")

///|
/// `VARS`
pub fn vars() -> @kernel.Thm {
  vars_c.get()
}

///|
/// VARS_FINITE
fn step_82() -> Unit raise {
  let t306 = @simp.asm_simp_tac(@list.List([vars(), @sets.finite_rules(), @fol.fvt_finite(), @sets.finite_union(), @sets.finite_delete()]))
  let t307 = @tactics.then_tac(@tactics.match_mp_tac(@fol.form_induct()), t306)
  vars_finite_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, FINITE(VARS(p))"), t307))
}

///|
let vars_finite_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("VARS_FINITE")

///|
/// `VARS_FINITE`
pub fn vars_finite() -> @kernel.Thm {
  vars_finite_c.get()
}

///|
/// FV_SUBSET_VARS
fn step_83() -> Unit raise {
  let t311 = @meson.meson_tac(@list.List([]))
  let t310 = @simp.rewrite_tac(@list.List([@sets.in_insert(), @sets.in_union(), @sets.in_delete()]))
  let t309 = @simp.rewrite_tac(@list.List([@fol.fv(), vars()]))
  let t308 = @tactics.match_mp_tac(@fol.form_induct())
  let t312 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset()])), t308), t309), t310), t311)
  fv_subset_vars_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, SUBSET(FV(p), VARS(p))"), t312))
}

///|
let fv_subset_vars_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FV_SUBSET_VARS")

///|
/// `FV_SUBSET_VARS`
pub fn fv_subset_vars() -> @kernel.Thm {
  fv_subset_vars_c.get()
}

///|
/// TERMSUBST_TWICE_GENERAL
fn step_84() -> Unit raise {
  let t315 = @meson.meson_tac(@list.List([@fol.termsubst(), @fol.assign_v1()]))
  let t314 = @simp.rewrite_tac(@list.List([@fol.termsubst(), @fol.assign_v1(), @fol.valmod(), @fol.fvt(), @sets.in_sing(), @sets.in_union()]))
  let t313 = @tactics.match_mp_tac(@fol.term_induct())
  let t316 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @tactics.gen_tac), @tactics.gen_tac), t313), t314), t315)
  termsubst_twice_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ z : Num, ∀ t : Term, ∀ v : (Num) -> Term, ∀ s : Term, !IN(z, FVT(s)) → termsubst(op_bar_minus_gt(x, t, v), s) == termsubst(op_bar_minus_gt(z, t, v), termsubst(op_bar_eq_gt(x, V(z)), s))"), t316))
}

///|
let termsubst_twice_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMSUBST_TWICE_GENERAL")

///|
/// `TERMSUBST_TWICE_GENERAL`
pub fn termsubst_twice_general() -> @kernel.Thm {
  termsubst_twice_general_c.get()
}

///|
/// TERMSUBST_TWICE
fn step_85() -> Unit raise {
  let t317 = @meson.meson_tac(@list.List([@fol.assign(), termsubst_twice_general()]))
  termsubst_twice_c.set(@tactics.prove(@term_syntax.parse_term("∀ x : Num, ∀ z : Num, ∀ t : Term, ∀ s : Term, !IN(z, FVT(s)) → termsubst(op_bar_eq_gt(x, t), s) == termsubst(op_bar_eq_gt(z, t), termsubst(op_bar_eq_gt(x, V(z)), s))"), t317))
}

///|
let termsubst_twice_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMSUBST_TWICE")

///|
/// `TERMSUBST_TWICE`
pub fn termsubst_twice() -> @kernel.Thm {
  termsubst_twice_c.get()
}

///|
/// FORMSUBST_TWICE_GENERAL
fn step_86() -> Unit raise {
  let t394 = @meson.asm_meson_tac(@list.List([@fol.safe_for()]))
  let t393 = @simp.asm_rewrite_tac(@list.List([]))
  let t392 = @simp.rewrite_tac(@list.List([@fol.valmod_v1()]))
  let t391 = @tactics.x_gen_tac(@term_syntax.parse_term("(w : Num)"))
  let t390 = @tactics.match_mp_tac(@fol.termsubst_eq())
  let t389 = @simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @fol.valmod_v1()]))
  let t388 = @simp.rewrite_tac(@list.List([@fol.valmod_v1(), @trivia.o_thm()]))
  let t387 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t386 = @tactics.match_mp_tac(@fol.formsubst_eq())
  let t385 = @tactics.disch_then(fn(x382 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s383 = @tactics.subst1_tac(x382)
    fn(x384 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s383(x384)
    }
  })
  let t381 = @simp.asm_simp_tac(@list.List([@fol.safe_for_valmod(), @fol.fvt(), @sets.in_sing()]))
  let t380 = @tactics.first_x_assum(fn(x368 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_2 = x368
    let t374 = @drule.part_match(fn(x373 : @kernel.Term) -> @kernel.Term raise {
      @equal.lhs(@kernel.rand(x373))
    }, th_2)
    fn(x379 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      (fn(x378 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x376 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x375 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            (fn(x370 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
              let s371 = @tactics.mp_tac(x370)
              fn(x372 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
                s371(x372)
              }
            })(t374(x375))
          })(@equal.lhs(x376))
        })((fn(x377 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
          x377.1
        })(x378))
      })(x379)(x379)
    }
  })
  let t364 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Num) == VARIANT({(x' : Num) | ∃ y : Num, IN(y, FV((p : Form))) && IN(x', FVT(op_bar_minus_gt((x : Num), V(x), o(termsubst((j : (Num) -> Term)), (i : (Num) -> Term)), y)))})"))
  let t363 = @meson.asm_meson_tac(@list.List([@fol.safe_for()]))
  let t362 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @fol.termsubst_fvt(), @sets.in_elim_thm()]))
  let t361 = @simp.asm_rewrite_tac(@list.List([@fol.valmod_v1(), @fol.fvt(), @sets.in_sing(), @theorems.unwind_thm2()]))
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t359 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)"))
  let t358 = @simp.asm_rewrite_tac(@list.List([]))
  let t357 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : Num), FV((p : Form)))"))
  let t356 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t355 = @simp.gen_rewrite_tac(fn(x354 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x354
  }, @list.List([@class.fun_eq_thm()]))
  let t353 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t352 = @simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()]))
  let t351 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Num)"))
  let t365 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.extension(), @sets.in_elim_thm()])), t351), t352), t353), @tactics.ap_term_tac), t355), t356), t357), t358), t359), t360), t361), t362), t363), t364])
  let t366 = @list.List([@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("{(x' : Num) | ∃ y : Num, (∃ y' : Num, IN(y', FV((p : Form))) && IN(y, FVT(op_bar_minus_gt((x : Num), V(x), (i : (Num) -> Term), y')))) && IN(x', FVT(op_bar_minus_gt(x, V(x), (j : (Num) -> Term), y)))} == {(x' : Num) | ∃ y : Num, IN(y, FV(p)) && IN(x', FVT(op_bar_minus_gt(x, V(x), o(termsubst(j), i), y)))}"), fn(x349 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th_1 = x349
    @simp.rewrite_tac(@list.List([th_1]))
  }), t365), @tactics.all_tac])
  let t348 = @simp.asm_rewrite_tac(@list.List([]))
  let t347 = @tactics.conv_tac(@equal.once_depth_conv(@pair.let_conv))
  let t345 = @meson.asm_meson_tac(@list.List([@fol.safe_for()]))
  let t344 = @simp.asm_rewrite_tac(@list.List([@fol.valmod_v1()]))
  let t343 = @simp.asm_rewrite_tac(@list.List([]))
  let t342 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : Num), FVT((j : (Num) -> Term)((z : Num))))"))
  let t341 = @tactics.x_gen_tac(@term_syntax.parse_term("(z : Num)"))
  let t340 = @simp.gen_rewrite_tac(fn(x339 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x339
  }, @list.List([@class.fun_eq_thm()]))
  let t337 = @meson.meson_tac(@list.List([]))
  let t338 = @list.List([@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@fol.valmod_v1(), @fol.fvt(), @sets.in_sing()])), t337), @tactics.all_tac])
  let t336 = @simp.asm_rewrite_tac(@list.List([]))
  let t335 = @class.asm_cases_tac(@term_syntax.parse_term("(y : Num) == (x : Num)"))
  let t334 = @simp.asm_rewrite_tac(@list.List([]))
  let t333 = @class.asm_cases_tac(@term_syntax.parse_term("IN((y : Num), FV((p : Form)))"))
  let t332 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t331 = @simp.gen_rewrite_tac(fn(x330 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x330
  }, @list.List([@class.fun_eq_thm()]))
  let t329 = @simp.once_rewrite_tac(@list.List([@theorems.swap_exists_thm()]))
  let t346 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@theorems.left_and_exists_thm()])), t329), @tactics.ap_term_tac), t331), t332), t333), t334), t335), t336), t338), @tactics.ap_term_tac), t340), t341), t342), t343), t344), t345), @tactics.all_tac])
  let t367 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("(∃ y : Num, ((∃ y' : Num, IN(y', FV((p : Form))) && IN(y, FVT(op_bar_minus_gt((x : Num), V(x), (i : (Num) -> Term), y')))) && !(y == x)) && IN(x, FVT((j : (Num) -> Term)(y)))) == (∃ y : Num, (IN(y, FV(p)) && !(y == x)) && (∃ y' : Num, IN(y', FVT(i(y))) && IN(x, FVT(j(y')))))"), fn(x327 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x327
    @simp.rewrite_tac(@list.List([th]))
  }), t346), t347), @class.cond_cases_tac), t348), t366)
  let t326 = @simp.rewrite_tac(@list.List([@fol.fv(), @fol.formsubst_fv(), @fol.termsubst_fvt(), @trivia.o_thm(), @sets.in_elim_thm(), @sets.in_delete()]))
  let t324 = @term_syntax.parse_term("(j : (Num) -> Term)")
  let t325 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(i : (Num) -> Term)"), t324]))
  let t322 = @term_syntax.parse_term("(p : Form)")
  let t323 = @tactics.map_every(@tactics.x_gen_tac, @list.List([@term_syntax.parse_term("(x : Num)"), t322]))
  let t321 = @simp.simp_tac(@list.List([]))
  let t320 = @simp.rewrite_tac(@list.List([@fol.formsubst(), @fol.termsubst_termsubst()]))
  let t319 = @simp.simp_tac(@list.List([@fol.formsubst_safe_for()]))
  let t318 = @simp.rewrite_tac(@list.List([vars(), @sets.forall_in_insert(), @sets.in_union(), @sets.not_in_empty(), @theorems.forall_and_thm(), @class.taut(@term_syntax.parse_term("((p : Bool) || (q : Bool) → (r : Bool)) == ((p → r) && (q → r))"))]))
  let t395 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@fol.form_induct()), t318), t319), t320), t321), @tactics.conj_tac), t323), @tactics.strip_tac), t325), @tactics.strip_tac), t326), t367), @tactics.ap_term_tac), t380), t381), t385), t386), t387), @tactics.disch_tac), t388), @class.cond_cases_tac), t389), t390), t391), t392), @class.cond_cases_tac), t393), t394)
  formsubst_twice_general_c.set(@tactics.prove(@term_syntax.parse_term("∀ p : Form, ∀ i : (Num) -> Term, ∀ j : (Num) -> Term, (∀ x : Num, IN(x, VARS(p)) → safe_for(x, i)) → formsubst(j, formsubst(i, p)) == formsubst(o(termsubst(j), i), p)"), t395))
}

///|
let formsubst_twice_general_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_TWICE_GENERAL")

///|
/// `FORMSUBST_TWICE_GENERAL`
pub fn formsubst_twice_general() -> @kernel.Thm {
  formsubst_twice_general_c.get()
}

///|
/// FORMSUBST_TWICE
fn step_87() -> Unit raise {
  let t416 = @meson.asm_meson_tac(@list.List([fv_subset_vars(), @sets.subset()]))
  let t415 = @simp.asm_rewrite_tac(@list.List([@fol.termsubst(), @fol.assign_v1()]))
  let t414 = @simp.rewrite_tac(@list.List([@trivia.o_thm(), @fol.valmod_v1(), @fol.assign_v1()]))
  let t413 = @tactics.repeat_tac(@tactics.strip_tac)
  let t412 = @tactics.match_mp_tac(@fol.formsubst_eq())
  let t410 = @tactics.disch_then(fn(x407 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s408 = @tactics.subst1_tac(x407)
    fn(x409 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s408(x409)
    }
  })
  let t411 = @list.List([@meson.asm_meson_tac(@list.List([])), t410])
  let t406 = @simp.rewrite_tac(@list.List([@fol.safe_for_assign(), @fol.fvt(), @sets.in_sing()]))
  let t400 = @drule.part_match(fn(x399 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x399))
  }, formsubst_twice_general())
  let t417 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), fn(x405 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x404 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x402 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x401 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x396 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s397 = @tactics.mp_tac(x396)
            fn(x398 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s397(x398)
            }
          })(t400(x401))
        })(@equal.lhs(x402))
      })((fn(x403 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x403.1
      })(x404))
    })(x405)(x405)
  }), t406), @tactics.ants_tac), t411), t412), t413), t414), @class.cond_cases_tac), t415), t416)
  formsubst_twice_c.set(@tactics.prove(@term_syntax.parse_term("∀ z : Num, ∀ p : Form, ∀ x : Num, ∀ t : Term, !IN(z, VARS(p)) → formsubst(op_bar_eq_gt(z, t), formsubst(op_bar_eq_gt(x, V(z)), p)) == formsubst(op_bar_eq_gt(x, t), p)"), t417))
}

///|
let formsubst_twice_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("FORMSUBST_TWICE")

///|
/// `FORMSUBST_TWICE`
pub fn formsubst_twice() -> @kernel.Thm {
  formsubst_twice_c.get()
}

///|
/// ispec_lemma
fn step_88() -> Unit raise {
  let t422 = @meson.asm_meson_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t421 = @simp.asm_rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm(), @fol.assign_v1()]))
  let t420 = @simp.asm_rewrite_tac(@list.List([isubst_var()]))
  let t419 = @tactics.exists_tac(@term_syntax.parse_term("(t : Term)"))
  let t418 = @tactics.match_mp_tac(subspec())
  let t423 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t418), t419), t420), t421), t422)
  ispec_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ t : Term, !IN(x, FVT(t)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), formsubst(op_bar_eq_gt(x, t), p)))"), t423))
}

///|
let ispec_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ispec_lemma")

///|
/// `ispec_lemma`
pub fn ispec_lemma() -> @kernel.Thm {
  ispec_lemma_c.get()
}

///|
/// ispec
fn step_89() -> Unit raise {
  let t441 = @simp.simp_tac(@list.List([@sets.subset(), @sets.in_union()]))
  let t440 = @simp.rewrite_tac(@list.List([vars_finite(), @fol.fvt_finite(), @sets.finite_union()]))
  let t439 = @tactics.match_mp_tac(@fol.not_in_variant())
  let t438 = @simp.expand_tac("z")
  let t436 = @tactics.match_mp_tac(ispec_lemma())
  let t437 = @list.List([@tactics.match_mp_tac(@equal.gsym(formsubst_twice())), t436])
  let t442 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.subgoal_then(@term_syntax.parse_term("formsubst(op_bar_eq_gt((x : Num), (t : Term)), (p : Form)) == formsubst(op_bar_eq_gt((z : Num), t), formsubst(op_bar_eq_gt(x, V(z)), p))"), fn(x433 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s434 = @tactics.subst1_tac(x433)
    fn(x435 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s434(x435)
    }
  }), t437), t438), t439), t440), t441)
  let t432 = @meson.meson_tac(@list.List([@sets.subset(), @fol.fvt_finite(), vars_finite(), fv_subset_vars()]))
  let t431 = @simp.rewrite_tac(@list.List([@sets.finite_union(), @sets.subset(), @sets.in_union()]))
  let t430 = @tactics.match_mp_tac(@fol.not_in_variant())
  let t429 = @simp.expand_tac("z")
  let t443 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(alpha()), t429), t430), t431), t432), t442])
  let t428 = @tactics.exists_tac(@term_syntax.parse_term("op_bang_bang((z : Num), formsubst(op_bar_eq_gt((x : Num), V(z)), (p : Form)))"))
  let t427 = @tactics.match_mp_tac(imp_trans())
  let t426 = @simp.abbrev_tac(@term_syntax.parse_term("(z : Num) == VARIANT(UNION(FVT((t : Term)), VARS((p : Form))))"))
  let t425 = @simp.asm_simp_tac(@list.List([ispec_lemma()]))
  let t424 = @class.asm_cases_tac(@term_syntax.parse_term("IN((x : Num), FVT((t : Term)))"))
  let t444 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t424), t425), t426), t427), t428), @tactics.conj_tac), t443)
  ispec_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ t : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), formsubst(op_bar_eq_gt(x, t), p)))"), t444))
}

///|
let ispec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ispec")

///|
/// `ispec`
pub fn ispec() -> @kernel.Thm {
  ispec_c.get()
}

///|
/// spec
fn step_90() -> Unit raise {
  let t445 = @meson.meson_tac(@list.List([ispec(), modusponens()]))
  spec_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ t : Term, op_bar_minus_minus(A, op_bang_bang(x, p)) → op_bar_minus_minus(A, formsubst(op_bar_eq_gt(x, t), p))"), t445))
}

///|
let spec_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("spec")

///|
/// `spec`
pub fn spec() -> @kernel.Thm {
  spec_c.get()
}

///|
/// spec_var
fn step_91() -> Unit raise {
  let t455 = @simp.simp_tac(@list.List([@fol.assign_triv(), @fol.formsubst_trivial()]))
  let t452 = @drule.match_mp(spec())
  let t449 = @term_syntax.parse_term("V((x : Num))")
  let t454 = @tactics.disch_then(fn(x453 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x451 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x446 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s447 = @tactics.mp_tac(x446)
        fn(x448 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s447(x448)
        }
      })(((x450 : @kernel.Thm) => @bool.spec(t449, x450))(x451))
    })(t452(x453))
  })
  let t456 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t454), t455)
  spec_var_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, op_bar_minus_minus(A, op_bang_bang(x, p)) → op_bar_minus_minus(A, p)"), t456))
}

///|
let spec_var_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("spec_var")

///|
/// `spec_var`
pub fn spec_var() -> @kernel.Thm {
  spec_var_c.get()
}

///|
/// instantiation
fn step_92() -> Unit raise {
  let t512 = @meson.asm_meson_tac(@list.List([axiom_existseq()]))
  let t511 = @simp.simp_tac(@list.List([eximp(), isubst_general()]))
  let t510 = @tactics.exists_tac(@term_syntax.parse_term("op_q_q((x : Num), op_eq_eq_eq(V(x), (v : (Num) -> Term)(x)))"))
  let t509 = @tactics.match_mp_tac(modusponens())
  let t507 = @tactics.asm_tac(@sets.set_tac)(@list.List([]))
  let t508 = @list.List([@tactics.all_tac, @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm(), @class.not_exists_thm(), @fol.valmod_v1()])), t507)])
  let t506 = @tactics.match_mp_tac(exists_imp())
  let t505 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj()]))(modusponens()))
  let t502 = @drule.match_mp(gen())
  let t499 = @term_syntax.parse_term("(x : Num)")
  let t504 = @tactics.disch_then(fn(x503 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x501 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x496 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s497 = @tactics.mp_tac(x496)
        fn(x498 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s497(x498)
        }
      })(((x500 : @kernel.Thm) => @bool.spec(t499, x500))(x501))
    })(t502(x503))
  })
  let t495 = @list.List([@simp.simp_tac(@list.List([@fol.valmod_trivial()])), @tactics.all_tac])
  let t494 = @tactics.subgoal_then(@term_syntax.parse_term("formsubst((v : (Num) -> Term), (p : Form)) == formsubst(op_bar_minus_gt((x : Num), v(x), v), p)"), fn(x491 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s492 = @tactics.subst1_tac(x491)
    fn(x493 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s492(x493)
    }
  })
  let t489 = @meson.asm_meson_tac(@list.List([]))
  let t488 = @simp.asm_simp_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t487 = @simp.rewrite_tac(@list.List([@fol.valmod_v1()]))
  let t490 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t487), @class.cond_cases_tac), t488), t489), @tactics.all_tac])
  let t483 = @meson.asm_meson_tac(@list.List([]))
  let t482 = @simp.asm_rewrite_tac(@list.List([@fol.valmod_v1(), @sets.in_elim_thm()]))
  let t484 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(x : Num)")), t482), t483)
  let t481 = @meson.asm_meson_tac(@list.List([]))
  let t485 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.subset(), @fol.valmod_v1(), @sets.in_elim_thm()])), t481), t484])
  let t480 = @simp.rewrite_tac(@list.List([@sets.psubset_alt()]))
  let t479 = @simp.simp_tac(@list.List([@sets.finite_restrict(), @fol.fv_finite()]))
  let t486 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@sets.card_psubset()), t479), t480), @tactics.conj_tac), t485), @tactics.all_tac])
  let t478 = @simp.asm_rewrite_tac(@list.List([]))
  let t473 = @term_syntax.parse_term("op_bar_minus_gt((x : Num), V(x), (v : (Num) -> Term))")
  let t474 = @list.List([@term_syntax.parse_term("(p : Form)"), t473])
  let t477 = @tactics.first_x_assum(fn(x476 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x470 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s471 = @tactics.mp_tac(x470)
      fn(x472 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s471(x472)
      }
    })(((x475 : @kernel.Thm) => @bool.specl(t474, x475))(x476))
  })
  let t469 = @tactics.repeat_tac(@tactics.strip_tac)
  let t468 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t467 = @simp.rewrite_tac(@list.List([@class.not_imp(), @theorems.left_imp_exists_thm()]))
  let t464 = @simp.gen_rewrite_rule(fn(x463 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x463
  }, @list.List([@class.not_forall_thm()]))
  let t466 = @tactics.first_x_assum(fn(x465 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x460 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s461 = @tactics.mp_tac(x460)
      fn(x462 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s461(x462)
      }
    })(t464(x465))
  })
  let t459 = @simp.asm_simp_tac(@list.List([@fol.formsubst_trivial()]))
  let t458 = @class.asm_cases_tac(@term_syntax.parse_term("∀ x : Num, IN(x, FV((p : Form))) → (v : (Num) -> Term)(x) == V(x)"))
  let t457 = @wf.wf_induct_tac(@term_syntax.parse_term("CARD({(x : Num) | IN(x, FV((p : Form))) && !((v : (Num) -> Term)(x) == V(x))})"))
  let t513 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t457), t458), t459), t466), t467), t468), t469), t477), t478), @tactics.ants_tac), t486), @tactics.ants_tac), t490), t494), t495), t504), t505), t506), @tactics.conj_tac), t508), t509), t510), t511), t512)
  let lemma = @tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ v : (Num) -> Term, (∀ x : Num, ∀ y : Num, IN(x, FV(p)) && IN(y, FV(p)) && IN(x, FVT(v(y))) → x == y && v(x) == V(x)) && op_bar_minus_minus(A, p) → op_bar_minus_minus(A, formsubst(v, p))"), t513)
  let t558 = @meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(x : Num) < (n : Num) && (y : Num) < n → !(x == y + n)")), fv_subset_vars(), @sets.subset()]))
  let t557 = @simp.rewrite_tac(@list.List([@fol.fvt(), @sets.in_sing()]))
  let t559 = @tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t557), t558)
  let t556 = @meson.asm_meson_tac(@list.List([]))
  let t555 = @list.List([@int.arith_tac, @simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @sets.in_elim_thm()]))])
  let t554 = @tactics.match_mp_tac(@class.taut(@term_syntax.parse_term("!(p : Bool) && (q : Bool) → ((r : Bool) || q → p) → (s : Bool)")))
  let t550 = @term_syntax.parse_term("(x : Num) + (n : Num)")
  let t553 = @tactics.first_x_assum(fn(x552 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x547 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s548 = @tactics.mp_tac(x547)
      fn(x549 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s548(x549)
      }
    })(((x551 : @kernel.Thm) => @bool.spec(t550, x551))(x552))
  })
  let t546 = @tactics.repeat_tac(@tactics.disch_tac)
  let t545 = @tactics.x_gen_tac(@term_syntax.parse_term("(y : Num)"))
  let t544 = @simp.rewrite_tac(@list.List([@arith.add_sub(), @fol.fvt()]))
  let t543 = @tactics.x_gen_tac(@term_syntax.parse_term("(x : Num)"))
  let t542 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm(), @sets.forall_in_image()]))
  let t541 = @simp.rewrite_tac(@list.List([@sets.set_rule(@term_syntax.parse_term("{(x : _) | ∃ y : _, IN(y, (s : (_) -> Bool)) && x == (f : (_) -> _)(y)} == IMAGE(f, s)"))]))
  let t560 = @list.List([@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.formsubst_fv(), @fol.fvt(), @sets.in_sing()])), t541), t542), t543), @tactics.disch_tac), t544), t545), t546), t553), t554), @tactics.conj_tac), t555), t556), t559])
  let t540 = @simp.rewrite_tac(@list.List([@fol.fvt()]))
  let t561 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(lemma), t540), @tactics.conj_tac), t560)
  let t537 = @simp.rewrite_tac(@list.List([@trivia.o_def(), @fol.termsubst(), @arith.add_sub(), @class.eta_ax()]))
  let t538 = @tactics.then_tac(@tactics.disch_then(fn(x534 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s535 = @tactics.subst1_tac(x534)
    fn(x536 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s535(x536)
    }
  }), t537)
  let t539 = @list.List([@meson.asm_meson_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("!((x : Num) + (n : Num) < n)"))])), t538])
  let t533 = @simp.rewrite_tac(@list.List([@fol.safe_for(), @fol.fvt(), @sets.in_sing()]))
  let t527 = @drule.part_match(fn(x526 : @kernel.Term) -> @kernel.Term raise {
    @equal.lhs(@kernel.rand(x526))
  }, formsubst_twice_general())
  let t562 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(fn(x532 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    (fn(x531 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x529 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        (fn(x528 : @kernel.Term) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
          (fn(x523 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
            let s524 = @tactics.mp_tac(x523)
            fn(x525 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
              s524(x525)
            }
          })(t527(x528))
        })(@kernel.rand(x529))
      })((fn(x530 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @kernel.Term raise {
        x530.1
      })(x531))
    })(x532)(x532)
  }, t533), @tactics.ants_tac), t539), t561])
  let t522 = @tactics.subgoal_then(@term_syntax.parse_term("formsubst((v : (Num) -> Term), (p : Form)) == formsubst((i : Num) => v(i - (n : Num)), formsubst((i : Num) => V(i + n), p))"), fn(x519 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let s520 = @tactics.subst1_tac(x519)
    fn(x521 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s520(x521)
    }
  })
  let t517 = @simp.rewrite_tac(@list.List([@sets.finite_union(), vars_finite(), @fol.fv_finite()]))
  let t516 = @tactics.match_mp_tac(@fol.setmax_member())
  let t515 = @simp.rewrite_tac(@list.List([@equal.gsym(@sets.in_union()), @arith.lt_suc_le()]))
  let t518 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SUC(SETMAX(UNION(VARS((p : Form)), FV(formsubst((v : (Num) -> Term), p)))))")), t515), t516), t517), @tactics.all_tac])
  let t514 = @tactics.subgoal_then(@term_syntax.parse_term("∃ n : Num, ∀ x : Num, IN(x, VARS((p : Form))) || IN(x, FV(formsubst((v : (Num) -> Term), p))) → x < n"), @tactics.strip_assume_tac)
  let t563 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t514), t518), t522), t562)
  instantiation_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ v : (Num) -> Term, ∀ p : Form, op_bar_minus_minus(A, p) → op_bar_minus_minus(A, formsubst(v, p))"), t563))
}

///|
let instantiation_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("instantiation")

///|
/// `instantiation`
pub fn instantiation() -> @kernel.Thm {
  instantiation_c.get()
}

///|
/// PROVES_MONO
fn step_93() -> Unit raise {
  let t566 = @meson.asm_meson_tac(@list.List([@fol.proves_rules(), @sets.subset()]))
  let t565 = @tactics.match_mp_tac(@fol.proves_induct())
  let t564 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t567 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t564), @tactics.disch_tac), t565), t566)
  proves_mono_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ B : (Form) -> Bool, ∀ p : Form, SUBSET(A, B) && op_bar_minus_minus(A, p) → op_bar_minus_minus(B, p)"), t567))
}

///|
let proves_mono_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("PROVES_MONO")

///|
/// `PROVES_MONO`
pub fn proves_mono() -> @kernel.Thm {
  proves_mono_c.get()
}

///|
/// DEDUCTION_LEMMA
fn step_94() -> Unit raise {
  let t573 = @meson.asm_meson_tac(@list.List([gen_right(), @fol.closed(), @sets.not_in_empty()]))
  let t574 = @meson.meson_tac(@list.List([modusponens(), axiom_distribimp()]))
  let t572 = @meson.meson_tac(@list.List([@fol.proves_rules(), add_assum(), imp_refl()]))
  let t575 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.in_insert()])), t572), t574, t573])
  let t571 = @tactics.x_gen_tac(@term_syntax.parse_term("(r : Form)"))
  let t570 = @tactics.repeat_tac(@tactics.conj_tac)
  let t569 = @tactics.match_mp_tac(@fol.proves_induct())
  let t568 = @simp.rewrite_tac(@list.List([@theorems.imp_conj(), @theorems.right_forall_imp_thm()]))
  let t576 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.once_rewrite_tac(@list.List([@theorems.conj_sym()]))), t568), @tactics.gen_tac), @tactics.disch_tac), t569), t570), t571), t575)
  deduction_lemma_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(INSERT(p, A), q) && closed(p) → op_bar_minus_minus(A, op_minus_minus_gt(p, q))"), t576))
}

///|
let deduction_lemma_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEDUCTION_LEMMA")

///|
/// `DEDUCTION_LEMMA`
pub fn deduction_lemma() -> @kernel.Thm {
  deduction_lemma_c.get()
}

///|
/// DEDUCTION
fn step_95() -> Unit raise {
  let t577 = @meson.meson_tac(@list.List([deduction_lemma(), modusponens(), @sets.in_insert(), @fol.proves_rules(), proves_mono(), @sets.subset()]))
  deduction_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, closed(p) → op_bar_minus_minus(A, op_minus_minus_gt(p, q)) == op_bar_minus_minus(INSERT(p, A), q)"), t577))
}

///|
let deduction_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("DEDUCTION")

///|
/// `DEDUCTION`
pub fn deduction() -> @kernel.Thm {
  deduction_c.get()
}

///|
/// eq_trans
fn step_96() -> Unit raise {
  let t578 = @meson.meson_tac(@list.List([axiom_predcong(), modusponens(), imp_swap(), axiom_eqrefl(), imp_trans(), eq_sym()]))
  eq_trans_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_minus_minus_gt(op_eq_eq_eq(t, u), op_eq_eq_eq(s, u))))"), t578))
}

///|
let eq_trans_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_trans")

///|
/// `eq_trans`
pub fn eq_trans() -> @kernel.Thm {
  eq_trans_c.get()
}

///|
/// spec_right
fn step_97() -> Unit raise {
  let t579 = @meson.meson_tac(@list.List([imp_trans(), ispec()]))
  spec_right_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ p : Form, ∀ q : Form, ∀ x : Num, op_bar_minus_minus(A, op_minus_minus_gt(p, op_bang_bang(x, q))) → op_bar_minus_minus(A, op_minus_minus_gt(p, formsubst(op_bar_eq_gt(x, (t : Term)), q)))"), t579))
}

///|
let spec_right_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("spec_right")

///|
/// `spec_right`
pub fn spec_right() -> @kernel.Thm {
  spec_right_c.get()
}

///|
/// eq_trans_rule
fn step_98() -> Unit raise {
  let t580 = @meson.meson_tac(@list.List([modusponens(), eq_trans()]))
  eq_trans_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(t, u)) → op_bar_minus_minus(A, op_eq_eq_eq(s, u))"), t580))
}

///|
let eq_trans_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_trans_rule")

///|
/// `eq_trans_rule`
pub fn eq_trans_rule() -> @kernel.Thm {
  eq_trans_rule_c.get()
}

///|
/// eq_sym_rule
fn step_99() -> Unit raise {
  let t581 = @meson.meson_tac(@list.List([modusponens(), eq_sym()]))
  eq_sym_rule_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) == op_bar_minus_minus(A, op_eq_eq_eq(t, s))"), t581))
}

///|
let eq_sym_rule_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_sym_rule")

///|
/// `eq_sym_rule`
pub fn eq_sym_rule() -> @kernel.Thm {
  eq_sym_rule_c.get()
}

///|
/// allimp
fn step_100() -> Unit raise {
  let t582 = @meson.meson_tac(@list.List([axiom_allimp(), modusponens(), gen()]))
  allimp_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_minus_minus_gt(p, q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_bang_bang(x, p), op_bang_bang(x, q)))"), t582))
}

///|
let allimp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("allimp")

///|
/// `allimp`
pub fn allimp() -> @kernel.Thm {
  allimp_c.get()
}

///|
/// alliff
fn step_101() -> Unit raise {
  let t583 = @meson.meson_tac(@list.List([allimp(), iff_imp1(), iff_imp2(), imp_antisym()]))
  alliff_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) → op_bar_minus_minus(A, op_lt_minus_gt(op_bang_bang(x, p), op_bang_bang(x, q)))"), t583))
}

///|
let alliff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("alliff")

///|
/// `alliff`
pub fn alliff() -> @kernel.Thm {
  alliff_c.get()
}

///|
/// exiff
fn step_102() -> Unit raise {
  let t584 = @meson.meson_tac(@list.List([eximp(), iff_imp1(), iff_imp2(), imp_antisym()]))
  exiff_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_lt_minus_gt(p, q)) → op_bar_minus_minus(A, op_lt_minus_gt(op_q_q(x, p), op_q_q(x, q)))"), t584))
}

///|
let exiff_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exiff")

///|
/// `exiff`
pub fn exiff() -> @kernel.Thm {
  exiff_c.get()
}

///|
/// cong_suc
fn step_103() -> Unit raise {
  let t585 = @meson.meson_tac(@list.List([modusponens(), axiom_funcong()]))
  cong_suc_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) → op_bar_minus_minus(A, op_eq_eq_eq(Suc(s), Suc(t)))"), t585))
}

///|
let cong_suc_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_suc")

///|
/// `cong_suc`
pub fn cong_suc() -> @kernel.Thm {
  cong_suc_c.get()
}

///|
/// cong_add
fn step_104() -> Unit raise {
  let t586 = @meson.meson_tac(@list.List([modusponens(), axiom_funcong()]))
  cong_add_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(u, v)) → op_bar_minus_minus(A, op_eq_eq_eq(op_plus_plus(s, u), op_plus_plus(t, v)))"), t586))
}

///|
let cong_add_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_add")

///|
/// `cong_add`
pub fn cong_add() -> @kernel.Thm {
  cong_add_c.get()
}

///|
/// cong_mul
fn step_105() -> Unit raise {
  let t587 = @meson.meson_tac(@list.List([modusponens(), axiom_funcong()]))
  cong_mul_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(u, v)) → op_bar_minus_minus(A, op_eq_eq_eq(op_star_star(s, u), op_star_star(t, v)))"), t587))
}

///|
let cong_mul_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_mul")

///|
/// `cong_mul`
pub fn cong_mul() -> @kernel.Thm {
  cong_mul_c.get()
}

///|
/// cong_eq
fn step_106() -> Unit raise {
  let t589 = @meson.asm_meson_tac(@list.List([modusponens(), axiom_predcong(), eq_sym()]))
  let t588 = @tactics.match_mp_tac(imp_antisym())
  let t590 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t588), t589)
  cong_eq_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(u, v)) → op_bar_minus_minus(A, op_lt_minus_gt(op_eq_eq_eq(s, u), op_eq_eq_eq(t, v)))"), t590))
}

///|
let cong_eq_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_eq")

///|
/// `cong_eq`
pub fn cong_eq() -> @kernel.Thm {
  cong_eq_c.get()
}

///|
/// cong_le
fn step_107() -> Unit raise {
  let t592 = @meson.asm_meson_tac(@list.List([modusponens(), axiom_predcong(), eq_sym()]))
  let t591 = @tactics.match_mp_tac(imp_antisym())
  let t593 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t591), t592)
  cong_le_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(u, v)) → op_bar_minus_minus(A, op_lt_minus_gt(op_lt_lt_eq(s, u), op_lt_lt_eq(t, v)))"), t593))
}

///|
let cong_le_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_le")

///|
/// `cong_le`
pub fn cong_le() -> @kernel.Thm {
  cong_le_c.get()
}

///|
/// cong_lt
fn step_108() -> Unit raise {
  let t595 = @meson.asm_meson_tac(@list.List([modusponens(), axiom_predcong(), eq_sym()]))
  let t594 = @tactics.match_mp_tac(imp_antisym())
  let t596 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t594), t595)
  cong_lt_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ s : Term, ∀ t : Term, ∀ u : Term, ∀ v : Term, op_bar_minus_minus(A, op_eq_eq_eq(s, t)) && op_bar_minus_minus(A, op_eq_eq_eq(u, v)) → op_bar_minus_minus(A, op_lt_minus_gt(op_lt_lt(s, u), op_lt_lt(t, v)))"), t596))
}

///|
let cong_lt_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("cong_lt")

///|
/// `cong_lt`
pub fn cong_lt() -> @kernel.Thm {
  cong_lt_c.get()
}

///|
/// iexists
fn step_109() -> Unit raise {
  let t604 = @meson.meson_tac(@list.List([not_not(), iff_imp2()]))
  let t603 = @simp.rewrite_tac(@list.List([@fol.formsubst()]))
  let t602 = @simp.rewrite_tac(@list.List([contrapos_eq(), ispec()]))
  let t600 = @term_syntax.parse_term("Not(formsubst(op_bar_eq_gt((x : Num), (t : Term)), Not((p : Form))))")
  let t601 = @tactics.trans_tac(imp_trans())(t600)
  let t599 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([axiom_exists(), iff_imp2()]))])
  let t597 = @term_syntax.parse_term("Not(op_bang_bang((x : Num), Not((p : Form))))")
  let t598 = @tactics.trans_tac(imp_trans())(t597)
  let t605 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t598), @tactics.conj_tac), t599), t601), t602), t603), t604)
  iexists_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ t : Term, ∀ p : Form, op_bar_minus_minus(A, op_minus_minus_gt(formsubst(op_bar_eq_gt(x, t), p), op_q_q(x, p)))"), t605))
}

///|
let iexists_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("iexists")

///|
/// `iexists`
pub fn iexists() -> @kernel.Thm {
  iexists_c.get()
}

///|
/// exists_intro
fn step_110() -> Unit raise {
  let t606 = @meson.meson_tac(@list.List([iexists(), modusponens()]))
  exists_intro_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ t : Term, ∀ p : Form, op_bar_minus_minus(A, formsubst(op_bar_eq_gt(x, t), p)) → op_bar_minus_minus(A, op_q_q(x, p))"), t606))
}

///|
let exists_intro_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("exists_intro")

///|
/// `exists_intro`
pub fn exists_intro() -> @kernel.Thm {
  exists_intro_c.get()
}

///|
/// impex
fn step_111() -> Unit raise {
  let t613 = @meson.meson_tac(@list.List([axiom_exists(), iff_imp1()]))
  let t612 = @simp.asm_simp_tac(@list.List([contrapos_eq(), axiom_impall(), @fol.fv()]))
  let t610 = @term_syntax.parse_term("Not(op_bang_bang((x : Num), Not((p : Form))))")
  let t611 = @tactics.trans_tac(imp_trans())(t610)
  let t609 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([not_not(), iff_imp1()]))])
  let t607 = @term_syntax.parse_term("Not(Not((p : Form)))")
  let t608 = @tactics.trans_tac(imp_trans())(t607)
  let t614 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t608), @tactics.conj_tac), t609), t611), t612), t613)
  impex_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, !IN(x, FV(p)) → op_bar_minus_minus(A, op_minus_minus_gt(op_q_q(x, p), p))"), t614))
}

///|
let impex_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("impex")

///|
/// `impex`
pub fn impex() -> @kernel.Thm {
  impex_c.get()
}

///|
/// ichoose
fn step_112() -> Unit raise {
  let t631 = @simp.asm_simp_tac(@list.List([impex()]))
  let t630 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.imp_conj_alt()]))(imp_trans()))
  let t627 = @drule.match_mp(eximp())
  let t624 = @term_syntax.parse_term("(x : Num)")
  let t629 = @tactics.disch_then(fn(x628 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x626 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      (fn(x621 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
        let s622 = @tactics.mp_tac(x621)
        fn(x623 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
          s622(x623)
        }
      })(((x625 : @kernel.Thm) => @bool.spec(t624, x625))(x626))
    })(t627(x628))
  })
  let t618 = @drule.match_mp(spec_var())
  let t620 = @tactics.first_assum(fn(x619 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x615 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
      let s616 = @tactics.mp_tac(x615)
      fn(x617 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s616(x617)
      }
    })(t618(x619))
  })
  let t632 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t620), t629), t630), t631)
  ichoose_c.set(@tactics.prove(@term_syntax.parse_term("∀ A : (Form) -> Bool, ∀ x : Num, ∀ p : Form, ∀ q : Form, op_bar_minus_minus(A, op_bang_bang(x, op_minus_minus_gt(p, q))) && !IN(x, FV(q)) → op_bar_minus_minus(A, op_minus_minus_gt(op_q_q(x, p), q))"), t632))
}

///|
let ichoose_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("ichoose")

///|
/// `ichoose`
pub fn ichoose() -> @kernel.Thm {
  ichoose_c.get()
}

///|
/// eq_trans_imp
fn step_113() -> Unit raise {
  let t633 = @meson.meson_tac(@list.List([axiom_predcong(), modusponens()]))
  eq_trans_imp_c.set(@tactics.prove(@term_syntax.parse_term("op_bar_minus_minus((A : (Form) -> Bool), op_eq_eq_eq((s : Term), (s' : Term))) && op_bar_minus_minus(A, op_eq_eq_eq((t : Term), (t' : Term))) → op_bar_minus_minus(A, op_minus_minus_gt(op_eq_eq_eq(s, t), op_eq_eq_eq(s', t')))"), t633))
}

///|
let eq_trans_imp_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("eq_trans_imp")

///|
/// `eq_trans_imp`
pub fn eq_trans_imp() -> @kernel.Thm {
  eq_trans_imp_c.get()
}

///|
/// fv_theorems
fn step_114() -> Unit raise {
  fv_theorems_c.set(Ref::{ val: @list.List([@fol.fv(), @arithprov.fv_axiom(), @tarski.fv_diagonalize(), @definability.fv_divides(), @fol.fv_finite(), @tarski.fv_fixpoint(), @arithprov.fv_form(), @arithprov.fv_form1(), @arithprov.fv_freeform(), @arithprov.fv_freeform1(), @arithprov.fv_freeterm(), @arithprov.fv_freeterm1(), @tarski.fv_gnumeral(), @tarski.fv_gnumeral1(), @tarski.fv_gnumeral1_p(), @godel.fv_gsentence(), @godel.fv_hsentence(), @definability.fv_prime(), @definability.fv_primepow(), @definability.fv_primrec(), @definability.fv_primrecstep(), @arithprov.fv_prov(), @arithprov.fv_prov1(), @tarski.fv_qdiag(), @fol.fv_qsubst(), @definability.fv_rtc(), @definability.fv_rtcp(), fv_subset_vars(), @arithprov.fv_term(), @arithprov.fv_term1(), @fol.fvt(), @fol.fvt_numeral()]) })
}

///|
let fv_theorems_c : @lib.Cell[Ref[@list.List[@kernel.Thm]]] = @lib.Cell::new("fv_theorems")

///|
/// `fv_theorems`
pub fn fv_theorems() -> Ref[@list.List[@kernel.Thm]] {
  fv_theorems_c.get()
}

///|
/// `IN_FV_RULE`
pub fn in_fv_rule(x634 : @list.List[@kernel.Thm], x635 : @kernel.Term) -> @kernel.Thm raise {
  let ths = x634
  let tm = x635
  try {
    @bool.eqt_elim(@equal.thenc(@simp.gen_rewrite_conv(fn(x636 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
      let s637 = @equal.top_depth_conv(x636)
      fn(x638 : @kernel.Term) -> @kernel.Thm raise {
        s637(x638)
      }
    }, (@list.List([@sets.in_union(), @sets.in_delete(), @sets.not_in_empty(), @sets.in_insert()])).concat(ths.concat(fv_theorems().val))), @calc_num.num_reduce_conv)(tm))
  } catch {
    Failure(_) => @kernel.assume_rule(tm)
    e => raise e
  }
}

///|
/// `SAFE_FOR_RULE`
pub fn safe_for_rule(x639 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x639
  try {
    @drule.part_match(fn(x640 : @kernel.Term) -> @kernel.Term raise {
      x640
    }, @fol.safe_for_v())(tm)
  } catch {
    Failure(_) => {
      try {
        let th1 = @drule.part_match(@equal.lhand, @fol.safe_for_assign())(tm)
        let th2 = in_fv_rule(@list.List([]), @kernel.rand(@kernel.concl(th1)))
        @kernel.eq_mp(@equal.sym(th1), th2)
      } catch {
        Failure(_) => {
          let th1_1 = @drule.part_match(@kernel.rand, @fol.safe_for_valmod())(tm)
          let (l, r) = @basics.dest_conj(@equal.lhand(@kernel.concl(th1_1)))
          let t641 = in_fv_rule(@list.List([]), r)
          let th2_1 = @bool.conj(safe_for_rule(l), t641)
          @bool.mp(th1_1, th2_1)
        }
        e => raise e
      }
    }
    e => raise e
  }
}

///|
/// VALMOD_CONV
fn step_115() -> Unit raise {
  valmod_conv_c.set(@equal.thenc(@simp.gen_rewrite_conv(fn(x642 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    let s643 = @equal.top_depth_conv(x642)
    fn(x644 : @kernel.Term) -> @kernel.Thm raise {
      s643(x644)
    }
  }, @list.List([@fol.assign_v1(), @fol.valmod_v1()])), @calc_num.num_reduce_conv))
}

///|
let valmod_conv_c : @lib.Cell[@equal.Conv] = @lib.Cell::new("VALMOD_CONV")

///|
/// `VALMOD_CONV`
pub fn valmod_conv(x : @kernel.Term) -> @kernel.Thm raise {
  (valmod_conv_c.get())(x)
}

///|
/// TERMSUBST_NUMERAL
fn step_116() -> Unit raise {
  let t645 = @simp.simp_tac(@list.List([@fol.termsubst_trivial(), @fol.fvt_numeral(), @sets.not_in_empty()]))
  termsubst_numeral_c.set(@tactics.prove(@term_syntax.parse_term("∀ v : (Num) -> Term, ∀ n : Num, termsubst(v, numeral(n)) == numeral(n)"), t645))
}

///|
let termsubst_numeral_c : @lib.Cell[@kernel.Thm] = @lib.Cell::new("TERMSUBST_NUMERAL")

///|
/// `TERMSUBST_NUMERAL`
pub fn termsubst_numeral() -> @kernel.Thm {
  termsubst_numeral_c.get()
}

///|
/// `TERMSUBST_CONV`
pub fn termsubst_conv(x646 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x646
  let t654 = @equal.binop_conv(termsubst_conv)
  let t655 = @equal.thenc(@simp.gen_rewrite_conv(fn(x653 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x653
  }, @list.List([@lib.funpow(3, @bool.conjunct2, @fol.termsubst())])), t654)
  let t651 = @equal.rand_conv(termsubst_conv)
  let t652 = @equal.thenc(@simp.gen_rewrite_conv(fn(x650 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x650
  }, @list.List([@lib.el(2, @bool.conjuncts_rule(@fol.termsubst()))])), t651)
  let t649 = @equal.thenc(@simp.gen_rewrite_conv(fn(x648 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x648
  }, @list.List([@lib.el(1, @bool.conjuncts_rule(@fol.termsubst()))])), valmod_conv)
  @equal.orelsec(@equal.orelsec(@equal.orelsec(@simp.gen_rewrite_conv(fn(x647 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x647
  }, @list.List([@bool.conj(termsubst_numeral(), @bool.conjunct1(@fol.termsubst()))])), t649), t652), t655)(tm)
}

///|
/// `FORMSUBST_CONV`
pub fn formsubst_conv(x656 : @kernel.Term) -> @kernel.Thm raise {
  let tm = x656
  let t676 = @equal.thenc(fn(x673 : @kernel.Term) -> @kernel.Thm raise {
    let tm_1 = x673
    let th = try {
      @drule.part_match(fn(x674 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhand(@kernel.rand(x674))
      }, @bool.conjunct1(@fol.formsubst_safe_for()))(tm_1)
    } catch {
      Failure(_) => @drule.part_match(fn(x675 : @kernel.Term) -> @kernel.Term raise {
        @equal.lhand(@kernel.rand(x675))
      }, @bool.conjunct2(@fol.formsubst_safe_for()))(tm_1)
      e => raise e
    }
    @bool.mp(th, safe_for_rule(@equal.lhand(@kernel.concl(th))))
  }, @equal.rand_conv(formsubst_conv))
  let t671 = @equal.binop_conv(formsubst_conv)
  let t668 = @lib.el(9, @bool.conjuncts_rule(@fol.formsubst()))
  let t669 = @lib.el(8, @bool.conjuncts_rule(@fol.formsubst()))
  let t670 = @lib.el(7, @bool.conjuncts_rule(@fol.formsubst()))
  let t672 = @equal.thenc(@simp.gen_rewrite_conv(fn(x667 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x667
  }, @list.List([@lib.el(6, @bool.conjuncts_rule(@fol.formsubst())), t670, t669, t668])), t671)
  let t665 = @equal.rand_conv(formsubst_conv)
  let t666 = @equal.thenc(@simp.gen_rewrite_conv(fn(x664 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x664
  }, @list.List([@lib.el(5, @bool.conjuncts_rule(@fol.formsubst()))])), t665)
  let t662 = @equal.binop_conv(termsubst_conv)
  let t660 = @lib.el(4, @bool.conjuncts_rule(@fol.formsubst()))
  let t661 = @lib.el(3, @bool.conjuncts_rule(@fol.formsubst()))
  let t663 = @equal.thenc(@simp.gen_rewrite_conv(fn(x659 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x659
  }, @list.List([@lib.el(2, @bool.conjuncts_rule(@fol.formsubst())), t661, t660])), t662)
  let t658 = @lib.el(1, @bool.conjuncts_rule(@fol.formsubst()))
  @equal.orelsec(@equal.orelsec(@equal.orelsec(@equal.orelsec(@simp.gen_rewrite_conv(fn(x657 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) raise {
    x657
  }, @list.List([@lib.el(0, @bool.conjuncts_rule(@fol.formsubst())), t658])), t663), t666), t672), t676)(tm)
}

///|
/// `spec_var_rule`
pub fn spec_var_rule(x677 : @kernel.Thm) -> @kernel.Thm raise {
  let th = x677
  @drule.match_mp(spec_var())(th)
}

///|
/// spec_all_rule
fn step_117() -> Unit raise {
  spec_all_rule_c.set((x678 : @kernel.Thm) => @lib.repeat(spec_var_rule, x678))
}

///|
let spec_all_rule_c : @lib.Cell[(@kernel.Thm) -> @kernel.Thm raise] = @lib.Cell::new("spec_all_rule")

///|
/// `spec_all_rule`
pub fn spec_all_rule(x : @kernel.Thm) -> @kernel.Thm raise {
  (spec_all_rule_c.get())(x)
}

///|
/// `instantiate_rule`
pub fn instantiate_rule(x679 : @list.List[(@kernel.Term, Int64)], x680 : @kernel.Thm) -> @kernel.Thm raise {
  let ilist = x679
  let th = x680
  let v_tm = @term_syntax.parse_term("(op_bar_minus_gt : (Num, Term, (Num) -> Term, Num) -> Term)")
  let v_1 = @lib.itlist(fn(x681 : (@kernel.Term, Int64), x682 : @kernel.Term) -> @kernel.Term raise {
    let (t, x) = x681
    let v = x682
    @kernel.mk_comb(@kernel.mk_comb(@kernel.mk_comb(v_tm, @nums.mk_small_numeral(x)), t), v)
  }, ilist, @term_syntax.parse_term("V"))
  let t683 = @bool.spec(v_1, @drule.match_mp(instantiation())(th))
  @equal.conv_rule(@equal.rand_conv(formsubst_conv), t683)
}

///|
/// `specl_rule`
pub fn specl_rule(x684 : @list.List[@kernel.Term], x685 : @kernel.Thm) -> @kernel.Thm raise {
  let tms = x684
  let th = x685
  let t688 = @kernel.rand(@kernel.concl(th))
  let t686 = @term_syntax.parse_term("op_bang_bang")
  let avs = @lib.striplist((x687 : @kernel.Term) => @basics.dest_binop(t686, x687), t688)
  let vs = @lib.chop_list(@lib.length(tms), avs).0
  let ilist = @lib.map2(fn(x689 : @kernel.Term, x690 : @kernel.Term) -> (@kernel.Term, Int64) raise {
    let t = x689
    let v = x690
    (t, @nums.dest_small_numeral(v))
  }, tms, vs)
  instantiate_rule(ilist, @lib.funpow(@lib.length(vs), spec_var_rule, th))
}

///|
/// `spec_rule`
pub fn spec_rule(x691 : @kernel.Term, x692 : @kernel.Thm) -> @kernel.Thm raise {
  let t = x691
  let th = x692
  specl_rule(@list.List([t]), th)
}

///|
/// `gen_rule`
pub fn gen_rule(x693 : Int64, x694 : @kernel.Thm) -> @kernel.Thm raise {
  let t = x693
  let th = x694
  let t695 = @drule.match_mp(gen())(th)
  @bool.spec(@nums.mk_small_numeral(t), t695)
}

///|
/// `gens_tac`
pub fn gens_tac(x696 : @list.List[Int64], x697 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise {
  let ns = x696
  let (asl, w) = x697
  let (avs, bod) = @lib.nsplit(@basics.dest_forall, ns, w)
  let t699 = @term_syntax.parse_term("V")
  let nvs = @lib.map(fn(x701 : Int64) -> @kernel.Term raise {
    ((x700 : @kernel.Term) => @lib.curry(fn(x698 : (@kernel.Term, @kernel.Term)) -> @kernel.Term raise {
      @kernel.mk_comb(x698.0, x698.1)
    }, t699, x700))(@nums.mk_small_numeral(x701))
  }, ns)
  let bod_p = @basics.subst(@lib.zip(nvs, avs), bod)
  let t702 = @kernel.assume_rule(bod_p)
  let th = @bool.genl(avs, instantiate_rule(@lib.zip(avs, ns), t702))
  @tactics.match_mp_tac(@bool.disch_all(th))((asl, w))
}

///|
/// `gen_tac`
pub fn gen_tac(x703 : Int64) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> @tactics.Goalstate raise) raise {
  let n = x703
  (x705 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => gens_tac(@list.List([n]), x705)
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
}
