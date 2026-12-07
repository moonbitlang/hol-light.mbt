// Translated from upstream Examples/ste.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Examples/ste")

///|
/// Examples/ste.ml:8
fn step_1() -> Unit {
  @printer.parse_as_infix("&&", (16L, "right"))
}

///|
/// Examples/ste.ml:9
fn step_2() -> Unit {
  @printer.parse_as_infix("<<=", (14L, "right"))
}

///|
/// Examples/ste.ml:10
fn step_3() -> Unit {
  @printer.parse_as_infix(">->", (13L, "right"))
}

///|
/// Examples/ste.ml:11
fn step_4() -> Unit {
  @printer.parse_as_infix(">~~>", (6L, "right"))
}

///|
/// `node_INDUCT`
pub fn node_induct() -> @kernel.Thm {
  thm_store.get("node_INDUCT")
}

///|
/// `node_RECURSION`
pub fn node_recursion() -> @kernel.Thm {
  thm_store.get("node_RECURSION")
}

///|
/// node_INDUCT, node_RECURSION
fn step_5() -> Unit raise {
  let (node_induct, node_recursion) = @ind_types.define_type("enum Node { Node(Num) }")
  thm_store.set("node_INDUCT", node_induct)
  thm_store.set("node_RECURSION", node_recursion)
}

///|
/// `propform_INDUCT`
pub fn propform_induct() -> @kernel.Thm {
  thm_store.get("propform_INDUCT")
}

///|
/// `propform_RECURSION`
pub fn propform_recursion() -> @kernel.Thm {
  thm_store.get("propform_RECURSION")
}

///|
/// propform_INDUCT, propform_RECURSION
fn step_6() -> Unit raise {
  let (propform_induct, propform_recursion) = @ind_types.define_type("enum Propform { Propform(((Num) -> Bool) -> Bool) }")
  thm_store.set("propform_INDUCT", propform_induct)
  thm_store.set("propform_RECURSION", propform_recursion)
}

///|
/// eval
fn step_7() -> Unit raise {
  let t1 = @term_syntax.parse_term("(eval : (Propform, (Num) -> Bool) -> Bool)(Propform((p : ((Num) -> Bool) -> Bool)), (v : (Num) -> Bool)) == p(v)")
  thm_store.set("eval", @recursion.new_recursive_definition(propform_recursion())(t1))
}

///|
/// `eval`
pub fn eval() -> @kernel.Thm {
  thm_store.get("eval")
}

///|
/// `quat_INDUCT`
pub fn quat_induct() -> @kernel.Thm {
  thm_store.get("quat_INDUCT")
}

///|
/// `quat_RECURSION`
pub fn quat_recursion() -> @kernel.Thm {
  thm_store.get("quat_RECURSION")
}

///|
/// quat_INDUCT, quat_RECURSION
fn step_8() -> Unit raise {
  let (quat_induct, quat_recursion) = @ind_types.define_type("enum Quat { X; ZERO; ONE; TOP }")
  thm_store.set("quat_INDUCT", quat_induct)
  thm_store.set("quat_RECURSION", quat_recursion)
}

///|
/// quat_DISTINCT
fn step_9() -> Unit raise {
  thm_store.set("quat_DISTINCT", @ind_types.prove_constructors_distinct(quat_recursion()))
}

///|
/// `quat_DISTINCT`
pub fn quat_distinct() -> @kernel.Thm {
  thm_store.get("quat_DISTINCT")
}

///|
/// qle
fn step_10() -> Unit raise {
  thm_store.set("qle", @pair.new_definition(@term_syntax.parse_term("(op_lt_lt_eq : (Quat, Quat) -> Bool)((x : Quat), (y : Quat)) == (x == X || y == TOP || x == y)")))
}

///|
/// `qle`
pub fn qle() -> @kernel.Thm {
  thm_store.get("qle")
}

///|
/// qjoin
fn step_11() -> Unit raise {
  thm_store.set("qjoin", @pair.new_definition(@term_syntax.parse_term("(op_amp_amp : (Quat, Quat) -> Quat)((x : Quat), (y : Quat)) == (if op_lt_lt_eq(x, y) { y } else { if op_lt_lt_eq(y, x) { x } else { TOP } })")))
}

///|
/// `qjoin`
pub fn qjoin() -> @kernel.Thm {
  thm_store.get("qjoin")
}

///|
/// QLE_REFL
fn step_12() -> Unit raise {
  let t2 = @simp.rewrite_tac(@list.List([qle()]))
  thm_store.set("QLE_REFL", @tactics.prove(@term_syntax.parse_term("∀ x : Quat, op_lt_lt_eq(x, x)"), t2))
}

///|
/// `QLE_REFL`
pub fn qle_refl() -> @kernel.Thm {
  thm_store.get("QLE_REFL")
}

///|
/// QLE_TRANS
fn step_13() -> Unit raise {
  let t4 = @simp.rewrite_tac(@list.List([qle(), quat_distinct()]))
  let t3 = @tactics.repeat_tac(@tactics.conj_tac)
  let t5 = @tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(quat_induct()), t3)), t4)
  thm_store.set("QLE_TRANS", @tactics.prove(@term_syntax.parse_term("∀ x : Quat, ∀ y : Quat, ∀ z : Quat, op_lt_lt_eq(x, y) && op_lt_lt_eq(y, z) → op_lt_lt_eq(x, z)"), t5))
}

///|
/// `QLE_TRANS`
pub fn qle_trans() -> @kernel.Thm {
  thm_store.get("QLE_TRANS")
}

///|
/// QLE_LJOIN
fn step_14() -> Unit raise {
  let t7 = @simp.rewrite_tac(@list.List([qjoin(), qle(), quat_distinct()]))
  let t6 = @tactics.repeat_tac(@tactics.conj_tac)
  let t8 = @tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(quat_induct()), t6)), t7)
  thm_store.set("QLE_LJOIN", @tactics.prove(@term_syntax.parse_term("∀ x : Quat, ∀ y : Quat, ∀ z : Quat, op_lt_lt_eq(op_amp_amp(x, y), z) == (op_lt_lt_eq(x, z) && op_lt_lt_eq(y, z))"), t8))
}

///|
/// `QLE_LJOIN`
pub fn qle_ljoin() -> @kernel.Thm {
  thm_store.get("QLE_LJOIN")
}

///|
/// QLE_RJOIN
fn step_15() -> Unit raise {
  let t10 = @simp.rewrite_tac(@list.List([qjoin(), qle(), quat_distinct()]))
  let t9 = @tactics.repeat_tac(@tactics.conj_tac)
  let t11 = @tactics.then_tac(@tactics.repeat_tac(@tactics.then_tac(@tactics.match_mp_tac(quat_induct()), t9)), t10)
  thm_store.set("QLE_RJOIN", @tactics.prove(@term_syntax.parse_term("∀ x : Quat, ∀ y : Quat, op_lt_lt_eq(x, op_amp_amp(x, y)) && op_lt_lt_eq(y, op_amp_amp(x, y))"), t11))
}

///|
/// `QLE_RJOIN`
pub fn qle_rjoin() -> @kernel.Thm {
  thm_store.get("QLE_RJOIN")
}

///|
/// choice
fn step_16() -> Unit raise {
  thm_store.set("choice", @pair.new_definition(@term_syntax.parse_term("(op_gt_minus_gt : (Bool, Quat) -> Quat)((b : Bool), (x : Quat)) == (if b { x } else { X })")))
}

///|
/// `choice`
pub fn choice() -> @kernel.Thm {
  thm_store.get("choice")
}

///|
/// QLE_CHOICE
fn step_17() -> Unit raise {
  let t14 = @simp.rewrite_tac(@list.List([qle()]))
  let t13 = @simp.rewrite_tac(@list.List([]))
  let t12 = @simp.rewrite_tac(@list.List([choice()]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t12), @class.cond_cases_tac), t13), t14)
  thm_store.set("QLE_CHOICE", @tactics.prove(@term_syntax.parse_term("op_lt_lt_eq(op_gt_minus_gt((b : Bool), (x : Quat)), (y : Quat)) == (b → op_lt_lt_eq(x, y))"), t15))
}

///|
/// `QLE_CHOICE`
pub fn qle_choice() -> @kernel.Thm {
  thm_store.get("QLE_CHOICE")
}

///|
/// `trajform_INDUCT`
pub fn trajform_induct() -> @kernel.Thm {
  thm_store.get("trajform_INDUCT")
}

///|
/// `trajform_RECURSION`
pub fn trajform_recursion() -> @kernel.Thm {
  thm_store.get("trajform_RECURSION")
}

///|
/// trajform_INDUCT, trajform_RECURSION
fn step_18() -> Unit raise {
  let (trajform_induct, trajform_recursion) = @ind_types.define_type("enum Trajform { Is_0(Node); Is_1(Node); Andj(Trajform, Trajform); When(Trajform, Propform); Next(Trajform) }")
  thm_store.set("trajform_INDUCT", trajform_induct)
  thm_store.set("trajform_RECURSION", trajform_recursion)
}

///|
/// tholds
fn step_19() -> Unit raise {
  let t16 = @term_syntax.parse_term("(tholds : (Trajform, (Num, Node, (Num) -> Bool) -> Quat, (Num) -> Bool) -> Bool)(Is_0((nd : Node)), (seq : (Num, Node, (Num) -> Bool) -> Quat), (v : (Num) -> Bool)) == op_lt_lt_eq(ZERO, seq(0, nd, v)) && tholds(Is_1(nd), seq, v) == op_lt_lt_eq(ONE, seq(0, nd, v)) && tholds(Andj((tf1 : Trajform), (tf2 : Trajform)), seq, v) == (tholds(tf1, seq, v) && tholds(tf2, seq, v)) && tholds(When(tf1, (p : Propform)), seq, v) == (eval(p, v) → tholds(tf1, seq, v)) && tholds(Next(tf1), seq, v) == tholds(tf1, (t : Num) => seq(t + 1), v)")
  thm_store.set("tholds", @recursion.new_recursive_definition(trajform_recursion())(t16))
}

///|
/// `tholds`
pub fn tholds() -> @kernel.Thm {
  thm_store.get("tholds")
}

///|
/// defseq
fn step_20() -> Unit raise {
  let t17 = @term_syntax.parse_term("(defseq : (Trajform, Num, Node, (Num) -> Bool) -> Quat)(Is_0((n : Node)), (t : Num), (nd : Node), (v : (Num) -> Bool)) == op_gt_minus_gt(n == nd && t == 0, ZERO) && defseq(Is_1(n), t, nd, v) == op_gt_minus_gt(n == nd && t == 0, ONE) && defseq(Andj((tf1 : Trajform), (tf2 : Trajform)), t, nd, v) == op_amp_amp(defseq(tf1, t, nd, v), defseq(tf2, t, nd, v)) && defseq(When(tf1, (p : Propform)), t, nd, v) == op_gt_minus_gt(eval(p, v), defseq(tf1, t, nd, v)) && defseq(Next(tf1), t, nd, v) == op_gt_minus_gt(!(t == 0), defseq(tf1, t - 1, nd, v))")
  thm_store.set("defseq", @recursion.new_recursive_definition(trajform_recursion())(t17))
}

///|
/// `defseq`
pub fn defseq() -> @kernel.Thm {
  thm_store.get("defseq")
}

///|
/// DEFSEQ_MINIMAL
fn step_21() -> Unit raise {
  let t18 = @meson.meson_tac(@list.List([@nums.num_cases()]))
  let cases_lemma = @tactics.prove(@term_syntax.parse_term("(∀ t : Num, (P : (Num) -> Bool)(t)) == (P(0) && (∀ t : Num, P(SUC(t))))"), t18)
  let t27 = @simp.asm_rewrite_tac(@list.List([qle_choice(), @nums.not_suc(), @arith.add1(), @arith.add_sub()]))
  let t26 = @simp.once_rewrite_tac(@list.List([cases_lemma]))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.strip_tac), t26), t27)
  let t25 = @meson.meson_tac(@list.List([]))
  let t29 = @tactics.then_tac(@simp.rewrite_tac(@list.List([qle_choice()])), t25)
  let t30 = @simp.simp_tac(@list.List([qle_ljoin(), @theorems.forall_and_thm()]))
  let t24 = @meson.meson_tac(@list.List([]))
  let t23 = @simp.rewrite_tac(@list.List([qle_choice()]))
  let t31 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t23), t24)
  let t22 = @meson.meson_tac(@list.List([]))
  let t21 = @simp.rewrite_tac(@list.List([qle_choice()]))
  let t32 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t21), t22), t31, t30, t29, t28])
  let t20 = @tactics.repeat_tac(@tactics.conj_tac)
  let t19 = @simp.rewrite_tac(@list.List([defseq(), tholds()]))
  let t33 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(trajform_induct()), t19), t20), t32)
  thm_store.set("DEFSEQ_MINIMAL", @tactics.prove(@term_syntax.parse_term("∀ tf : Trajform, ∀ seq : (Num, Node, (Num) -> Bool) -> Quat, ∀ v : (Num) -> Bool, tholds(tf, seq, v) == (∀ t : Num, ∀ nd : Node, op_lt_lt_eq(defseq(tf, t, nd, v), seq(t, nd, v)))"), t33))
}

///|
/// `DEFSEQ_MINIMAL`
pub fn defseq_minimal() -> @kernel.Thm {
  thm_store.get("DEFSEQ_MINIMAL")
}

///|
/// trajectory
fn step_22() -> Unit raise {
  thm_store.set("trajectory", @pair.new_definition(@term_syntax.parse_term("(trajectory : (((_, _) -> Quat, _, _) -> Quat, (Num, _, _) -> Quat, _) -> Bool)((next : ((_, _) -> Quat, _, _) -> Quat), (seq : (Num, _, _) -> Quat), (v : _)) == (∀ t : Num, ∀ nd : _, op_lt_lt_eq(next(seq(t), nd, v), seq(t + 1, nd, v)))")))
}

///|
/// `trajectory`
pub fn trajectory() -> @kernel.Thm {
  thm_store.get("trajectory")
}

///|
/// deftraj
fn step_23() -> Unit raise {
  let t34 = @term_syntax.parse_term("(deftraj : (((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat, Trajform, Num, Node, (Num) -> Bool) -> Quat)((step : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat), (tf : Trajform), 0, (nd : Node), (v : (Num) -> Bool)) == defseq(tf, 0, nd, v) && deftraj(step, tf, SUC((t : Num)), nd, v) == op_amp_amp(defseq(tf, SUC(t), nd, v), step(deftraj(step, tf, t), nd, v))")
  thm_store.set("deftraj", @recursion.new_recursive_definition(@nums.num_recursion())(t34))
}

///|
/// `deftraj`
pub fn deftraj() -> @kernel.Thm {
  thm_store.get("deftraj")
}

///|
/// DEFTRAJ_DEFSEQ
fn step_24() -> Unit raise {
  let t35 = @simp.rewrite_tac(@list.List([deftraj(), qle_refl(), qle_rjoin()]))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @nums.induct_tac), t35)
  thm_store.set("DEFTRAJ_DEFSEQ", @tactics.prove(@term_syntax.parse_term("∀ tf : Trajform, ∀ t : Num, ∀ nd : Node, ∀ v : (Num) -> Bool, op_lt_lt_eq(defseq(tf, t, nd, v), deftraj((step : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat), tf, t, nd, v))"), t36))
}

///|
/// `DEFTRAJ_DEFSEQ`
pub fn deftraj_defseq() -> @kernel.Thm {
  thm_store.get("DEFTRAJ_DEFSEQ")
}

///|
/// TRAJECTORY_DEFTRAJ
fn step_25() -> Unit raise {
  let t38 = @simp.rewrite_tac(@list.List([@equal.gsym(@arith.add1()), deftraj(), qle_rjoin()]))
  let t37 = @simp.rewrite_tac(@list.List([trajectory()]))
  let t39 = @tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t37), t38)
  thm_store.set("TRAJECTORY_DEFTRAJ", @tactics.prove(@term_syntax.parse_term("∀ step : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat, ∀ tf : Trajform, ∀ v : (Num) -> Bool, trajectory(step, deftraj(step, tf), v)"), t39))
}

///|
/// `TRAJECTORY_DEFTRAJ`
pub fn trajectory_deftraj() -> @kernel.Thm {
  thm_store.get("TRAJECTORY_DEFTRAJ")
}

///|
/// monotonic
fn step_26() -> Unit raise {
  thm_store.set("monotonic", @pair.new_definition(@term_syntax.parse_term("(monotonic : (((_, _) -> Quat, _, _) -> Quat, _) -> Bool)((next : ((_, _) -> Quat, _, _) -> Quat), (v : _)) == (∀ s1 : (_, _) -> Quat, ∀ s2 : (_, _) -> Quat, (∀ nd : _, op_lt_lt_eq(s1(nd, v), s2(nd, v))) → (∀ nd : _, op_lt_lt_eq(next(s1, nd, v), next(s2, nd, v))))")))
}

///|
/// `monotonic`
pub fn monotonic() -> @kernel.Thm {
  thm_store.get("monotonic")
}

///|
/// DEFTRAJ_MINIMAL
fn step_27() -> Unit raise {
  let t43 = @meson.asm_meson_tac(@list.List([defseq_minimal(), qle_trans(), @arith.add1()]))
  let t42 = @simp.rewrite_tac(@list.List([deftraj(), qle_ljoin()]))
  let t41 = @list.List([@tactics.all_tac, @meson.meson_tac(@list.List([defseq_minimal(), deftraj_defseq(), qle_trans()]))])
  let t40 = @tactics.repeat_tac(@tactics.strip_tac)
  let t44 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([monotonic(), trajectory(), @theorems.right_imp_forall_thm()])), t40), @tactics.eq_tac), t41), @tactics.disch_tac), @nums.induct_tac), t42), t43)
  thm_store.set("DEFTRAJ_MINIMAL", @tactics.prove(@term_syntax.parse_term("∀ step : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat, ∀ v : (Num) -> Bool, monotonic(step, v) → (∀ tf : Trajform, ∀ seq : (Num, Node, (Num) -> Bool) -> Quat, trajectory(step, seq, v) → tholds(tf, seq, v) == (∀ t : Num, ∀ nd : Node, op_lt_lt_eq(deftraj(step, tf, t, nd, v), seq(t, nd, v))))"), t44))
}

///|
/// `DEFTRAJ_MINIMAL`
pub fn deftraj_minimal() -> @kernel.Thm {
  thm_store.get("DEFTRAJ_MINIMAL")
}

///|
/// ste
fn step_28() -> Unit raise {
  thm_store.set("ste", @pair.new_definition(@term_syntax.parse_term("(op_gt_tilde_tilde_gt : (Trajform, Trajform, ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat, (Num) -> Bool) -> Bool)((A : Trajform), (C : Trajform), (ckt : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat), (v : (Num) -> Bool)) == (∀ seq : (Num, Node, (Num) -> Bool) -> Quat, trajectory(ckt, seq, v) && tholds(A, seq, v) → tholds(C, seq, v))")))
}

///|
/// `ste`
pub fn ste() -> @kernel.Thm {
  thm_store.get("ste")
}

///|
/// STE_THM
fn step_29() -> Unit raise {
  let t45 = @meson.meson_tac(@list.List([ste(), deftraj_minimal(), defseq_minimal(), deftraj_defseq(), trajectory_deftraj(), qle_trans()]))
  thm_store.set("STE_THM", @tactics.prove(@term_syntax.parse_term("monotonic((ckt : ((Node, (Num) -> Bool) -> Quat, Node, (Num) -> Bool) -> Quat), (v : (Num) -> Bool)) → op_gt_tilde_tilde_gt((A : Trajform), (C : Trajform), ckt, v) == (∀ t : Num, ∀ nd : Node, op_lt_lt_eq(defseq(C, t, nd, v), deftraj(ckt, A, t, nd, v)))"), t45))
}

///|
/// `STE_THM`
pub fn ste_thm() -> @kernel.Thm {
  thm_store.get("STE_THM")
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
}
