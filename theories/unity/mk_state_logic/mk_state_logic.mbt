// Translated from upstream Unity/mk_state_logic.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Unity/mk_state_logic")

///|
/// FALSE_def
fn step_1() -> Unit raise {
  thm_store.set("FALSE_def", @pair.new_definition(@term_syntax.parse_term("(False : (A) -> Bool) == ((s : A) => false)")))
}

///|
/// `FALSE_def`
pub fn false_def() -> @kernel.Thm {
  thm_store.get("FALSE_def")
}

///|
/// TRUE_def
fn step_2() -> Unit raise {
  thm_store.set("TRUE_def", @pair.new_definition(@term_syntax.parse_term("(True : (A) -> Bool) == ((s : A) => true)")))
}

///|
/// `TRUE_def`
pub fn true_def() -> @kernel.Thm {
  thm_store.get("TRUE_def")
}

///|
/// NOT_def1
fn step_3() -> Unit raise {
  thm_store.set("NOT_def1", @pair.new_definition(@term_syntax.parse_term("(Not : ((A) -> Bool, A) -> Bool)((p : (A) -> Bool)) == ((s : A) => !p(s))")))
}

///|
/// `NOT_def1`
pub fn not_def1() -> @kernel.Thm {
  thm_store.get("NOT_def1")
}

///|
/// NOT_def2
fn step_4() -> Unit raise {
  thm_store.set("NOT_def2", @pair.new_definition(@term_syntax.parse_term("(op_tilde_star : ((A) -> Bool, A) -> Bool)((p : (A) -> Bool)) == ((s : A) => !p(s))")))
}

///|
/// `NOT_def2`
pub fn not_def2() -> @kernel.Thm {
  thm_store.get("NOT_def2")
}

///|
/// AND_def
fn step_5() -> Unit raise {
  thm_store.set("AND_def", @aux_definitions.new_infix_definition("/\\*", "/\\", @term_syntax.parse_term("(op_slash_bslash_star : ((A) -> Bool, (A) -> Bool, A) -> Bool)((p : (A) -> Bool), (q : (A) -> Bool)) == ((s : A) => p(s) && q(s))"), @aux_definitions.op_fix()))
}

///|
/// `AND_def`
pub fn and_def() -> @kernel.Thm {
  thm_store.get("AND_def")
}

///|
/// OR_def
fn step_6() -> Unit raise {
  thm_store.set("OR_def", @aux_definitions.new_infix_definition("\\/*", "\\/", @term_syntax.parse_term("(op_bslash_slash_star : ((A) -> Bool, (A) -> Bool, A) -> Bool)((p : (A) -> Bool), (q : (A) -> Bool)) == ((s : A) => p(s) || q(s))"), @aux_definitions.op_fix()))
}

///|
/// `OR_def`
pub fn or_def() -> @kernel.Thm {
  thm_store.get("OR_def")
}

///|
/// FORALL_def
fn step_7() -> Unit raise {
  thm_store.set("FORALL_def", @aux_definitions.new_binder_definition(@term_syntax.parse_term("(op_bang_star : ((B, A) -> Bool, A) -> Bool)((P : (B, A) -> Bool)) == ((s : A) => ∀ x : B, P(x, s))"), "!*"))
}

///|
/// `FORALL_def`
pub fn forall_def() -> @kernel.Thm {
  thm_store.get("FORALL_def")
}

///|
/// EXISTS_def
fn step_8() -> Unit raise {
  thm_store.set("EXISTS_def", @aux_definitions.new_binder_definition(@term_syntax.parse_term("(op_q_star : ((B, A) -> Bool, A) -> Bool)((P : (B, A) -> Bool)) == ((s : A) => ∃ x : B, P(x, s))"), "?*"))
}

///|
/// `EXISTS_def`
pub fn exists_def() -> @kernel.Thm {
  thm_store.get("EXISTS_def")
}

///|
/// CHOICE_def
fn step_9() -> Unit raise {
  thm_store.set("CHOICE_def", @aux_definitions.new_binder_definition(@term_syntax.parse_term("(op_at_star : ((B, A) -> Bool, A) -> B)((P : (B, A) -> Bool)) == ((s : A) => select((x : B) => P(x, s)))"), "@*"))
}

///|
/// `CHOICE_def`
pub fn choice_def() -> @kernel.Thm {
  thm_store.get("CHOICE_def")
}

///|
/// IMPLIES_def
fn step_10() -> Unit raise {
  thm_store.set("IMPLIES_def", @aux_definitions.new_infix_definition("==>*", "==>", @term_syntax.parse_term("(op_eq_eq_gt_star : ((A) -> Bool, (A) -> Bool, A) -> Bool)((p : (A) -> Bool), (q : (A) -> Bool)) == ((s : A) => p(s) → q(s))"), @aux_definitions.op_fix()))
}

///|
/// `IMPLIES_def`
pub fn implies_def() -> @kernel.Thm {
  thm_store.get("IMPLIES_def")
}

///|
/// LESS_def
fn step_11() -> Unit raise {
  thm_store.set("LESS_def", @aux_definitions.new_infix_definition("<*", "<", @term_syntax.parse_term("(op_lt_star : ((A) -> Num, (A) -> Num, A) -> Bool)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) < q(s))"), @aux_definitions.op_fix()))
}

///|
/// `LESS_def`
pub fn less_def() -> @kernel.Thm {
  thm_store.get("LESS_def")
}

///|
/// GREATER_def
fn step_12() -> Unit raise {
  thm_store.set("GREATER_def", @aux_definitions.new_infix_definition(">*", ">", @term_syntax.parse_term("(op_gt_star : ((A) -> Num, (A) -> Num, A) -> Bool)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) > q(s))"), @aux_definitions.op_fix()))
}

///|
/// `GREATER_def`
pub fn greater_def() -> @kernel.Thm {
  thm_store.get("GREATER_def")
}

///|
/// LESS_EQ_def
fn step_13() -> Unit raise {
  thm_store.set("LESS_EQ_def", @aux_definitions.new_infix_definition("<=*", "<=", @term_syntax.parse_term("(op_lt_eq_star : ((A) -> Num, (A) -> Num, A) -> Bool)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) <= q(s))"), @aux_definitions.op_fix()))
}

///|
/// `LESS_EQ_def`
pub fn less_eq_def() -> @kernel.Thm {
  thm_store.get("LESS_EQ_def")
}

///|
/// GREATER_EQ_def
fn step_14() -> Unit raise {
  thm_store.set("GREATER_EQ_def", @aux_definitions.new_infix_definition(">=*", ">=", @term_syntax.parse_term("(op_gt_eq_star : ((A) -> Num, (A) -> Num, A) -> Bool)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) >= q(s))"), @aux_definitions.op_fix()))
}

///|
/// `GREATER_EQ_def`
pub fn greater_eq_def() -> @kernel.Thm {
  thm_store.get("GREATER_EQ_def")
}

///|
/// EQ_def
fn step_15() -> Unit raise {
  thm_store.set("EQ_def", @aux_definitions.new_infix_definition("=*", "=", @term_syntax.parse_term("(op_eq_star : ((A) -> B, (A) -> B, A) -> Bool)((p : (A) -> B), (q : (A) -> B)) == ((s : A) => p(s) == q(s))"), @aux_definitions.op_fix()))
}

///|
/// `EQ_def`
pub fn eq_def() -> @kernel.Thm {
  thm_store.get("EQ_def")
}

///|
/// NEQ_def
fn step_16() -> Unit raise {
  thm_store.set("NEQ_def", @aux_definitions.new_infix_definition("<>*", "=", @term_syntax.parse_term("(op_lt_gt_star : ((A) -> B, (A) -> B, A) -> Bool)((p : (A) -> B), (q : (A) -> B)) == ((s : A) => !(p(s) == q(s)))"), @aux_definitions.op_fix()))
}

///|
/// `NEQ_def`
pub fn neq_def() -> @kernel.Thm {
  thm_store.get("NEQ_def")
}

///|
/// GE_def
fn step_17() -> Unit raise {
  thm_store.set("GE_def", @aux_definitions.new_infix_definition("=>*", "<=>", @term_syntax.parse_term("(op_eq_gt_star : ((A) -> Bool, (A) -> B, (A) -> B, A) -> B)((p : (A) -> Bool), (r1 : (A) -> B), (r2 : (A) -> B)) == ((s : A) => if p(s) { r1(s) } else { r2(s) })"), @aux_definitions.op_fix()))
}

///|
/// `GE_def`
pub fn ge_def() -> @kernel.Thm {
  thm_store.get("GE_def")
}

///|
/// PLUS_def
fn step_18() -> Unit raise {
  thm_store.set("PLUS_def", @aux_definitions.new_infix_definition("+*", "+", @term_syntax.parse_term("(op_plus_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) + q(s))"), @aux_definitions.op_fix()))
}

///|
/// `PLUS_def`
pub fn plus_def() -> @kernel.Thm {
  thm_store.get("PLUS_def")
}

///|
/// SUB_def
fn step_19() -> Unit raise {
  thm_store.set("SUB_def", @aux_definitions.new_infix_definition("-*", "-", @term_syntax.parse_term("(op_minus_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) - q(s))"), @aux_definitions.op_fix()))
}

///|
/// `SUB_def`
pub fn sub_def() -> @kernel.Thm {
  thm_store.get("SUB_def")
}

///|
/// MUL_def
fn step_20() -> Unit raise {
  thm_store.set("MUL_def", @aux_definitions.new_infix_definition("**", "*", @term_syntax.parse_term("(op_star_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => p(s) * q(s))"), @aux_definitions.op_fix()))
}

///|
/// `MUL_def`
pub fn mul_def() -> @kernel.Thm {
  thm_store.get("MUL_def")
}

///|
/// SUC_def
fn step_21() -> Unit raise {
  thm_store.set("SUC_def", @pair.new_definition(@term_syntax.parse_term("(Suc : ((A) -> Num, A) -> Num)((p : (A) -> Num)) == ((s : A) => SUC(p(s)))")))
}

///|
/// `SUC_def`
pub fn suc_def() -> @kernel.Thm {
  thm_store.get("SUC_def")
}

///|
/// PRE_def
fn step_22() -> Unit raise {
  thm_store.set("PRE_def", @pair.new_definition(@term_syntax.parse_term("(Pre : ((A) -> Num, A) -> Num)((p : (A) -> Num)) == ((s : A) => PRE(p(s)))")))
}

///|
/// `PRE_def`
pub fn pre_def() -> @kernel.Thm {
  thm_store.get("PRE_def")
}

///|
/// MOD_def
fn step_23() -> Unit raise {
  thm_store.set("MOD_def", @aux_definitions.new_infix_definition("%*", "MOD", @term_syntax.parse_term("(op_pct_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => MOD(p(s), q(s)))"), @aux_definitions.op_fix()))
}

///|
/// `MOD_def`
pub fn mod_def() -> @kernel.Thm {
  thm_store.get("MOD_def")
}

///|
/// DIV_def
fn step_24() -> Unit raise {
  thm_store.set("DIV_def", @aux_definitions.new_infix_definition("/*", "/", @term_syntax.parse_term("(op_slash_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => DIV(p(s), q(s)))"), @aux_definitions.op_fix()))
}

///|
/// `DIV_def`
pub fn div_def() -> @kernel.Thm {
  thm_store.get("DIV_def")
}

///|
/// EXP_def
fn step_25() -> Unit raise {
  thm_store.set("EXP_def", @aux_definitions.new_infix_definition("***", "EXP", @term_syntax.parse_term("(op_star_star_star : ((A) -> Num, (A) -> Num, A) -> Num)((p : (A) -> Num), (q : (A) -> Num)) == ((s : A) => EXP(p(s), q(s)))"), @aux_definitions.op_fix()))
}

///|
/// `EXP_def`
pub fn exp_def() -> @kernel.Thm {
  thm_store.get("EXP_def")
}

///|
/// IND_def
fn step_26() -> Unit raise {
  thm_store.set("IND_def", @aux_definitions.new_infix_definition("Ind", "o", @term_syntax.parse_term("(Ind : ((A, B) -> C, (A) -> B, A) -> C)((a : (A, B) -> C), (i : (A) -> B)) == ((s : A) => a(s, i(s)))"), @aux_definitions.op_fix()))
}

///|
/// `IND_def`
pub fn ind_def() -> @kernel.Thm {
  thm_store.get("IND_def")
}

///|
/// FORALL_LE_def
fn step_27() -> Unit raise {
  thm_store.set("FORALL_LE_def", @pair.new_definition(@term_syntax.parse_term("(op_bang_lt_eq_star : ((Num, A) -> Bool, Num, A) -> Bool)((P : (Num, A) -> Bool), (m : Num)) == ((s : A) => ∀ i : Num, i <= m → P(i, s))")))
}

///|
/// `FORALL_LE_def`
pub fn forall_le_def() -> @kernel.Thm {
  thm_store.get("FORALL_LE_def")
}

///|
/// EXISTS_LE_def
fn step_28() -> Unit raise {
  thm_store.set("EXISTS_LE_def", @pair.new_definition(@term_syntax.parse_term("(op_q_lt_eq_star : ((Num, A) -> Bool, Num, A) -> Bool)((P : (Num, A) -> Bool), (m : Num)) == ((s : A) => ∃ i : Num, i <= m && P(i, s))")))
}

///|
/// `EXISTS_LE_def`
pub fn exists_le_def() -> @kernel.Thm {
  thm_store.get("EXISTS_LE_def")
}

///|
/// EXISTS_LT_def
fn step_29() -> Unit raise {
  thm_store.set("EXISTS_LT_def", @pair.new_definition(@term_syntax.parse_term("(op_q_lt_star : ((Num, A) -> Bool, Num, A) -> Bool)((P : (Num, A) -> Bool), (m : Num)) == ((s : A) => ∃ i : Num, i < m && P(i, s))")))
}

///|
/// `EXISTS_LT_def`
pub fn exists_lt_def() -> @kernel.Thm {
  thm_store.get("EXISTS_LT_def")
}

///|
/// AND_LE_N_def
fn step_30() -> Unit raise {
  let t1 = @term_syntax.parse_term("(∀ P : (Num, A) -> Bool, (op_slash_lt_eq_bslash_star : ((Num, A) -> Bool, Num, A) -> Bool)(P, 0) == P(0)) && (∀ P : (Num, A) -> Bool, op_slash_lt_eq_bslash_star(P, SUC((i : Num))) == op_slash_bslash_star(op_slash_lt_eq_bslash_star(P, i), P(SUC(i))))")
  thm_store.set("AND_LE_N_def", @recursion.new_recursive_definition(@nums.num_recursion())(t1))
}

///|
/// `AND_LE_N_def`
pub fn and_le_n_def() -> @kernel.Thm {
  thm_store.get("AND_LE_N_def")
}

///|
/// OR_LE_N_def
fn step_31() -> Unit raise {
  let t2 = @term_syntax.parse_term("(∀ P : (Num, A) -> Bool, (op_bslash_lt_eq_slash_star : ((Num, A) -> Bool, Num, A) -> Bool)(P, 0) == P(0)) && (∀ P : (Num, A) -> Bool, op_bslash_lt_eq_slash_star(P, SUC((i : Num))) == op_bslash_slash_star(op_bslash_lt_eq_slash_star(P, i), P(SUC(i))))")
  thm_store.set("OR_LE_N_def", @recursion.new_recursive_definition(@nums.num_recursion())(t2))
}

///|
/// `OR_LE_N_def`
pub fn or_le_n_def() -> @kernel.Thm {
  thm_store.get("OR_LE_N_def")
}

///|
/// AND_LT_N_def
fn step_32() -> Unit raise {
  let t3 = @term_syntax.parse_term("(∀ P : (Num, A) -> Bool, (op_slash_lt_bslash_star : ((Num, A) -> Bool, Num, A) -> Bool)(P, 0) == False) && (∀ P : (Num, A) -> Bool, op_slash_lt_bslash_star(P, SUC((i : Num))) == op_slash_bslash_star(op_slash_lt_bslash_star(P, i), P(i)))")
  thm_store.set("AND_LT_N_def", @recursion.new_recursive_definition(@nums.num_recursion())(t3))
}

///|
/// `AND_LT_N_def`
pub fn and_lt_n_def() -> @kernel.Thm {
  thm_store.get("AND_LT_N_def")
}

///|
/// OR_LT_N_def
fn step_33() -> Unit raise {
  let t4 = @term_syntax.parse_term("(∀ P : (Num, A) -> Bool, (op_bslash_lt_slash_star : ((Num, A) -> Bool, Num, A) -> Bool)(P, 0) == False) && (∀ P : (Num, A) -> Bool, op_bslash_lt_slash_star(P, SUC((i : Num))) == op_bslash_slash_star(op_bslash_lt_slash_star(P, i), P(i)))")
  thm_store.set("OR_LT_N_def", @recursion.new_recursive_definition(@nums.num_recursion())(t4))
}

///|
/// `OR_LT_N_def`
pub fn or_lt_n_def() -> @kernel.Thm {
  thm_store.get("OR_LT_N_def")
}

///|
/// s
fn step_34() -> Unit raise {
  s_c.set(@term_syntax.parse_term("(s : A)"))
}

///|
let s_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("s")

///|
/// `s`
pub fn s() -> @kernel.Term {
  s_c.get()
}

///|
/// p
fn step_35() -> Unit raise {
  p_c.set(@term_syntax.parse_term("(p : (A) -> Bool)"))
}

///|
let p_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("p")

///|
/// `p`
pub fn p() -> @kernel.Term {
  p_c.get()
}

///|
/// q
fn step_36() -> Unit raise {
  q_c.set(@term_syntax.parse_term("(q : (A) -> Bool)"))
}

///|
let q_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("q")

///|
/// `q`
pub fn q() -> @kernel.Term {
  q_c.get()
}

///|
/// r
fn step_37() -> Unit raise {
  r_c.set(@term_syntax.parse_term("(r : (A) -> Bool)"))
}

///|
let r_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("r")

///|
/// `r`
pub fn r() -> @kernel.Term {
  r_c.get()
}

///|
/// i
fn step_38() -> Unit raise {
  i_c.set(@term_syntax.parse_term("(i : Num)"))
}

///|
let i_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("i")

///|
/// `i`
pub fn i() -> @kernel.Term {
  i_c.get()
}

///|
/// P
fn step_39() -> Unit raise {
  p_v1_c.set(@term_syntax.parse_term("(P : (Num, A) -> Bool)"))
}

///|
let p_v1_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("P")

///|
/// `P`
pub fn p_v1() -> @kernel.Term {
  p_v1_c.get()
}

///|
/// IMPLY_WEAK_lemma1
fn step_40() -> Unit raise {
  let t9 = @simp.asm_rewrite_tac(@list.List([]))
  let t10 = @simp.asm_rewrite_tac(@list.List([]))
  let t11 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t10, t9])
  let t8 = @tactics.repeat_tac(@tactics.strip_tac)
  let t7 = @simp.rewrite_tac(@list.List([@equal.sym(@bool.spec_all(@theorems.disj_assoc()))]))
  let t6 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t5 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t12 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t5), t6), t7), t8), t11)
  thm_store.set("IMPLY_WEAK_lemma1", @aux_definitions.prove_thm("IMPLY_WEAK_lemma1", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ p' : (A) -> Bool, ∀ q' : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_bslash_slash_star(op_slash_bslash_star(p, q'), op_slash_bslash_star(p', q)), op_slash_bslash_star(q, q'), s) → op_bslash_slash_star(q, q', s)"), t12))
}

///|
/// `IMPLY_WEAK_lemma1`
pub fn imply_weak_lemma1() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma1")
}

///|
/// IMPLY_WEAK_lemma2
fn step_41() -> Unit raise {
  let t17 = @simp.asm_rewrite_tac(@list.List([]))
  let t18 = @simp.asm_rewrite_tac(@list.List([]))
  let t19 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t18, t17])
  let t16 = @tactics.repeat_tac(@tactics.strip_tac)
  let t14 = @equal.sym(@bool.spec_all(@theorems.disj_assoc()))
  let t15 = @simp.rewrite_tac(@list.List([@bool.gen_all(@equal.sym(@bool.spec_all(@theorems.conj_assoc()))), t14, @class.not_clauses(), @class.de_morgan_thm()]))
  let t13 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t20 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t13), @tactics.beta_tac), t15), t16), t19)
  thm_store.set("IMPLY_WEAK_lemma2", @aux_definitions.prove_thm("IMPLY_WEAK_lemma2", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ p' : (A) -> Bool, ∀ q' : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_bslash_slash_star(op_slash_bslash_star(Not(p), q'), op_slash_bslash_star(Not(p'), q)), op_slash_bslash_star(q, q'), s) → op_bslash_slash_star(q, q', s)"), t20))
}

///|
/// `IMPLY_WEAK_lemma2`
pub fn imply_weak_lemma2() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma2")
}

///|
/// IMPLY_WEAK_lemma3
fn step_42() -> Unit raise {
  let t24 = @tactics.repeat_tac(@tactics.strip_tac)
  let t23 = @simp.rewrite_tac(@list.List([@equal.sym(@bool.spec_all(@theorems.disj_assoc()))]))
  let t22 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t21 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t25 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t21), t22), t23), t24), @hol88.res_tac)
  thm_store.set("IMPLY_WEAK_lemma3", @aux_definitions.prove_thm("IMPLY_WEAK_lemma3", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_bslash_slash_star(op_slash_bslash_star(Not(p), r), op_slash_bslash_star(Not(q), q)), op_slash_bslash_star(q, r), s) → r(s)"), t25))
}

///|
/// `IMPLY_WEAK_lemma3`
pub fn imply_weak_lemma3() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma3")
}

///|
/// IMPLY_WEAK_lemma4
fn step_43() -> Unit raise {
  let t31 = @simp.asm_rewrite_tac(@list.List([]))
  let t30 = @tactics.repeat_tac(@tactics.strip_tac)
  let t28 = @bool.gen_all(@equal.sym(@bool.spec_all(@theorems.conj_assoc())))
  let t29 = @simp.rewrite_tac(@list.List([@equal.sym(@bool.spec_all(@theorems.disj_assoc())), t28, @class.not_clauses(), @class.de_morgan_thm()]))
  let t27 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t26 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t32 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t26), t27), t29), t30), @hol88.res_tac), t31)
  thm_store.set("IMPLY_WEAK_lemma4", @aux_definitions.prove_thm("IMPLY_WEAK_lemma4", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ p' : (A) -> Bool, ∀ q' : (A) -> Bool, ∀ r : (A) -> Bool, ∀ r' : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_bslash_slash_star(op_slash_bslash_star(Not(op_bslash_slash_star(p, p')), op_bslash_slash_star(p, r')), op_slash_bslash_star(Not(op_bslash_slash_star(q, q')), op_bslash_slash_star(q, r))), op_slash_bslash_star(op_bslash_slash_star(q, r), op_bslash_slash_star(p, r')), s) → op_bslash_slash_star(op_slash_bslash_star(p, q), op_bslash_slash_star(r, r'), s)"), t32))
}

///|
/// `IMPLY_WEAK_lemma4`
pub fn imply_weak_lemma4() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma4")
}

///|
/// IMPLY_WEAK_lemma5
fn step_44() -> Unit raise {
  let t36 = @simp.asm_rewrite_tac(@list.List([]))
  let t35 = @tactics.repeat_tac(@tactics.strip_tac)
  let t34 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t33 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t37 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t33), t34), t35), @hol88.res_tac), t36)
  thm_store.set("IMPLY_WEAK_lemma5", @aux_definitions.prove_thm("IMPLY_WEAK_lemma5", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_slash_bslash_star(p, r), op_bslash_slash_star(op_slash_bslash_star(op_bslash_slash_star(p, q), op_bslash_slash_star(q, r)), r), s) → op_bslash_slash_star(q, r, s)"), t37))
}

///|
/// `IMPLY_WEAK_lemma5`
pub fn imply_weak_lemma5() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma5")
}

///|
/// IMPLY_WEAK_lemma6
fn step_45() -> Unit raise {
  let t41 = @simp.asm_rewrite_tac(@list.List([]))
  let t40 = @tactics.repeat_tac(@tactics.strip_tac)
  let t39 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t38 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t38), t39), t40), t41)
  thm_store.set("IMPLY_WEAK_lemma6", @aux_definitions.prove_thm("IMPLY_WEAK_lemma6", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ b : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_slash_bslash_star(r, q), op_bslash_slash_star(op_slash_bslash_star(p, b), op_slash_bslash_star(b, q)), s) → op_bslash_slash_star(op_slash_bslash_star(q, r), b, s)"), t42))
}

///|
/// `IMPLY_WEAK_lemma6`
pub fn imply_weak_lemma6() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma6")
}

///|
/// IMPLY_WEAK_lemma7
fn step_46() -> Unit raise {
  let t46 = @simp.asm_rewrite_tac(@list.List([]))
  let t45 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t43 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t43), t44), t45), t46)
  thm_store.set("IMPLY_WEAK_lemma7", @aux_definitions.prove_thm("IMPLY_WEAK_lemma7", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ b : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, op_bslash_slash_star(op_bslash_slash_star(op_slash_bslash_star(r, q), op_slash_bslash_star(op_slash_bslash_star(r, p), b)), op_slash_bslash_star(b, q), s) → op_bslash_slash_star(op_slash_bslash_star(q, r), b, s)"), t47))
}

///|
/// `IMPLY_WEAK_lemma7`
pub fn imply_weak_lemma7() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma7")
}

///|
/// CONJ_COMM_DISJ_lemma_a
fn step_47() -> Unit raise {
  let t48 = @simp.asm_rewrite_tac(@list.List([]))
  let t49 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t48])
  let t50 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t49)
  thm_store.set("CONJ_COMM_DISJ_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, r(s) && q(s) || p(s) → q(s) && r(s) || p(s)")), t50))
}

///|
/// `CONJ_COMM_DISJ_lemma_a`
pub fn conj_comm_disj_lemma_a() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_DISJ_lemma_a")
}

///|
/// CONJ_COMM_DISJ_lemma_b
fn step_48() -> Unit raise {
  let t51 = @simp.asm_rewrite_tac(@list.List([]))
  let t52 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t51])
  let t53 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t52)
  thm_store.set("CONJ_COMM_DISJ_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, q(s) && r(s) || p(s) → r(s) && q(s) || p(s)")), t53))
}

///|
/// `CONJ_COMM_DISJ_lemma_b`
pub fn conj_comm_disj_lemma_b() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_DISJ_lemma_b")
}

///|
/// CONJ_COMM_DISJ_lemma
fn step_49() -> Unit raise {
  let t54 = @bool.spec_all(conj_comm_disj_lemma_b())
  let t55 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(conj_comm_disj_lemma_a()), t54))
  let t56 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t55)
  thm_store.set("CONJ_COMM_DISJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (r(s) && q(s) || p(s)) == (q(s) && r(s) || p(s))")), t56))
}

///|
/// `CONJ_COMM_DISJ_lemma`
pub fn conj_comm_disj_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_DISJ_lemma")
}

///|
/// AND_COMM_OR_lemma
fn step_50() -> Unit raise {
  let t59 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), conj_comm_disj_lemma())))
  let t58 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t57 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t57), t58), t59)
  thm_store.set("AND_COMM_OR_lemma", @aux_definitions.prove_thm("AND_COMM_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(op_slash_bslash_star(r, q), p) == op_bslash_slash_star(op_slash_bslash_star(q, r), p)"), t60))
}

///|
/// `AND_COMM_OR_lemma`
pub fn and_comm_or_lemma() -> @kernel.Thm {
  thm_store.get("AND_COMM_OR_lemma")
}

///|
/// CONJ_DISJ_COMM_lemma_a
fn step_51() -> Unit raise {
  let t61 = @simp.asm_rewrite_tac(@list.List([]))
  let t62 = @simp.asm_rewrite_tac(@list.List([]))
  let t63 = @simp.asm_rewrite_tac(@list.List([]))
  let t64 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t63, t62, t61])
  let t65 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t64)
  thm_store.set("CONJ_DISJ_COMM_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && (r(s) || q(s)) → p(s) && (q(s) || r(s))")), t65))
}

///|
/// `CONJ_DISJ_COMM_lemma_a`
pub fn conj_disj_comm_lemma_a() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_COMM_lemma_a")
}

///|
/// CONJ_DISJ_COMM_lemma_b
fn step_52() -> Unit raise {
  let t66 = @simp.asm_rewrite_tac(@list.List([]))
  let t67 = @simp.asm_rewrite_tac(@list.List([]))
  let t68 = @simp.asm_rewrite_tac(@list.List([]))
  let t69 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t68, t67, t66])
  let t70 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t69)
  thm_store.set("CONJ_DISJ_COMM_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && (q(s) || r(s)) → p(s) && (r(s) || q(s))")), t70))
}

///|
/// `CONJ_DISJ_COMM_lemma_b`
pub fn conj_disj_comm_lemma_b() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_COMM_lemma_b")
}

///|
/// CONJ_DISJ_COMM_lemma
fn step_53() -> Unit raise {
  let t71 = @bool.spec_all(conj_disj_comm_lemma_b())
  let t72 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(conj_disj_comm_lemma_a()), t71))
  let t73 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t72)
  thm_store.set("CONJ_DISJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) && (r(s) || q(s))) == (p(s) && (q(s) || r(s)))")), t73))
}

///|
/// `CONJ_DISJ_COMM_lemma`
pub fn conj_disj_comm_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_COMM_lemma")
}

///|
/// AND_OR_COMM_lemma
fn step_54() -> Unit raise {
  let t76 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), conj_disj_comm_lemma())))
  let t75 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t74 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t77 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t74), t75), t76)
  thm_store.set("AND_OR_COMM_lemma", @aux_definitions.prove_thm("AND_OR_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(p, op_bslash_slash_star(r, q)) == op_slash_bslash_star(p, op_bslash_slash_star(q, r))"), t77))
}

///|
/// `AND_OR_COMM_lemma`
pub fn and_or_comm_lemma() -> @kernel.Thm {
  thm_store.get("AND_OR_COMM_lemma")
}

///|
/// DISJ_COMM_CONJ_lemma_a
fn step_55() -> Unit raise {
  let t78 = @simp.asm_rewrite_tac(@list.List([]))
  let t79 = @simp.asm_rewrite_tac(@list.List([]))
  let t80 = @simp.asm_rewrite_tac(@list.List([]))
  let t81 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t80, t79, t78])
  let t82 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t81)
  thm_store.set("DISJ_COMM_CONJ_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (r(s) || q(s)) && p(s) → (q(s) || r(s)) && p(s)")), t82))
}

///|
/// `DISJ_COMM_CONJ_lemma_a`
pub fn disj_comm_conj_lemma_a() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_CONJ_lemma_a")
}

///|
/// DISJ_COMM_CONJ_lemma_b
fn step_56() -> Unit raise {
  let t83 = @simp.asm_rewrite_tac(@list.List([]))
  let t84 = @simp.asm_rewrite_tac(@list.List([]))
  let t85 = @simp.asm_rewrite_tac(@list.List([]))
  let t86 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t85, t84, t83])
  let t87 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t86)
  thm_store.set("DISJ_COMM_CONJ_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (q(s) || r(s)) && p(s) → (r(s) || q(s)) && p(s)")), t87))
}

///|
/// `DISJ_COMM_CONJ_lemma_b`
pub fn disj_comm_conj_lemma_b() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_CONJ_lemma_b")
}

///|
/// DISJ_COMM_CONJ_lemma
fn step_57() -> Unit raise {
  let t88 = @bool.spec_all(disj_comm_conj_lemma_b())
  let t89 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(disj_comm_conj_lemma_a()), t88))
  let t90 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t89)
  thm_store.set("DISJ_COMM_CONJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((r(s) || q(s)) && p(s)) == ((q(s) || r(s)) && p(s))")), t90))
}

///|
/// `DISJ_COMM_CONJ_lemma`
pub fn disj_comm_conj_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_CONJ_lemma")
}

///|
/// OR_COMM_AND_lemma
fn step_58() -> Unit raise {
  let t93 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), disj_comm_conj_lemma())))
  let t92 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t91 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t94 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t91), t92), t93)
  thm_store.set("OR_COMM_AND_lemma", @aux_definitions.prove_thm("OR_COMM_AND_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(op_bslash_slash_star(r, q), p) == op_slash_bslash_star(op_bslash_slash_star(q, r), p)"), t94))
}

///|
/// `OR_COMM_AND_lemma`
pub fn or_comm_and_lemma() -> @kernel.Thm {
  thm_store.get("OR_COMM_AND_lemma")
}

///|
/// DISJ_COMM_DISJ_lemma_a
fn step_59() -> Unit raise {
  let t95 = @simp.asm_rewrite_tac(@list.List([]))
  let t96 = @simp.asm_rewrite_tac(@list.List([]))
  let t97 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t96, t95])
  let t98 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t97)
  thm_store.set("DISJ_COMM_DISJ_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (r(s) || q(s)) || p(s) → (q(s) || r(s)) || p(s)")), t98))
}

///|
/// `DISJ_COMM_DISJ_lemma_a`
pub fn disj_comm_disj_lemma_a() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_DISJ_lemma_a")
}

///|
/// DISJ_COMM_DISJ_lemma_b
fn step_60() -> Unit raise {
  let t99 = @simp.asm_rewrite_tac(@list.List([]))
  let t100 = @simp.asm_rewrite_tac(@list.List([]))
  let t101 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t100, t99])
  let t102 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t101)
  thm_store.set("DISJ_COMM_DISJ_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (q(s) || r(s)) || p(s) → (r(s) || q(s)) || p(s)")), t102))
}

///|
/// `DISJ_COMM_DISJ_lemma_b`
pub fn disj_comm_disj_lemma_b() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_DISJ_lemma_b")
}

///|
/// DISJ_COMM_DISJ_lemma
fn step_61() -> Unit raise {
  let t103 = @bool.spec_all(disj_comm_disj_lemma_b())
  let t104 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(disj_comm_disj_lemma_a()), t103))
  let t105 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t104)
  thm_store.set("DISJ_COMM_DISJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((r(s) || q(s)) || p(s)) == ((q(s) || r(s)) || p(s))")), t105))
}

///|
/// `DISJ_COMM_DISJ_lemma`
pub fn disj_comm_disj_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_DISJ_lemma")
}

///|
/// OR_COMM_OR_lemma
fn step_62() -> Unit raise {
  let t108 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), disj_comm_disj_lemma())))
  let t107 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t106 = @simp.rewrite_tac(@list.List([or_def()]))
  let t109 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t106), t107), t108)
  thm_store.set("OR_COMM_OR_lemma", @aux_definitions.prove_thm("OR_COMM_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(op_bslash_slash_star(r, q), p) == op_bslash_slash_star(op_bslash_slash_star(q, r), p)"), t109))
}

///|
/// `OR_COMM_OR_lemma`
pub fn or_comm_or_lemma() -> @kernel.Thm {
  thm_store.get("OR_COMM_OR_lemma")
}

///|
/// DISJ_DISJ_COMM_lemma_a
fn step_63() -> Unit raise {
  let t110 = @simp.asm_rewrite_tac(@list.List([]))
  let t111 = @simp.asm_rewrite_tac(@list.List([]))
  let t112 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t111, t110])
  let t113 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t112)
  thm_store.set("DISJ_DISJ_COMM_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) || r(s) || q(s) → p(s) || q(s) || r(s)")), t113))
}

///|
/// `DISJ_DISJ_COMM_lemma_a`
pub fn disj_disj_comm_lemma_a() -> @kernel.Thm {
  thm_store.get("DISJ_DISJ_COMM_lemma_a")
}

///|
/// DISJ_DISJ_COMM_lemma_b
fn step_64() -> Unit raise {
  let t114 = @simp.asm_rewrite_tac(@list.List([]))
  let t115 = @simp.asm_rewrite_tac(@list.List([]))
  let t116 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t115, t114])
  let t117 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t116)
  thm_store.set("DISJ_DISJ_COMM_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) || q(s) || r(s) → p(s) || r(s) || q(s)")), t117))
}

///|
/// `DISJ_DISJ_COMM_lemma_b`
pub fn disj_disj_comm_lemma_b() -> @kernel.Thm {
  thm_store.get("DISJ_DISJ_COMM_lemma_b")
}

///|
/// DISJ_DISJ_COMM_lemma
fn step_65() -> Unit raise {
  let t118 = @bool.spec_all(disj_disj_comm_lemma_b())
  let t119 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(disj_disj_comm_lemma_a()), t118))
  let t120 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t119)
  thm_store.set("DISJ_DISJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) || r(s) || q(s)) == (p(s) || q(s) || r(s))")), t120))
}

///|
/// `DISJ_DISJ_COMM_lemma`
pub fn disj_disj_comm_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_DISJ_COMM_lemma")
}

///|
/// OR_OR_COMM_lemma
fn step_66() -> Unit raise {
  let t123 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), disj_disj_comm_lemma())))
  let t122 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t121 = @simp.rewrite_tac(@list.List([or_def()]))
  let t124 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t121), t122), t123)
  thm_store.set("OR_OR_COMM_lemma", @aux_definitions.prove_thm("OR_OR_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(p, op_bslash_slash_star(r, q)) == op_bslash_slash_star(p, op_bslash_slash_star(q, r))"), t124))
}

///|
/// `OR_OR_COMM_lemma`
pub fn or_or_comm_lemma() -> @kernel.Thm {
  thm_store.get("OR_OR_COMM_lemma")
}

///|
/// CONJ_COMM_CONJ_lemma_a
fn step_67() -> Unit raise {
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t126 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t125)
  thm_store.set("CONJ_COMM_CONJ_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (r(s) && q(s)) && p(s) → (q(s) && r(s)) && p(s)")), t126))
}

///|
/// `CONJ_COMM_CONJ_lemma_a`
pub fn conj_comm_conj_lemma_a() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_CONJ_lemma_a")
}

///|
/// CONJ_COMM_CONJ_lemma_b
fn step_68() -> Unit raise {
  let t127 = @simp.asm_rewrite_tac(@list.List([]))
  let t128 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t127)
  thm_store.set("CONJ_COMM_CONJ_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (q(s) && r(s)) && p(s) → (r(s) && q(s)) && p(s)")), t128))
}

///|
/// `CONJ_COMM_CONJ_lemma_b`
pub fn conj_comm_conj_lemma_b() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_CONJ_lemma_b")
}

///|
/// CONJ_COMM_CONJ_lemma
fn step_69() -> Unit raise {
  let t129 = @bool.spec_all(conj_comm_conj_lemma_b())
  let t130 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(conj_comm_conj_lemma_a()), t129))
  let t131 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t130)
  thm_store.set("CONJ_COMM_CONJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((r(s) && q(s)) && p(s)) == ((q(s) && r(s)) && p(s))")), t131))
}

///|
/// `CONJ_COMM_CONJ_lemma`
pub fn conj_comm_conj_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_CONJ_lemma")
}

///|
/// AND_COMM_AND_lemma
fn step_70() -> Unit raise {
  let t134 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), conj_comm_conj_lemma())))
  let t133 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t132 = @simp.rewrite_tac(@list.List([and_def()]))
  let t135 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t132), t133), t134)
  thm_store.set("AND_COMM_AND_lemma", @aux_definitions.prove_thm("AND_COMM_AND_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(op_slash_bslash_star(r, q), p) == op_slash_bslash_star(op_slash_bslash_star(q, r), p)"), t135))
}

///|
/// `AND_COMM_AND_lemma`
pub fn and_comm_and_lemma() -> @kernel.Thm {
  thm_store.get("AND_COMM_AND_lemma")
}

///|
/// CONJ_CONJ_COMM_lemma_a
fn step_71() -> Unit raise {
  let t136 = @simp.asm_rewrite_tac(@list.List([]))
  let t137 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t136)
  thm_store.set("CONJ_CONJ_COMM_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && r(s) && q(s) → p(s) && q(s) && r(s)")), t137))
}

///|
/// `CONJ_CONJ_COMM_lemma_a`
pub fn conj_conj_comm_lemma_a() -> @kernel.Thm {
  thm_store.get("CONJ_CONJ_COMM_lemma_a")
}

///|
/// CONJ_CONJ_COMM_lemma_b
fn step_72() -> Unit raise {
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t139 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t138)
  thm_store.set("CONJ_CONJ_COMM_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && q(s) && r(s) → p(s) && r(s) && q(s)")), t139))
}

///|
/// `CONJ_CONJ_COMM_lemma_b`
pub fn conj_conj_comm_lemma_b() -> @kernel.Thm {
  thm_store.get("CONJ_CONJ_COMM_lemma_b")
}

///|
/// CONJ_CONJ_COMM_lemma
fn step_73() -> Unit raise {
  let t140 = @bool.spec_all(conj_conj_comm_lemma_b())
  let t141 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(conj_conj_comm_lemma_a()), t140))
  let t142 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t141)
  thm_store.set("CONJ_CONJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) && r(s) && q(s)) == (p(s) && q(s) && r(s))")), t142))
}

///|
/// `CONJ_CONJ_COMM_lemma`
pub fn conj_conj_comm_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_CONJ_COMM_lemma")
}

///|
/// AND_AND_COMM_lemma
fn step_74() -> Unit raise {
  let t145 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), conj_conj_comm_lemma())))
  let t144 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t143 = @simp.rewrite_tac(@list.List([and_def()]))
  let t146 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t143), t144), t145)
  thm_store.set("AND_AND_COMM_lemma", @aux_definitions.prove_thm("AND_AND_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(p, op_slash_bslash_star(r, q)) == op_slash_bslash_star(p, op_slash_bslash_star(q, r))"), t146))
}

///|
/// `AND_AND_COMM_lemma`
pub fn and_and_comm_lemma() -> @kernel.Thm {
  thm_store.get("AND_AND_COMM_lemma")
}

///|
/// DISJ_CONJ_COMM_lemma_a
fn step_75() -> Unit raise {
  let t147 = @simp.asm_rewrite_tac(@list.List([]))
  let t148 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t147])
  let t149 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t148)
  thm_store.set("DISJ_CONJ_COMM_lemma_a", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) || r(s) && q(s) → p(s) || q(s) && r(s)")), t149))
}

///|
/// `DISJ_CONJ_COMM_lemma_a`
pub fn disj_conj_comm_lemma_a() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_COMM_lemma_a")
}

///|
/// DISJ_CONJ_COMM_lemma_b
fn step_76() -> Unit raise {
  let t150 = @simp.asm_rewrite_tac(@list.List([]))
  let t151 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t150])
  let t152 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t151)
  thm_store.set("DISJ_CONJ_COMM_lemma_b", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) || q(s) && r(s) → p(s) || r(s) && q(s)")), t152))
}

///|
/// `DISJ_CONJ_COMM_lemma_b`
pub fn disj_conj_comm_lemma_b() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_COMM_lemma_b")
}

///|
/// DISJ_CONJ_COMM_lemma
fn step_77() -> Unit raise {
  let t153 = @bool.spec_all(disj_conj_comm_lemma_b())
  let t154 = @tactics.strip_assume_tac(@bool.imp_antisym_rule(@bool.spec_all(disj_conj_comm_lemma_a()), t153))
  let t155 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t154)
  thm_store.set("DISJ_CONJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) || r(s) && q(s)) == (p(s) || q(s) && r(s))")), t155))
}

///|
/// `DISJ_CONJ_COMM_lemma`
pub fn disj_conj_comm_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_COMM_lemma")
}

///|
/// OR_AND_COMM_lemma
fn step_78() -> Unit raise {
  let t158 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), disj_conj_comm_lemma())))
  let t157 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t156 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t159 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t156), t157), t158)
  thm_store.set("OR_AND_COMM_lemma", @aux_definitions.prove_thm("OR_AND_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(p, op_slash_bslash_star(r, q)) == op_bslash_slash_star(p, op_slash_bslash_star(q, r))"), t159))
}

///|
/// `OR_AND_COMM_lemma`
pub fn or_and_comm_lemma() -> @kernel.Thm {
  thm_store.get("OR_AND_COMM_lemma")
}

///|
/// NOT_NOT_lemma
fn step_79() -> Unit raise {
  let t161 = @simp.rewrite_tac(@list.List([@class.not_clauses(), @class.eta_ax()]))
  let t160 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t162 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([not_def1()])), t160), t161)
  thm_store.set("NOT_NOT_lemma", @aux_definitions.prove_thm("NOT_NOT_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, Not(Not(p)) == p"), t162))
}

///|
/// `NOT_NOT_lemma`
pub fn not_not_lemma() -> @kernel.Thm {
  thm_store.get("NOT_NOT_lemma")
}

///|
/// DISJ_COMM_lemma
fn step_80() -> Unit raise {
  let t163 = @term_syntax.parse_term("(q : (A) -> Bool)((s : A))")
  let t164 = @tactics.strip_assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (A) -> Bool)((s : A))"), t163]), @theorems.disj_sym()))
  let t165 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t164)
  thm_store.set("DISJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) || q(s)) == (q(s) || p(s))")), t165))
}

///|
/// `DISJ_COMM_lemma`
pub fn disj_comm_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_COMM_lemma")
}

///|
/// OR_COMM_lemma
fn step_81() -> Unit raise {
  let t168 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q()]), @kernel.assume_rule(@term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) || q(s)) == (q(s) || p(s))")))))
  let t167 = @tactics.assume_tac(disj_comm_lemma())
  let t166 = @simp.rewrite_tac(@list.List([or_def()]))
  let t169 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t166), t167), t168)
  thm_store.set("OR_COMM_lemma", @aux_definitions.prove_thm("OR_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_bslash_slash_star(p, q) == op_bslash_slash_star(q, p)"), t169))
}

///|
/// `OR_COMM_lemma`
pub fn or_comm_lemma() -> @kernel.Thm {
  thm_store.get("OR_COMM_lemma")
}

///|
/// OR_OR_lemma
fn step_82() -> Unit raise {
  let t170 = @tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([or_def(), @class.eta_ax()])))
  thm_store.set("OR_OR_lemma", @aux_definitions.prove_thm("OR_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_bslash_slash_star(p, p) == p"), t170))
}

///|
/// `OR_OR_lemma`
pub fn or_or_lemma() -> @kernel.Thm {
  thm_store.get("OR_OR_lemma")
}

///|
/// DISJ_ASSOC_lemma
fn step_83() -> Unit raise {
  let t171 = @simp.rewrite_tac(@list.List([@equal.sym(@bool.spec_all(@theorems.disj_assoc()))]))
  thm_store.set("DISJ_ASSOC_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((p(s) || q(s)) || r(s)) == (p(s) || q(s) || r(s))")), t171))
}

///|
/// `DISJ_ASSOC_lemma`
pub fn disj_assoc_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_ASSOC_lemma")
}

///|
/// OR_ASSOC_lemma
fn step_84() -> Unit raise {
  let t175 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), @kernel.assume_rule(@term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((p(s) || q(s)) || r(s)) == (p(s) || q(s) || r(s))")))))
  let t174 = @tactics.assume_tac(disj_assoc_lemma())
  let t173 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t172 = @simp.rewrite_tac(@list.List([or_def()]))
  let t176 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t172), t173), t174), t175)
  thm_store.set("OR_ASSOC_lemma", @aux_definitions.prove_thm("OR_ASSOC_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(op_bslash_slash_star(p, q), r) == op_bslash_slash_star(p, op_bslash_slash_star(q, r))"), t176))
}

///|
/// `OR_ASSOC_lemma`
pub fn or_assoc_lemma() -> @kernel.Thm {
  thm_store.get("OR_ASSOC_lemma")
}

///|
/// CONJ_WEAK_lemma
fn step_85() -> Unit raise {
  let t177 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @hol88.res_tac)
  thm_store.set("CONJ_WEAK_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) && q(s) → q(s)")), t177))
}

///|
/// `CONJ_WEAK_lemma`
pub fn conj_weak_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_WEAK_lemma")
}

///|
/// AND_IMPLY_WEAK_lemma
fn step_86() -> Unit raise {
  let t179 = @simp.rewrite_tac(@list.List([conj_weak_lemma()]))
  let t178 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t180 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([and_def()])), t178), t179)
  thm_store.set("AND_IMPLY_WEAK_lemma", @aux_definitions.prove_thm("AND_IMPLY_WEAK_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, op_slash_bslash_star(p, q, s) → q(s)"), t180))
}

///|
/// `AND_IMPLY_WEAK_lemma`
pub fn and_imply_weak_lemma() -> @kernel.Thm {
  thm_store.get("AND_IMPLY_WEAK_lemma")
}

///|
/// SYM_CONJ_WEAK_lemma
fn step_87() -> Unit raise {
  let t181 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @hol88.res_tac)
  thm_store.set("SYM_CONJ_WEAK_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) && q(s) → p(s)")), t181))
}

///|
/// `SYM_CONJ_WEAK_lemma`
pub fn sym_conj_weak_lemma() -> @kernel.Thm {
  thm_store.get("SYM_CONJ_WEAK_lemma")
}

///|
/// SYM_AND_IMPLY_WEAK_lemma
fn step_88() -> Unit raise {
  let t183 = @simp.rewrite_tac(@list.List([sym_conj_weak_lemma()]))
  let t182 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t184 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([and_def()])), t182), t183)
  thm_store.set("SYM_AND_IMPLY_WEAK_lemma", @aux_definitions.prove_thm("SYM_AND_IMPLY_WEAK_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, op_slash_bslash_star(p, q, s) → p(s)"), t184))
}

///|
/// `SYM_AND_IMPLY_WEAK_lemma`
pub fn sym_and_imply_weak_lemma() -> @kernel.Thm {
  thm_store.get("SYM_AND_IMPLY_WEAK_lemma")
}

///|
/// OR_IMPLY_WEAK_lemma
fn step_89() -> Unit raise {
  let t187 = @simp.asm_rewrite_tac(@list.List([]))
  let t186 = @tactics.repeat_tac(@tactics.strip_tac)
  let t185 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t188 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_def()])), t185), t186), t187)
  thm_store.set("OR_IMPLY_WEAK_lemma", @aux_definitions.prove_thm("OR_IMPLY_WEAK_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) → op_bslash_slash_star(p, q, s)"), t188))
}

///|
/// `OR_IMPLY_WEAK_lemma`
pub fn or_imply_weak_lemma() -> @kernel.Thm {
  thm_store.get("OR_IMPLY_WEAK_lemma")
}

///|
/// SYM_OR_IMPLY_WEAK_lemma
fn step_90() -> Unit raise {
  let t191 = @simp.asm_rewrite_tac(@list.List([]))
  let t190 = @tactics.repeat_tac(@tactics.strip_tac)
  let t189 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t192 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_def()])), t189), t190), t191)
  thm_store.set("SYM_OR_IMPLY_WEAK_lemma", @aux_definitions.prove_thm("SYM_OR_IMPLY_WEAK_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) → op_bslash_slash_star(q, p, s)"), t192))
}

///|
/// `SYM_OR_IMPLY_WEAK_lemma`
pub fn sym_or_imply_weak_lemma() -> @kernel.Thm {
  thm_store.get("SYM_OR_IMPLY_WEAK_lemma")
}

///|
/// IMPLY_WEAK_AND_lemma
fn step_91() -> Unit raise {
  let t195 = @list.List([@hol88.res_tac, @tactics.then_tac(@hol88.res_tac, @simp.asm_rewrite_tac(@list.List([])))])
  let t194 = @tactics.repeat_tac(@tactics.strip_tac)
  let t193 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t196 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([and_def()])), t193), t194), t195)
  thm_store.set("IMPLY_WEAK_AND_lemma", @aux_definitions.prove_thm("IMPLY_WEAK_AND_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, (∀ s : A, p(s) → q(s)) → (∀ s : A, op_slash_bslash_star(p, r, s) → op_slash_bslash_star(q, r, s))"), t196))
}

///|
/// `IMPLY_WEAK_AND_lemma`
pub fn imply_weak_and_lemma() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_AND_lemma")
}

///|
/// IMPLY_WEAK_OR_lemma
fn step_92() -> Unit raise {
  let t199 = @simp.asm_rewrite_tac(@list.List([]))
  let t200 = @list.List([@tactics.then_tac(@hol88.res_tac, @simp.asm_rewrite_tac(@list.List([]))), t199])
  let t198 = @tactics.repeat_tac(@tactics.strip_tac)
  let t197 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t201 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_def()])), t197), t198), t200)
  thm_store.set("IMPLY_WEAK_OR_lemma", @aux_definitions.prove_thm("IMPLY_WEAK_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, (∀ s : A, p(s) → q(s)) → (∀ s : A, op_bslash_slash_star(p, r, s) → op_bslash_slash_star(q, r, s))"), t201))
}

///|
/// `IMPLY_WEAK_OR_lemma`
pub fn imply_weak_or_lemma() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_OR_lemma")
}

///|
/// AND_AND_lemma
fn step_93() -> Unit raise {
  let t202 = @simp.rewrite_tac(@list.List([and_def(), @class.eta_ax()]))
  thm_store.set("AND_AND_lemma", @aux_definitions.prove_thm("AND_AND_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_slash_bslash_star(p, p) == p"), t202))
}

///|
/// `AND_AND_lemma`
pub fn and_and_lemma() -> @kernel.Thm {
  thm_store.get("AND_AND_lemma")
}

///|
/// CONJ_COMM_lemma
fn step_94() -> Unit raise {
  let t203 = @term_syntax.parse_term("(q : (A) -> Bool)((s : A))")
  let t204 = @tactics.strip_assume_tac(@bool.specl(@list.List([@term_syntax.parse_term("(p : (A) -> Bool)((s : A))"), t203]), @theorems.conj_sym()))
  let t205 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t204)
  thm_store.set("CONJ_COMM_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) && q(s)) == (q(s) && p(s))")), t205))
}

///|
/// `CONJ_COMM_lemma`
pub fn conj_comm_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_COMM_lemma")
}

///|
/// AND_COMM_lemma
fn step_95() -> Unit raise {
  let t208 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q()]), @kernel.assume_rule(@term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) && q(s)) == (q(s) && p(s))")))))
  let t207 = @tactics.assume_tac(conj_comm_lemma())
  let t206 = @tactics.repeat_tac(@tactics.gen_tac)
  let t209 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([and_def()])), t206), t207), t208)
  thm_store.set("AND_COMM_lemma", @aux_definitions.prove_thm("AND_COMM_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_slash_bslash_star(p, q) == op_slash_bslash_star(q, p)"), t209))
}

///|
/// `AND_COMM_lemma`
pub fn and_comm_lemma() -> @kernel.Thm {
  thm_store.get("AND_COMM_lemma")
}

///|
/// CONJ_ASSOC_lemma
fn step_96() -> Unit raise {
  let t210 = @simp.rewrite_tac(@list.List([@bool.gen_all(@equal.sym(@bool.spec_all(@theorems.conj_assoc())))]))
  thm_store.set("CONJ_ASSOC_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((p(s) && q(s)) && r(s)) == (p(s) && q(s) && r(s))")), t210))
}

///|
/// `CONJ_ASSOC_lemma`
pub fn conj_assoc_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_ASSOC_lemma")
}

///|
/// AND_ASSOC_lemma
fn step_97() -> Unit raise {
  let t214 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), @kernel.assume_rule(@term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, ((p(s) && q(s)) && r(s)) == (p(s) && q(s) && r(s))")))))
  let t213 = @tactics.assume_tac(conj_assoc_lemma())
  let t212 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t211 = @simp.rewrite_tac(@list.List([and_def()]))
  let t215 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t211), t212), t213), t214)
  thm_store.set("AND_ASSOC_lemma", @aux_definitions.prove_thm("AND_ASSOC_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(op_slash_bslash_star(p, q), r) == op_slash_bslash_star(p, op_slash_bslash_star(q, r))"), t215))
}

///|
/// `AND_ASSOC_lemma`
pub fn and_assoc_lemma() -> @kernel.Thm {
  thm_store.get("AND_ASSOC_lemma")
}

///|
/// NOT_True_lemma
fn step_98() -> Unit raise {
  let t216 = @simp.rewrite_tac(@list.List([not_def1(), true_def(), false_def(), @class.eta_ax()]))
  thm_store.set("NOT_True_lemma", @aux_definitions.prove_thm("NOT_True_lemma", @term_syntax.parse_term("(Not : ((A) -> Bool, A) -> Bool)((True : (A) -> Bool)) == (False : (A) -> Bool)"), t216))
}

///|
/// `NOT_True_lemma`
pub fn not_true_lemma() -> @kernel.Thm {
  thm_store.get("NOT_True_lemma")
}

///|
/// NOT_False_lemma
fn step_99() -> Unit raise {
  let t217 = @simp.rewrite_tac(@list.List([not_def1(), true_def(), false_def(), @class.eta_ax()]))
  thm_store.set("NOT_False_lemma", @aux_definitions.prove_thm("NOT_False_lemma", @term_syntax.parse_term("(Not : ((A) -> Bool, A) -> Bool)((False : (A) -> Bool)) == (True : (A) -> Bool)"), t217))
}

///|
/// `NOT_False_lemma`
pub fn not_false_lemma() -> @kernel.Thm {
  thm_store.get("NOT_False_lemma")
}

///|
/// AND_True_lemma
fn step_100() -> Unit raise {
  let t218 = @simp.rewrite_tac(@list.List([and_def(), true_def(), @class.eta_ax()]))
  thm_store.set("AND_True_lemma", @aux_definitions.prove_thm("AND_True_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_slash_bslash_star(p, True) == p"), t218))
}

///|
/// `AND_True_lemma`
pub fn and_true_lemma() -> @kernel.Thm {
  thm_store.get("AND_True_lemma")
}

///|
/// OR_True_lemma
fn step_101() -> Unit raise {
  let t219 = @simp.rewrite_tac(@list.List([or_def(), true_def(), @class.eta_ax()]))
  thm_store.set("OR_True_lemma", @aux_definitions.prove_thm("OR_True_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_bslash_slash_star(p, True) == True"), t219))
}

///|
/// `OR_True_lemma`
pub fn or_true_lemma() -> @kernel.Thm {
  thm_store.get("OR_True_lemma")
}

///|
/// AND_False_lemma
fn step_102() -> Unit raise {
  let t220 = @simp.rewrite_tac(@list.List([and_def(), false_def(), @class.eta_ax()]))
  thm_store.set("AND_False_lemma", @aux_definitions.prove_thm("AND_False_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_slash_bslash_star(p, False) == False"), t220))
}

///|
/// `AND_False_lemma`
pub fn and_false_lemma() -> @kernel.Thm {
  thm_store.get("AND_False_lemma")
}

///|
/// OR_False_lemma
fn step_103() -> Unit raise {
  let t221 = @simp.rewrite_tac(@list.List([or_def(), false_def(), @class.eta_ax()]))
  thm_store.set("OR_False_lemma", @aux_definitions.prove_thm("OR_False_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_bslash_slash_star(p, False) == p"), t221))
}

///|
/// `OR_False_lemma`
pub fn or_false_lemma() -> @kernel.Thm {
  thm_store.get("OR_False_lemma")
}

///|
/// P_OR_NOT_P_lemma
fn step_104() -> Unit raise {
  let t223 = @simp.rewrite_tac(@list.List([@class.excluded_middle(), @theorems.or_clauses(), @class.not_clauses(), @class.eta_ax()]))
  let t222 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t224 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_def(), not_def1(), true_def()])), t222), t223)
  thm_store.set("P_OR_NOT_P_lemma", @aux_definitions.prove_thm("P_OR_NOT_P_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_bslash_slash_star(p, Not(p)) == True"), t224))
}

///|
/// `P_OR_NOT_P_lemma`
pub fn p_or_not_p_lemma() -> @kernel.Thm {
  thm_store.get("P_OR_NOT_P_lemma")
}

///|
/// P_AND_NOT_P_lemma
fn step_105() -> Unit raise {
  let t226 = @simp.rewrite_tac(@list.List([@hol88.not_and(), @theorems.and_clauses(), @class.not_clauses(), @class.eta_ax()]))
  let t225 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t227 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([and_def(), not_def1(), false_def()])), t225), t226)
  thm_store.set("P_AND_NOT_P_lemma", @aux_definitions.prove_thm("P_AND_NOT_P_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, op_slash_bslash_star(p, Not(p)) == False"), t227))
}

///|
/// `P_AND_NOT_P_lemma`
pub fn p_and_not_p_lemma() -> @kernel.Thm {
  thm_store.get("P_AND_NOT_P_lemma")
}

///|
/// CONJ_COMPL_DISJ_lemma1
fn step_106() -> Unit raise {
  let t228 = @tactics.repeat_tac(@tactics.strip_tac)
  thm_store.set("CONJ_COMPL_DISJ_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, p && !q || p && q → p")), t228))
}

///|
/// `CONJ_COMPL_DISJ_lemma1`
pub fn conj_compl_disj_lemma1() -> @kernel.Thm {
  thm_store.get("CONJ_COMPL_DISJ_lemma1")
}

///|
/// CONJ_COMPL_DISJ_lemma2
fn step_107() -> Unit raise {
  let t231 = @simp.rewrite_tac(@list.List([@class.excluded_middle()]))
  let t230 = @simp.pure_once_rewrite_tac(@list.List([@theorems.disj_sym()]))
  let t229 = @simp.asm_rewrite_tac(@list.List([]))
  let t232 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t229), t230), t231)
  thm_store.set("CONJ_COMPL_DISJ_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, p → p && !q || p && q")), t232))
}

///|
/// `CONJ_COMPL_DISJ_lemma2`
pub fn conj_compl_disj_lemma2() -> @kernel.Thm {
  thm_store.get("CONJ_COMPL_DISJ_lemma2")
}

///|
/// CONJ_COMPL_DISJ_lemma
fn step_108() -> Unit raise {
  let t233 = @bool.spec_all(conj_compl_disj_lemma2())
  let t234 = @simp.rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(conj_compl_disj_lemma1()), t233)]))
  thm_store.set("CONJ_COMPL_DISJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, (p && !q || p && q) == p")), t234))
}

///|
/// `CONJ_COMPL_DISJ_lemma`
pub fn conj_compl_disj_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_COMPL_DISJ_lemma")
}

///|
/// AND_COMPL_OR_lemma
fn step_109() -> Unit raise {
  let t236 = @simp.rewrite_tac(@list.List([conj_compl_disj_lemma(), @class.eta_ax()]))
  let t235 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t237 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()])), t235), t236)
  thm_store.set("AND_COMPL_OR_lemma", @aux_definitions.prove_thm("AND_COMPL_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_bslash_slash_star(op_slash_bslash_star(p, Not(q)), op_slash_bslash_star(p, q)) == p"), t237))
}

///|
/// `AND_COMPL_OR_lemma`
pub fn and_compl_or_lemma() -> @kernel.Thm {
  thm_store.get("AND_COMPL_OR_lemma")
}

///|
/// DISJ_NOT_CONJ_lemma1
fn step_110() -> Unit raise {
  let t238 = @simp.asm_rewrite_tac(@list.List([]))
  let t239 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t238), @hol88.res_tac)
  thm_store.set("DISJ_NOT_CONJ_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, (p || q) && !q → p && !q")), t239))
}

///|
/// `DISJ_NOT_CONJ_lemma1`
pub fn disj_not_conj_lemma1() -> @kernel.Thm {
  thm_store.get("DISJ_NOT_CONJ_lemma1")
}

///|
/// DISJ_NOT_CONJ_lemma2
fn step_111() -> Unit raise {
  let t240 = @simp.asm_rewrite_tac(@list.List([]))
  let t241 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t240), @hol88.res_tac)
  thm_store.set("DISJ_NOT_CONJ_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, p && !q → (p || q) && !q")), t241))
}

///|
/// `DISJ_NOT_CONJ_lemma2`
pub fn disj_not_conj_lemma2() -> @kernel.Thm {
  thm_store.get("DISJ_NOT_CONJ_lemma2")
}

///|
/// DISJ_NOT_CONJ_lemma
fn step_112() -> Unit raise {
  let t242 = @bool.spec_all(disj_not_conj_lemma2())
  let t243 = @simp.rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(disj_not_conj_lemma1()), t242)]))
  thm_store.set("DISJ_NOT_CONJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : Bool, ∀ q : Bool, ((p || q) && !q) == (p && !q)")), t243))
}

///|
/// `DISJ_NOT_CONJ_lemma`
pub fn disj_not_conj_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_NOT_CONJ_lemma")
}

///|
/// OR_NOT_AND_lemma
fn step_113() -> Unit raise {
  let t246 = @simp.rewrite_tac(@list.List([disj_not_conj_lemma()]))
  let t245 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t244 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t247 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t244), t245), t246)
  thm_store.set("OR_NOT_AND_lemma", @aux_definitions.prove_thm("OR_NOT_AND_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_slash_bslash_star(op_bslash_slash_star(p, q), Not(q)) == op_slash_bslash_star(p, Not(q))"), t247))
}

///|
/// `OR_NOT_AND_lemma`
pub fn or_not_and_lemma() -> @kernel.Thm {
  thm_store.get("OR_NOT_AND_lemma")
}

///|
/// P_CONJ_Q_DISJ_Q_lemma1
fn step_114() -> Unit raise {
  let t248 = @tactics.repeat_tac(@tactics.strip_tac)
  thm_store.set("P_CONJ_Q_DISJ_Q_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) && q(s) || q(s) → q(s)")), t248))
}

///|
/// `P_CONJ_Q_DISJ_Q_lemma1`
pub fn p_conj_q_disj_q_lemma1() -> @kernel.Thm {
  thm_store.get("P_CONJ_Q_DISJ_Q_lemma1")
}

///|
/// P_CONJ_Q_DISJ_Q_lemma2
fn step_115() -> Unit raise {
  let t249 = @simp.asm_rewrite_tac(@list.List([]))
  let t250 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t249)
  thm_store.set("P_CONJ_Q_DISJ_Q_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, q(s) → p(s) && q(s) || q(s)")), t250))
}

///|
/// `P_CONJ_Q_DISJ_Q_lemma2`
pub fn p_conj_q_disj_q_lemma2() -> @kernel.Thm {
  thm_store.get("P_CONJ_Q_DISJ_Q_lemma2")
}

///|
/// P_CONJ_Q_DISJ_Q_lemma
fn step_116() -> Unit raise {
  let t251 = @bool.spec_all(p_conj_q_disj_q_lemma2())
  let t252 = @simp.asm_rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(p_conj_q_disj_q_lemma1()), t251)]))
  thm_store.set("P_CONJ_Q_DISJ_Q_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) && q(s) || q(s)) == q(s)")), t252))
}

///|
/// `P_CONJ_Q_DISJ_Q_lemma`
pub fn p_conj_q_disj_q_lemma() -> @kernel.Thm {
  thm_store.get("P_CONJ_Q_DISJ_Q_lemma")
}

///|
/// P_AND_Q_OR_Q_lemma
fn step_117() -> Unit raise {
  let t255 = @simp.rewrite_tac(@list.List([@bool.gen_all(@hol88.mk_abs(@bool.specl(@list.List([p(), q()]), p_conj_q_disj_q_lemma()))), @class.eta_ax()]))
  let t254 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t253 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t256 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t253), t254), t255)
  thm_store.set("P_AND_Q_OR_Q_lemma", @aux_definitions.prove_thm("P_AND_Q_OR_Q_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_bslash_slash_star(op_slash_bslash_star(p, q), q) == q"), t256))
}

///|
/// `P_AND_Q_OR_Q_lemma`
pub fn p_and_q_or_q_lemma() -> @kernel.Thm {
  thm_store.get("P_AND_Q_OR_Q_lemma")
}

///|
/// P_DISJ_Q_CONJ_Q_lemma1
fn step_118() -> Unit raise {
  let t257 = @tactics.repeat_tac(@tactics.strip_tac)
  thm_store.set("P_DISJ_Q_CONJ_Q_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) || q(s)) && q(s) → q(s)")), t257))
}

///|
/// `P_DISJ_Q_CONJ_Q_lemma1`
pub fn p_disj_q_conj_q_lemma1() -> @kernel.Thm {
  thm_store.get("P_DISJ_Q_CONJ_Q_lemma1")
}

///|
/// P_DISJ_Q_CONJ_Q_lemma2
fn step_119() -> Unit raise {
  let t258 = @simp.asm_rewrite_tac(@list.List([]))
  let t259 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t258)
  thm_store.set("P_DISJ_Q_CONJ_Q_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, q(s) → (p(s) || q(s)) && q(s)")), t259))
}

///|
/// `P_DISJ_Q_CONJ_Q_lemma2`
pub fn p_disj_q_conj_q_lemma2() -> @kernel.Thm {
  thm_store.get("P_DISJ_Q_CONJ_Q_lemma2")
}

///|
/// P_DISJ_Q_CONJ_Q_lemma
fn step_120() -> Unit raise {
  let t260 = @bool.spec_all(p_disj_q_conj_q_lemma2())
  let t261 = @simp.asm_rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(p_disj_q_conj_q_lemma1()), t260)]))
  thm_store.set("P_DISJ_Q_CONJ_Q_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, ((p(s) || q(s)) && q(s)) == q(s)")), t261))
}

///|
/// `P_DISJ_Q_CONJ_Q_lemma`
pub fn p_disj_q_conj_q_lemma() -> @kernel.Thm {
  thm_store.get("P_DISJ_Q_CONJ_Q_lemma")
}

///|
/// P_OR_Q_AND_Q_lemma
fn step_121() -> Unit raise {
  let t264 = @simp.rewrite_tac(@list.List([@bool.gen_all(@hol88.mk_abs(@bool.specl(@list.List([p(), q()]), p_disj_q_conj_q_lemma()))), @class.eta_ax()]))
  let t263 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t262 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t265 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t262), t263), t264)
  thm_store.set("P_OR_Q_AND_Q_lemma", @aux_definitions.prove_thm("P_OR_Q_AND_Q_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_slash_bslash_star(op_bslash_slash_star(p, q), q) == q"), t265))
}

///|
/// `P_OR_Q_AND_Q_lemma`
pub fn p_or_q_and_q_lemma() -> @kernel.Thm {
  thm_store.get("P_OR_Q_AND_Q_lemma")
}

///|
/// NOT_OR_AND_NOT_lemma
fn step_122() -> Unit raise {
  let t268 = @simp.rewrite_tac(@list.List([@class.not_clauses(), @class.de_morgan_thm()]))
  let t267 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t266 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t269 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t266), t267), t268)
  thm_store.set("NOT_OR_AND_NOT_lemma", @aux_definitions.prove_thm("NOT_OR_AND_NOT_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, Not(op_bslash_slash_star(p, q)) == op_slash_bslash_star(Not(p), Not(q))"), t269))
}

///|
/// `NOT_OR_AND_NOT_lemma`
pub fn not_or_and_not_lemma() -> @kernel.Thm {
  thm_store.get("NOT_OR_AND_NOT_lemma")
}

///|
/// NOT_AND_OR_NOT_lemma
fn step_123() -> Unit raise {
  let t272 = @simp.rewrite_tac(@list.List([@class.not_clauses(), @class.de_morgan_thm()]))
  let t271 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t270 = @simp.rewrite_tac(@list.List([not_def1(), and_def(), or_def()]))
  let t273 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t270), t271), t272)
  thm_store.set("NOT_AND_OR_NOT_lemma", @aux_definitions.prove_thm("NOT_AND_OR_NOT_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, Not(op_slash_bslash_star(p, q)) == op_bslash_slash_star(Not(p), Not(q))"), t273))
}

///|
/// `NOT_AND_OR_NOT_lemma`
pub fn not_and_or_not_lemma() -> @kernel.Thm {
  thm_store.get("NOT_AND_OR_NOT_lemma")
}

///|
/// NOT_IMPLY_OR_lemma
fn step_124() -> Unit raise {
  let t276 = @simp.rewrite_tac(@list.List([@hol88.imp_disj_thm()]))
  let t275 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t274 = @simp.rewrite_tac(@list.List([not_def1(), or_def()]))
  let t277 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t274), t275), t276)
  thm_store.set("NOT_IMPLY_OR_lemma", @aux_definitions.prove_thm("NOT_IMPLY_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, Not(p, s) → q(s)) == (∀ s : A, op_bslash_slash_star(p, q, s))"), t277))
}

///|
/// `NOT_IMPLY_OR_lemma`
pub fn not_imply_or_lemma() -> @kernel.Thm {
  thm_store.get("NOT_IMPLY_OR_lemma")
}

///|
/// IMPLY_OR_lemma
fn step_125() -> Unit raise {
  let t280 = @simp.rewrite_tac(@list.List([@hol88.imp_disj_thm()]))
  let t279 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t278 = @simp.rewrite_tac(@list.List([not_def1(), or_def()]))
  let t281 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t278), t279), t280)
  thm_store.set("IMPLY_OR_lemma", @aux_definitions.prove_thm("IMPLY_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, p(s) → q(s)) == (∀ s : A, op_bslash_slash_star(Not(p), q, s))"), t281))
}

///|
/// `IMPLY_OR_lemma`
pub fn imply_or_lemma() -> @kernel.Thm {
  thm_store.get("IMPLY_OR_lemma")
}

///|
/// OR_IMPLY_lemma
fn step_126() -> Unit raise {
  let t284 = @simp.rewrite_tac(@list.List([@hol88.imp_disj_thm(), @class.not_clauses()]))
  let t283 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t282 = @simp.rewrite_tac(@list.List([not_def1(), or_def()]))
  let t285 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t282), t283), t284)
  thm_store.set("OR_IMPLY_lemma", @aux_definitions.prove_thm("OR_IMPLY_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, op_bslash_slash_star(p, q, s)) == (∀ s : A, Not(p, s) → q(s))"), t285))
}

///|
/// `OR_IMPLY_lemma`
pub fn or_imply_lemma() -> @kernel.Thm {
  thm_store.get("OR_IMPLY_lemma")
}

///|
/// NOT_OR_IMPLY_lemma
fn step_127() -> Unit raise {
  let t288 = @simp.rewrite_tac(@list.List([@hol88.imp_disj_thm(), @class.not_clauses()]))
  let t287 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t286 = @simp.rewrite_tac(@list.List([not_def1(), or_def()]))
  let t289 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t286), t287), t288)
  thm_store.set("NOT_OR_IMPLY_lemma", @aux_definitions.prove_thm("NOT_OR_IMPLY_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, op_bslash_slash_star(Not(p), q, s)) == (∀ s : A, p(s) → q(s))"), t289))
}

///|
/// `NOT_OR_IMPLY_lemma`
pub fn not_or_imply_lemma() -> @kernel.Thm {
  thm_store.get("NOT_OR_IMPLY_lemma")
}

///|
/// DISJ_CONJ_lemma1
fn step_128() -> Unit raise {
  let t290 = @simp.asm_rewrite_tac(@list.List([]))
  let t291 = @simp.asm_rewrite_tac(@list.List([]))
  let t292 = @simp.asm_rewrite_tac(@list.List([]))
  let t293 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t292, t291, t290])
  let t294 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t293)
  thm_store.set("DISJ_CONJ_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) || q(s) && r(s) → (p(s) || q(s)) && (p(s) || r(s))")), t294))
}

///|
/// `DISJ_CONJ_lemma1`
pub fn disj_conj_lemma1() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_lemma1")
}

///|
/// DISJ_CONJ_lemma2
fn step_129() -> Unit raise {
  let t295 = @simp.asm_rewrite_tac(@list.List([]))
  let t296 = @simp.asm_rewrite_tac(@list.List([]))
  let t297 = @simp.asm_rewrite_tac(@list.List([]))
  let t298 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t297, t296, t295])
  let t299 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t298)
  thm_store.set("DISJ_CONJ_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) || q(s)) && (p(s) || r(s)) → p(s) || q(s) && r(s)")), t299))
}

///|
/// `DISJ_CONJ_lemma2`
pub fn disj_conj_lemma2() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_lemma2")
}

///|
/// DISJ_CONJ_lemma
fn step_130() -> Unit raise {
  let t300 = @bool.spec_all(disj_conj_lemma2())
  let t301 = @simp.rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(disj_conj_lemma1()), t300)]))
  thm_store.set("DISJ_CONJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) || q(s) && r(s)) == ((p(s) || q(s)) && (p(s) || r(s)))")), t301))
}

///|
/// `DISJ_CONJ_lemma`
pub fn disj_conj_lemma() -> @kernel.Thm {
  thm_store.get("DISJ_CONJ_lemma")
}

///|
/// OR_AND_DISTR_lemma
fn step_131() -> Unit raise {
  let t304 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), disj_conj_lemma())))
  let t303 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t302 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t305 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t302), t303), t304)
  thm_store.set("OR_AND_DISTR_lemma", @aux_definitions.prove_thm("OR_AND_DISTR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_bslash_slash_star(p, op_slash_bslash_star(q, r)) == op_slash_bslash_star(op_bslash_slash_star(p, q), op_bslash_slash_star(p, r))"), t305))
}

///|
/// `OR_AND_DISTR_lemma`
pub fn or_and_distr_lemma() -> @kernel.Thm {
  thm_store.get("OR_AND_DISTR_lemma")
}

///|
/// CONJ_DISJ_lemma1
fn step_132() -> Unit raise {
  let t306 = @simp.asm_rewrite_tac(@list.List([]))
  let t307 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t306])
  let t308 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t307)
  thm_store.set("CONJ_DISJ_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && (q(s) || r(s)) → p(s) && q(s) || p(s) && r(s)")), t308))
}

///|
/// `CONJ_DISJ_lemma1`
pub fn conj_disj_lemma1() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_lemma1")
}

///|
/// CONJ_DISJ_lemma2
fn step_133() -> Unit raise {
  let t309 = @simp.asm_rewrite_tac(@list.List([]))
  let t310 = @simp.asm_rewrite_tac(@list.List([]))
  let t311 = @simp.asm_rewrite_tac(@list.List([]))
  let t312 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t311, t310, t309])
  let t313 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t312)
  thm_store.set("CONJ_DISJ_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, p(s) && q(s) || p(s) && r(s) → p(s) && (q(s) || r(s))")), t313))
}

///|
/// `CONJ_DISJ_lemma2`
pub fn conj_disj_lemma2() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_lemma2")
}

///|
/// CONJ_DISJ_lemma
fn step_134() -> Unit raise {
  let t314 = @bool.spec_all(conj_disj_lemma2())
  let t315 = @simp.rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(conj_disj_lemma1()), t314)]))
  thm_store.set("CONJ_DISJ_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, ∀ s : A, (p(s) && (q(s) || r(s))) == (p(s) && q(s) || p(s) && r(s))")), t315))
}

///|
/// `CONJ_DISJ_lemma`
pub fn conj_disj_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_lemma")
}

///|
/// AND_OR_DISTR_lemma
fn step_135() -> Unit raise {
  let t318 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p(), q(), r()]), conj_disj_lemma())))
  let t317 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t316 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t319 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t316), t317), t318)
  thm_store.set("AND_OR_DISTR_lemma", @aux_definitions.prove_thm("AND_OR_DISTR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ r : (A) -> Bool, op_slash_bslash_star(p, op_bslash_slash_star(q, r)) == op_bslash_slash_star(op_slash_bslash_star(p, q), op_slash_bslash_star(p, r))"), t319))
}

///|
/// `AND_OR_DISTR_lemma`
pub fn and_or_distr_lemma() -> @kernel.Thm {
  thm_store.get("AND_OR_DISTR_lemma")
}

///|
/// NOT_IMPLIES_False_lemma
fn step_136() -> Unit raise {
  let t321 = @simp.rewrite_tac(@list.List([]))
  let t320 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t322 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([false_def(), not_def1()])), t320), t321)
  thm_store.set("NOT_IMPLIES_False_lemma", @aux_definitions.prove_thm("NOT_IMPLIES_False_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, (∀ s : A, Not(p, s)) → (∀ s : A, p(s) == False(s))"), t322))
}

///|
/// `NOT_IMPLIES_False_lemma`
pub fn not_implies_false_lemma() -> @kernel.Thm {
  thm_store.get("NOT_IMPLIES_False_lemma")
}

///|
/// NOT_P_IMPLIES_P_EQ_False_lemma
fn step_137() -> Unit raise {
  let t325 = @simp.rewrite_tac(@list.List([@class.eta_ax()]))
  let t324 = @tactics.undisch_tac(@term_syntax.parse_term("((s : A) => (p : (A) -> Bool)(s)) == ((s : A) => False(s))"))
  let t323 = @tactics.assume_tac(@hol88.mk_abs(@bool.undisch_all(@bool.spec_all(not_implies_false_lemma()))))
  let t326 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t323), t324), t325)
  thm_store.set("NOT_P_IMPLIES_P_EQ_False_lemma", @aux_definitions.prove_thm("NOT_P_IMPLIES_P_EQ_False_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, (∀ s : A, Not(p, s)) → p == False"), t326))
}

///|
/// `NOT_P_IMPLIES_P_EQ_False_lemma`
pub fn not_p_implies_p_eq_false_lemma() -> @kernel.Thm {
  thm_store.get("NOT_P_IMPLIES_P_EQ_False_lemma")
}

///|
/// NOT_AND_IMPLIES_lemma
fn step_138() -> Unit raise {
  let t328 = @simp.rewrite_tac(@list.List([@class.de_morgan_thm(), @class.not_clauses(), @hol88.imp_disj_thm()]))
  let t327 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t329 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([not_def1(), and_def()])), t327), t328)
  thm_store.set("NOT_AND_IMPLIES_lemma", @aux_definitions.prove_thm("NOT_AND_IMPLIES_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, Not(op_slash_bslash_star(p, q), s)) == (∀ s : A, p(s) → Not(q, s))"), t329))
}

///|
/// `NOT_AND_IMPLIES_lemma`
pub fn not_and_implies_lemma() -> @kernel.Thm {
  thm_store.get("NOT_AND_IMPLIES_lemma")
}

///|
/// NOT_AND_IMPLIES_lemma1
fn step_139() -> Unit raise {
  let t330 = @simp.rewrite_tac(@list.List([not_and_implies_lemma()]))
  thm_store.set("NOT_AND_IMPLIES_lemma1", @aux_definitions.prove_thm("NOT_AND_IMPLIES_lemma1", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, Not(op_slash_bslash_star(p, q), s)) → (∀ s : A, p(s) → Not(q, s))"), t330))
}

///|
/// `NOT_AND_IMPLIES_lemma1`
pub fn not_and_implies_lemma1() -> @kernel.Thm {
  thm_store.get("NOT_AND_IMPLIES_lemma1")
}

///|
/// NOT_AND_IMPLIES_lemma2
fn step_140() -> Unit raise {
  let t332 = @tactics.repeat_tac(@tactics.strip_tac)
  let t331 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t333 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([not_and_implies_lemma(), not_def1()])), t331), t332), @hol88.res_tac)
  thm_store.set("NOT_AND_IMPLIES_lemma2", @aux_definitions.prove_thm("NOT_AND_IMPLIES_lemma2", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, Not(op_slash_bslash_star(p, q), s)) → (∀ s : A, q(s) → Not(p, s))"), t333))
}

///|
/// `NOT_AND_IMPLIES_lemma2`
pub fn not_and_implies_lemma2() -> @kernel.Thm {
  thm_store.get("NOT_AND_IMPLIES_lemma2")
}

///|
/// CONJ_DISJ_IMPLY_lemma1
fn step_141() -> Unit raise {
  let t334 = @tactics.repeat_tac(@tactics.strip_tac)
  thm_store.set("CONJ_DISJ_IMPLY_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) && (p(s) || q(s)) → p(s)")), t334))
}

///|
/// `CONJ_DISJ_IMPLY_lemma1`
pub fn conj_disj_imply_lemma1() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_IMPLY_lemma1")
}

///|
/// CONJ_DISJ_IMPLY_lemma2
fn step_142() -> Unit raise {
  let t335 = @simp.asm_rewrite_tac(@list.List([]))
  let t336 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t335])
  let t337 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t336)
  thm_store.set("CONJ_DISJ_IMPLY_lemma2", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) → p(s) && (p(s) || q(s))")), t337))
}

///|
/// `CONJ_DISJ_IMPLY_lemma2`
pub fn conj_disj_imply_lemma2() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_IMPLY_lemma2")
}

///|
/// CONJ_DISJ_IMPLY_lemma
fn step_143() -> Unit raise {
  let t338 = @bool.spec_all(conj_disj_imply_lemma2())
  let t339 = @simp.rewrite_tac(@list.List([@bool.imp_antisym_rule(@bool.spec_all(conj_disj_imply_lemma1()), t338)]))
  thm_store.set("CONJ_DISJ_IMPLY_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, (p(s) && (p(s) || q(s))) == p(s)")), t339))
}

///|
/// `CONJ_DISJ_IMPLY_lemma`
pub fn conj_disj_imply_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_IMPLY_lemma")
}

///|
/// CONJ_DISJ_ABS_IMPLY_lemma
fn step_144() -> Unit raise {
  let t340 = @simp.rewrite_tac(@list.List([conj_disj_imply_lemma(), @class.eta_ax()]))
  let t341 = @tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t340)
  thm_store.set("CONJ_DISJ_ABS_IMPLY_lemma", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ((s : A) => p(s) && (p(s) || q(s))) == p")), t341))
}

///|
/// `CONJ_DISJ_ABS_IMPLY_lemma`
pub fn conj_disj_abs_imply_lemma() -> @kernel.Thm {
  thm_store.get("CONJ_DISJ_ABS_IMPLY_lemma")
}

///|
/// AND_OR_EQ_lemma
fn step_145() -> Unit raise {
  let t344 = @simp.rewrite_tac(@list.List([conj_disj_abs_imply_lemma()]))
  let t343 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t342 = @simp.rewrite_tac(@list.List([and_def(), or_def()]))
  let t345 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t342), t343), t344)
  thm_store.set("AND_OR_EQ_lemma", @aux_definitions.prove_thm("AND_OR_EQ_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_slash_bslash_star(p, op_bslash_slash_star(p, q)) == p"), t345))
}

///|
/// `AND_OR_EQ_lemma`
pub fn and_or_eq_lemma() -> @kernel.Thm {
  thm_store.get("AND_OR_EQ_lemma")
}

///|
/// AND_OR_EQ_AND_COMM_OR_lemma
fn step_146() -> Unit raise {
  let t348 = @simp.rewrite_tac(@list.List([and_or_eq_lemma()]))
  let t347 = @simp.once_rewrite_tac(@list.List([or_comm_lemma()]))
  let t346 = @simp.rewrite_tac(@list.List([and_or_eq_lemma()]))
  let t349 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t346), t347), t348)
  thm_store.set("AND_OR_EQ_AND_COMM_OR_lemma", @aux_definitions.prove_thm("AND_OR_EQ_AND_COMM_OR_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, op_slash_bslash_star(p, op_bslash_slash_star(q, p)) == op_slash_bslash_star(p, op_bslash_slash_star(p, q))"), t349))
}

///|
/// `AND_OR_EQ_AND_COMM_OR_lemma`
pub fn and_or_eq_and_comm_or_lemma() -> @kernel.Thm {
  thm_store.get("AND_OR_EQ_AND_COMM_OR_lemma")
}

///|
/// IMPLY_WEAK_lemma
fn step_147() -> Unit raise {
  let t352 = @simp.asm_rewrite_tac(@list.List([]))
  let t351 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t350 = @simp.rewrite_tac(@list.List([or_def()]))
  let t353 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t350), t351), t352)
  thm_store.set("IMPLY_WEAK_lemma", @aux_definitions.prove_thm("IMPLY_WEAK_lemma", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, (∀ s : A, p(s)) → (∀ s : A, op_bslash_slash_star(p, q, s))"), t353))
}

///|
/// `IMPLY_WEAK_lemma`
pub fn imply_weak_lemma() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma")
}

///|
/// IMPLY_WEAK_lemma_b
fn step_148() -> Unit raise {
  let t356 = @simp.asm_rewrite_tac(@list.List([]))
  let t355 = @tactics.conv_tac(@equal.depth_conv(@equal.beta_conv))
  let t354 = @simp.rewrite_tac(@list.List([or_def()]))
  let t357 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t354), t355), t356)
  thm_store.set("IMPLY_WEAK_lemma_b", @aux_definitions.prove_thm("IMPLY_WEAK_lemma_b", @term_syntax.parse_term("∀ p : (A) -> Bool, ∀ q : (A) -> Bool, ∀ s : A, p(s) → op_bslash_slash_star(p, q, s)"), t357))
}

///|
/// `IMPLY_WEAK_lemma_b`
pub fn imply_weak_lemma_b() -> @kernel.Thm {
  thm_store.get("IMPLY_WEAK_lemma_b")
}

///|
/// ALL_AND_lemma1
fn step_149() -> Unit raise {
  let t360 = @simp.asm_rewrite_tac(@list.List([]))
  let t361 = @tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t360)
  let t358 = @simp.asm_rewrite_tac(@list.List([]))
  let t359 = @list.List([@simp.asm_rewrite_tac(@list.List([])), t358])
  let t362 = @list.List([@tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t359), t361])
  let t363 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t362)
  thm_store.set("ALL_AND_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ i : Num, ∀ s : A, (∀ i : Num, P(i, s)) == (P(i, s) && (∀ i : Num, P(i, s)))")), t363))
}

///|
/// `ALL_AND_lemma1`
pub fn all_and_lemma1() -> @kernel.Thm {
  thm_store.get("ALL_AND_lemma1")
}

///|
/// ALL_OR_lemma1
fn step_150() -> Unit raise {
  let t367 = @simp.asm_rewrite_tac(@list.List([]))
  let t368 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num)")), t367)
  let t366 = @simp.asm_rewrite_tac(@list.List([]))
  let t369 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(i : Num)")), t366), t368])
  let t370 = @tactics.thenl(@tactics.repeat_tac(@tactics.strip_tac), t369)
  let t365 = @simp.asm_rewrite_tac(@list.List([]))
  let t364 = @tactics.exists_tac(@term_syntax.parse_term("(i' : Num)"))
  let t371 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.disj2_tac), t364), t365), t370])
  let t372 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.eq_tac), t371)
  thm_store.set("ALL_OR_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ i : Num, ∀ s : A, (∃ i : Num, P(i, s)) == (P(i, s) || (∃ i : Num, P(i, s)))")), t372))
}

///|
/// `ALL_OR_lemma1`
pub fn all_or_lemma1() -> @kernel.Thm {
  thm_store.get("ALL_OR_lemma1")
}

///|
/// ALL_OR_lemma
fn step_151() -> Unit raise {
  let t374 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.specl(@list.List([p_v1(), i()]), all_or_lemma1())))
  let t373 = @simp.rewrite_tac(@list.List([exists_def(), or_def()]))
  let t375 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t373), @tactics.beta_tac), t374)
  thm_store.set("ALL_OR_lemma", @aux_definitions.prove_thm("ALL_OR_lemma", @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ i : Num, op_q_star(P) == op_bslash_slash_star(P(i), op_q_star(P))"), t375))
}

///|
/// `ALL_OR_lemma`
pub fn all_or_lemma() -> @kernel.Thm {
  thm_store.get("ALL_OR_lemma")
}

///|
/// ALL_i_OR_lemma1
fn step_152() -> Unit raise {
  let t389 = @simp.asm_rewrite_tac(@list.List([]))
  let t388 = @simp.rewrite_tac(@list.List([or_le_n_def(), or_def()]))
  let t390 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("SUC((i : Num))"))), t388), @tactics.beta_tac), t389)
  let t387 = @simp.asm_rewrite_tac(@list.List([or_le_n_def()]))
  let t391 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.exists_tac(@term_syntax.parse_term("0"))), t387), t390])
  let t386 = @tactics.spec_tac(i(), i())
  let t392 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.undisch_tac(@term_syntax.parse_term("(P : (Num, A) -> Bool)((i : Num), (s : A))"))), t386), @nums.induct_tac), t391)
  let t381 = @simp.asm_rewrite_tac(@list.List([]))
  let t382 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("SUC((i : Num))")), t381)
  let t380 = @simp.asm_rewrite_tac(@list.List([]))
  let t383 = @list.List([@tactics.then_tac(@tactics.then_tac(@hol88.res_tac, @tactics.exists_tac(@term_syntax.parse_term("(i' : Num)"))), t380), t382])
  let t379 = @tactics.repeat_tac(@tactics.strip_tac)
  let t384 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_le_n_def(), or_def()])), @tactics.beta_tac), t379), t383)
  let t378 = @simp.asm_rewrite_tac(@list.List([]))
  let t377 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t385 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([or_le_n_def()])), @tactics.disch_tac), t377), t378), t384])
  let t376 = @tactics.spec_tac(i(), i())
  let t393 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.strip_tac, @tactics.undisch_tac(@term_syntax.parse_term("op_bslash_lt_eq_slash_star((P : (Num, A) -> Bool), (i : Num), (s : A))"))), t376), @nums.induct_tac), t385), t392])
  let t394 = @tactics.thenl(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), @tactics.eq_tac), t393)
  thm_store.set("ALL_i_OR_lemma1", @tactics.tac_proof((@list.List([]), @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ∀ s : A, (∃ i : Num, op_bslash_lt_eq_slash_star(P, i, s)) == (∃ i : Num, P(i, s))")), t394))
}

///|
/// `ALL_i_OR_lemma1`
pub fn all_i_or_lemma1() -> @kernel.Thm {
  thm_store.get("ALL_i_OR_lemma1")
}

///|
/// ALL_i_OR_lemma
fn step_153() -> Unit raise {
  let t395 = @tactics.strip_assume_tac(@hol88.mk_abs(@bool.spec(p_v1(), all_i_or_lemma1())))
  let t396 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([exists_def()])), @tactics.gen_tac), t395)
  thm_store.set("ALL_i_OR_lemma", @aux_definitions.prove_thm("ALL_i_OR_lemma", @term_syntax.parse_term("∀ P : (Num, A) -> Bool, ((s : A) => ∃ i : Num, op_bslash_lt_eq_slash_star(P, i, s)) == op_q_star(P)"), t396))
}

///|
/// `ALL_i_OR_lemma`
pub fn all_i_or_lemma() -> @kernel.Thm {
  thm_store.get("ALL_i_OR_lemma")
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
  step_133()
  step_134()
  step_135()
  step_136()
  step_137()
  step_138()
  step_139()
  step_140()
  step_141()
  step_142()
  step_143()
  step_144()
  step_145()
  step_146()
  step_147()
  step_148()
  step_149()
  step_150()
  step_151()
  step_152()
  step_153()
}
