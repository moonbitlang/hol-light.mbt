// Translated from upstream Permutation/morelist.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/morelist")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Permutation/morelist.ml:11
fn step_1() -> Unit {
  @printer.parse_as_infix("::", (23L, "right"))
}

///|
/// Permutation/morelist.ml:12
fn step_2() -> Unit raise {
  @preterm.override_interface("::", @term_syntax.parse_term("(CONS : (_, List[_]) -> List[_])"))
}

///|
/// `ASSERT_TAC`
pub fn assert_tac(x1 : @kernel.Term) -> @tactics.Tactic {
  let tm = x1
  @tactics.subgoal_then(tm, fn(x3 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s4 = @tactics.assume_tac(x3)
    fn(x5 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s4(x5)
    }
  })
}

///|
/// `SUFFICE_TAC`
pub fn suffice_tac(x6 : @list.List[@kernel.Thm], x7 : @kernel.Term) -> @tactics.Tactic {
  let thl = x6
  let tm = x7
  @tactics.subgoal_then(tm, fn(x9 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x9
    @meson.meson_tac(thl.prepend(th))
  })
}

///|
/// LIST_CASES_TAC
fn step_3() -> Unit raise {
  let t11 = @simp.asm_rewrite_tac(@list.List([]))
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.strip_tac), @lists.list_induct_tac), t11)
  let th = @tactics.prove(@term_syntax.parse_term("∀ P : (List[_]) -> Bool, P(NIL) && (∀ h : _, ∀ t : List[_], P(CONS(h, t))) → (∀ l : List[_], P(l))"), t12)
  let t13 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac)])
  list_cases_tac_c.set(@tactics.thenl(@tactics.then_tac(@tactics.match_mp_tac(th), @tactics.conj_tac), t13))
}

///|
let list_cases_tac_c : @lib.Cell[@tactics.Tactic] = @lib.Cell::new("LIST_CASES_TAC")

///|
/// `LIST_CASES_TAC`
pub fn list_cases_tac(x : @tactics.Goal) -> @tactics.Goalstate raise {
  (list_cases_tac_c.get())(x)
}

///|
/// NULL_EQ_NIL
fn step_4() -> Unit raise {
  let t14 = @tactics.then_tac(list_cases_tac, @simp.rewrite_tac(@list.List([@lists.thm("NULL"), @lists.thm("NOT_CONS_NIL")])))
  thm_store.set("NULL_EQ_NIL", @tactics.prove(@term_syntax.parse_term("∀ l : List[_], NULL(l) == (l == NIL)"), t14))
}

///|
/// NULL_LENGTH
fn step_5() -> Unit raise {
  let t15 = @tactics.then_tac(list_cases_tac, @simp.rewrite_tac(@list.List([@lists.thm("NULL"), @lists.thm("LENGTH"), @nums.thm("NOT_SUC")])))
  thm_store.set("NULL_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ l : List[_], NULL(l) == (LENGTH(l) == 0)"), t15))
}

///|
/// LENGTH_FILTER_LE
fn step_6() -> Unit raise {
  let t17 = @simp.asm_simp_tac(@list.List([@lists.thm("LENGTH"), @arith.thm("LE_SUC"), @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) → n <= SUC(m)"))]))
  let t16 = @simp.rewrite_tac(@list.List([@lists.thm("FILTER"), @lists.thm("LENGTH"), @arith.thm("LE_0")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t16), @class.cond_cases_tac), t17)
  thm_store.set("LENGTH_FILTER_LE", @tactics.prove(@term_syntax.parse_term("∀ f : (A) -> Bool, ∀ l : List[A], LENGTH(FILTER(f, l)) <= LENGTH(l)"), t18))
}

///|
/// list_WF
fn step_7() -> Unit raise {
  let t19 = @simp.rewrite_tac(@list.List([@wf.thm("WF_IND"), @wf.thm("MEASURE")]))
  let t20 = @tactics.then_tac(@tactics.mp_tac(@bool.ispec(@term_syntax.parse_term("(LENGTH : (List[A]) -> Num)"), @wf.thm("WF_MEASURE"))), t19)
  thm_store.set("list_WF", @tactics.prove(@term_syntax.parse_term("∀ P : (List[A]) -> Bool, (∀ l : List[A], (∀ l' : List[A], LENGTH(l') < LENGTH(l) → P(l')) → P(l)) → (∀ l : List[A], P(l))"), t20))
}

///|
/// DELETE1
fn step_8() -> Unit raise {
  thm_store.set("DELETE1", @define.define_(@term_syntax.parse_term("(∀ x : _, (DELETE1 : (_, List[_]) -> List[_])(x, NIL) == NIL) && (∀ x : _, ∀ h : _, ∀ t : List[_], DELETE1(x, CONS(h, t)) == (if x == h { t } else { CONS(h, DELETE1(x, t)) }))")))
}

///|
/// DELETE1_ID
fn step_9() -> Unit raise {
  let t22 = @simp.asm_rewrite_tac(@list.List([@lists.thm("NOT_CONS_NIL"), @lists.thm("CONS_11")]))
  let t21 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("DELETE1")]))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t21), @class.cond_cases_tac), t22)
  thm_store.set("DELETE1_ID", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], !MEM(x, l) → DELETE1(x, l) == l"), t23))
}

///|
/// DELETE1_APPEND
fn step_10() -> Unit raise {
  let t26 = @simp.asm_rewrite_tac(@list.List([]))
  let t25 = @simp.asm_rewrite_tac(@list.List([@lists.thm("MEM"), @lists.thm("APPEND")]))
  let t24 = @simp.rewrite_tac(@list.List([@lists.thm("APPEND"), thm_store.get("DELETE1"), @lists.thm("MEM")]))
  let t27 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t24), @tactics.gen_tac), @class.cond_cases_tac), t25), @class.cond_cases_tac), t26)
  thm_store.set("DELETE1_APPEND", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l1 : List[_], ∀ l2 : List[_], DELETE1(x, APPEND(l1, l2)) == (if MEM(x, l1) { APPEND(DELETE1(x, l1), l2) } else { APPEND(l1, DELETE1(x, l2)) })"), t27))
}

///|
/// FILTER_DELETE1
fn step_11() -> Unit raise {
  let t29 = @meson.asm_meson_tac(@list.List([]))
  let t28 = @tactics.repeat_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("DELETE1"), @lists.thm("FILTER")])), @class.cond_cases_tac))
  let t30 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @lists.list_induct_tac), t28), t29)
  thm_store.set("FILTER_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ x : _, ∀ l : List[_], FILTER(P, DELETE1(x, l)) == (if P(x) { DELETE1(x, FILTER(P, l)) } else { FILTER(P, l) })"), t30))
}

///|
/// LENGTH_DELETE1
fn step_12() -> Unit raise {
  let t33 = @meson.asm_meson_tac(@list.List([@lists.thm("MEM")]))
  let t32 = @simp.rewrite_tac(@list.List([@int.arith_rule(@term_syntax.parse_term("(SUC(PRE((n : Num))) == n) == !(n == 0)")), @lists.thm("LENGTH_EQ_NIL")]))
  let t31 = @simp.asm_rewrite_tac(@list.List([@arith.thm("PRE"), @lists.thm("LENGTH")]))
  let t34 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.thm("MEM"), @lists.thm("LENGTH"), thm_store.get("DELETE1")]))), @tactics.gen_tac), @class.cond_cases_tac), t31), @class.cond_cases_tac), t32), t33)
  thm_store.set("LENGTH_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ x : A, LENGTH(DELETE1(x, l)) == (if MEM(x, l) { PRE(LENGTH(l)) } else { LENGTH(l) })"), t34))
}

///|
/// MEM_DELETE1_MEM_IMP
fn step_13() -> Unit raise {
  let t37 = @simp.asm_simp_tac(@list.List([]))
  let t36 = @simp.rewrite_tac(@list.List([@lists.thm("MEM")]))
  let t35 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("DELETE1")]))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), @tactics.gen_tac), t35), @class.cond_cases_tac), t36), @tactics.strip_tac), t37)
  thm_store.set("MEM_DELETE1_MEM_IMP", @tactics.prove(@term_syntax.parse_term("∀ h : _, ∀ t : List[_], ∀ x : _, MEM(x, DELETE1(h, t)) → MEM(x, t)"), t38))
}

///|
/// NOT_MEM_DELETE1
fn step_14() -> Unit raise {
  let t41 = @simp.asm_simp_tac(@list.List([]))
  let t40 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), @class.thm("DE_MORGAN_THM")]))
  let t39 = @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("DELETE1")]))
  let t42 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @tactics.gen_tac), @tactics.gen_tac), t39), @class.cond_cases_tac), t40), @tactics.strip_tac), t41)
  thm_store.set("NOT_MEM_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ t : List[_], ∀ h : _, ∀ x : _, !MEM(x, t) → !MEM(x, DELETE1(h, t))"), t42))
}

///|
/// MEM_DELETE1
fn step_15() -> Unit raise {
  let t44 = @meson.asm_meson_tac(@list.List([]))
  let t45 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@lists.thm("MEM")])), t44)
  let t43 = @meson.meson_tac(@list.List([]))
  let t46 = @list.List([@tactics.then_tac(@simp.expand_tac("h"), t43), t45])
  let t47 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("DELETE1")]))), @tactics.gen_tac), @tactics.gen_tac), @class.cond_cases_tac), t46)
  thm_store.set("MEM_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ x : A, ∀ y : A, MEM(x, l) && !(x == y) → MEM(x, DELETE1(y, l))"), t47))
}

///|
/// ALL_DELETE1_ALL_IMP
fn step_16() -> Unit raise {
  let t49 = @simp.asm_simp_tac(@list.List([@lists.thm("ALL")]))
  let t48 = @simp.rewrite_tac(@list.List([@lists.thm("ALL"), thm_store.get("DELETE1")]))
  let t50 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @lists.list_induct_tac), t48), @class.cond_cases_tac), t49)
  thm_store.set("ALL_DELETE1_ALL_IMP", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ x : _, ∀ l : List[_], P(x) && ALL(P, DELETE1(x, l)) → ALL(P, l)"), t50))
}

///|
/// COUNT
fn step_17() -> Unit raise {
  thm_store.set("COUNT", @define.define_(@term_syntax.parse_term("(∀ x : _, (COUNT : (_, List[_]) -> Num)(x, NIL) == 0) && (∀ x : _, ∀ h : _, ∀ t : List[_], COUNT(x, CONS(h, t)) == (if x == h { SUC(COUNT(x, t)) } else { COUNT(x, t) }))")))
}

///|
/// COUNT_LENGTH_FILTER
fn step_18() -> Unit raise {
  let t52 = @simp.asm_rewrite_tac(@list.List([@lists.thm("LENGTH")]))
  let t51 = @simp.rewrite_tac(@list.List([thm_store.get("COUNT"), @lists.thm("FILTER"), @lists.thm("LENGTH")]))
  let t53 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t51), @class.cond_cases_tac), t52)
  thm_store.set("COUNT_LENGTH_FILTER", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], COUNT(x, l) == LENGTH(FILTER(op_eq(x), l))"), t53))
}

///|
/// COUNT_FILTER
fn step_19() -> Unit raise {
  let t55 = @meson.asm_meson_tac(@list.List([]))
  let t54 = @tactics.repeat_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([thm_store.get("COUNT"), @lists.thm("FILTER")])), @class.cond_cases_tac))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), @lists.list_induct_tac), t54), t55)
  thm_store.set("COUNT_FILTER", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ x : _, ∀ l : List[_], COUNT(x, FILTER(P, l)) == (if P(x) { COUNT(x, l) } else { 0 })"), t56))
}

///|
/// COUNT_APPEND
fn step_20() -> Unit raise {
  let t57 = @simp.rewrite_tac(@list.List([thm_store.get("COUNT_LENGTH_FILTER"), @lists.thm("LENGTH_APPEND"), @lists.thm("FILTER_APPEND")]))
  thm_store.set("COUNT_APPEND", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l1 : List[_], ∀ l2 : List[_], COUNT(x, APPEND(l1, l2)) == COUNT(x, l1) + COUNT(x, l2)"), t57))
}

///|
/// COUNT_LE_LENGTH
fn step_21() -> Unit raise {
  let t59 = @simp.asm_simp_tac(@list.List([@arith.thm("LE_SUC"), @int.arith_rule(@term_syntax.parse_term("(n : Num) <= (m : Num) → n <= SUC(m)"))]))
  let t58 = @simp.asm_rewrite_tac(@list.List([thm_store.get("COUNT"), @lists.thm("LENGTH"), @arith.thm("LE_REFL")]))
  let t60 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @lists.list_induct_tac), t58), @class.cond_cases_tac), t59)
  thm_store.set("COUNT_LE_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], COUNT(x, l) <= LENGTH(l)"), t60))
}

///|
/// COUNT_ZERO
fn step_22() -> Unit raise {
  let t62 = @simp.asm_rewrite_tac(@list.List([@lists.thm("NOT_CONS_NIL")]))
  let t61 = @simp.rewrite_tac(@list.List([@lists.thm("FILTER"), @lists.thm("MEM")]))
  let t63 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("COUNT_LENGTH_FILTER"), @lists.thm("LENGTH_EQ_NIL")]))), @lists.list_induct_tac), t61), @class.cond_cases_tac), t62)
  thm_store.set("COUNT_ZERO", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], (COUNT(x, l) == 0) == !MEM(x, l)"), t63))
}

///|
/// MEM_COUNT
fn step_23() -> Unit raise {
  let t64 = @meson.meson_tac(@list.List([thm_store.get("COUNT_ZERO")]))
  thm_store.set("MEM_COUNT", @tactics.prove(@term_syntax.parse_term("∀ x : _, ∀ l : List[_], MEM(x, l) == !(COUNT(x, l) == 0)"), t64))
}

///|
/// COUNT_DELETE1
fn step_24() -> Unit raise {
  let t66 = @simp.asm_rewrite_tac(@list.List([@lists.thm("MEM_FILTER"), thm_store.get("LENGTH_DELETE1")]))
  let t65 = @tactics.repeat_tac(@tactics.gen_tac)
  let t67 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("COUNT_LENGTH_FILTER"), thm_store.get("FILTER_DELETE1")])), t65), @class.cond_cases_tac), t66)
  thm_store.set("COUNT_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ y : A, ∀ x : A, ∀ l : List[A], COUNT(y, DELETE1(x, l)) == (if y == x && MEM(x, l) { PRE(COUNT(y, l)) } else { COUNT(y, l) })"), t67))
}

///|
/// LIST_UNIQ_RULES, LIST_UNIQ_INDUCT, LIST_UNIQ_CASES
fn step_25() -> Unit raise {
  let (list_uniq_rules, list_uniq_induct, list_uniq_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(LIST_UNIQ : (List[_]) -> Bool)(NIL) && (∀ x : _, ∀ xs : List[_], LIST_UNIQ(xs) && !MEM(x, xs) → LIST_UNIQ(CONS(x, xs)))"))
  thm_store.set("LIST_UNIQ_RULES", list_uniq_rules)
  thm_store.set("LIST_UNIQ_INDUCT", list_uniq_induct)
  thm_store.set("LIST_UNIQ_CASES", list_uniq_cases)
}

///|
/// LIST_UNIQ
fn step_26() -> Unit raise {
  let t72 = @simp.simp_tac(@list.List([thm_store.get("LIST_UNIQ_RULES")]))
  let t71 = @simp.asm_rewrite_tac(@list.List([]))
  let t70 = @tactics.disch_then(@tactics.choose_then(@tactics.choose_tac))
  let t69 = @simp.rewrite_tac(@list.List([@lists.thm("CONS_11"), @lists.thm("NOT_CONS_NIL")]))
  let t73 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.once_rewrite_tac(@list.List([@bool.ispec(@term_syntax.parse_term("CONS((h : _), (t : List[_]))"), thm_store.get("LIST_UNIQ_CASES"))])), t69), t70), t71), t72])
  let t68 = @tactics.repeat_tac(@tactics.gen_tac)
  let t74 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("LIST_UNIQ_RULES"), @lists.thm("MEM")])), t68), @tactics.eq_tac), t73)
  thm_store.set("LIST_UNIQ", @tactics.prove(@term_syntax.parse_term("(LIST_UNIQ : (List[_]) -> Bool)((NIL : List[_])) && (∀ x : _, LIST_UNIQ([x])) && (∀ x : _, ∀ xs : List[_], LIST_UNIQ(CONS(x, xs)) == (!MEM(x, xs) && LIST_UNIQ(xs)))"), t74))
}

///|
/// LIST_UNIQ_EQ_PAIRWISE_DISTINCT
fn step_27() -> Unit raise {
  let t78 = @meson.meson_tac(@list.List([]))
  let t77 = @simp.simp_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM"))]))
  let t76 = @simp.asm_rewrite_tac(@list.List([thm_store.get("LIST_UNIQ"), @lists.thm("PAIRWISE")]))
  let t75 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t79 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), t75), t76), t77), t78)
  thm_store.set("LIST_UNIQ_EQ_PAIRWISE_DISTINCT", @tactics.prove(@term_syntax.parse_term("LIST_UNIQ == PAIRWISE((x : _) => (y : _) => !(x == y))"), t79))
}

///|
/// LIST_UNIQ_COUNT
fn step_28() -> Unit raise {
  let iff_expand = @meson.meson(@list.List([]), @term_syntax.parse_term("((p : Bool) == (q : Bool)) == ((p → q) && (q → p))"))
  let t99 = @simp.rewrite_tac(@list.List([thm_store.get("MEM_COUNT")]))
  let t95 = @term_syntax.parse_term("(x : A)")
  let t98 = @tactics.first_assum(fn(x97 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s93 = @tactics.mp_tac(x92)
      fn(x94 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s93(x94)
      }
    })(((x96 : @kernel.Thm) => @bool.spec(t95, x96))(x97))
  })
  let t91 = @tactics.first_x_assum(@tactics.match_mp_tac)
  let t90 = @simp.simp_tac(@list.List([thm_store.get("MEM_COUNT"), @arith.thm("ONE"), @nums.thm("SUC_INJ")]))
  let t86 = @term_syntax.parse_term("(h : A)")
  let t89 = @tactics.first_assum(fn(x88 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x83 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s84 = @tactics.mp_tac(x83)
      fn(x85 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s84(x85)
      }
    })(((x87 : @kernel.Thm) => @bool.spec(t86, x87))(x88))
  })
  let t100 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("LIST_UNIQ"), thm_store.get("COUNT"), @lists.thm("MEM")]))), @tactics.disch_tac), t89), t90), @tactics.disch_tac), t91), @tactics.gen_tac), t98), t99), @int.arith_tac)
  let t82 = @simp.asm_rewrite_tac(@list.List([@arith.thm("ONE")]))
  let t81 = @tactics.repeat_tac(@tactics.strip_tac)
  let t80 = @simp.rewrite_tac(@list.List([thm_store.get("COUNT"), @lists.thm("MEM")]))
  let t101 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(thm_store.get("LIST_UNIQ_INDUCT")), t80), t81), @class.cond_cases_tac), t82), t100])
  let t102 = @tactics.thenl(@tactics.then_tac(@simp.rewrite_tac(@list.List([iff_expand, @theorems.thm("FORALL_AND_THM")])), @tactics.conj_tac), t101)
  thm_store.set("LIST_UNIQ_COUNT", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], LIST_UNIQ(l) == (∀ x : A, COUNT(x, l) == (if MEM(x, l) { 1 } else { 0 }))"), t102))
}

///|
/// LIST_UNIQ_DELETE1
fn step_29() -> Unit raise {
  let t104 = @simp.asm_simp_tac(@list.List([thm_store.get("LIST_UNIQ"), thm_store.get("NOT_MEM_DELETE1")]))
  let t103 = @simp.rewrite_tac(@list.List([thm_store.get("LIST_UNIQ"), thm_store.get("DELETE1")]))
  let t105 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @tactics.gen_tac), t103), @tactics.strip_tac), @class.cond_cases_tac), t104)
  thm_store.set("LIST_UNIQ_DELETE1", @tactics.prove(@term_syntax.parse_term("∀ l : List[_], ∀ x : _, LIST_UNIQ(l) → LIST_UNIQ(DELETE1(x, l))"), t105))
}

///|
/// DELETE1_LIST_UNIQ
fn step_30() -> Unit raise {
  let t108 = @simp.asm_rewrite_tac(@list.List([]))
  let t107 = @tactics.exists_tac(@term_syntax.parse_term("(x : A)"))
  let t109 = @tactics.then_tac(@tactics.then_tac(@tactics.first_x_assum(@tactics.match_mp_tac), t107), t108)
  let t110 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("MEM_DELETE1")])), t109])
  let t106 = @simp.asm_rewrite_tac(@list.List([@lists.thm("MEM"), thm_store.get("LIST_UNIQ")]))
  let t111 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.rewrite_tac(@list.List([thm_store.get("LIST_UNIQ"), thm_store.get("DELETE1"), @lists.thm("MEM")]))), @tactics.gen_tac), @class.cond_cases_tac), t106), @tactics.strip_tac), @tactics.conj_tac), t110)
  thm_store.set("DELETE1_LIST_UNIQ", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], ∀ x : A, !MEM(x, DELETE1(x, l)) && LIST_UNIQ(DELETE1(x, l)) → LIST_UNIQ(l)"), t111))
}

///|
/// LIST_UNIQ_APPEND
fn step_31() -> Unit raise {
  let t112 = @meson.meson_tac(@list.List([]))
  let t113 = @tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.asm_rewrite_tac(@list.List([@lists.thm("APPEND"), thm_store.get("LIST_UNIQ"), @lists.thm("MEM"), @lists.thm("MEM_APPEND")]))), t112)
  thm_store.set("LIST_UNIQ_APPEND", @tactics.prove(@term_syntax.parse_term("∀ l : List[_], ∀ m : List[_], LIST_UNIQ(APPEND(l, m)) == (LIST_UNIQ(l) && LIST_UNIQ(m) && (∀ x : _, !(MEM(x, l) && MEM(x, m))))"), t113))
}

///|
/// CARD_LENGTH
fn step_32() -> Unit raise {
  let t116 = @simp.asm_rewrite_tac(@list.List([@arith.thm("LE_SUC")]))
  let t115 = @simp.asm_rewrite_tac(@list.List([]))
  let t114 = @tactics.exists_tac(@term_syntax.parse_term("LENGTH((t : List[A]))"))
  let t117 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@arith.thm("LE_TRANS")), t114), t115), @int.arith_tac), t116])
  let t118 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.simp_tac(@list.List([@sets.thm("set_of_list"), @sets.thm("CARD_CLAUSES"), @lists.thm("LENGTH"), @sets.thm("FINITE_SET_OF_LIST"), @calc_num.thm("ARITH")]))), @class.cond_cases_tac), t117)
  thm_store.set("CARD_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], CARD(set_of_list(l)) <= LENGTH(l)"), t118))
}

///|
/// LIST_UNIQ_CARD_LENGTH
fn step_33() -> Unit raise {
  let t124 = @tactics.mp_tac(@bool.spec(@term_syntax.parse_term("(t : List[A])"), thm_store.get("CARD_LENGTH")))
  let t123 = @simp.asm_rewrite_tac(@list.List([@nums.thm("SUC_INJ")]))
  let t122 = @tactics.first_x_assum(fn(x119 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s120 = @tactics.subst1_tac(x119)
    fn(x121 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s120(x121)
    }
  })
  let t125 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@lists.list_induct_tac, @simp.simp_tac(@list.List([thm_store.get("LIST_UNIQ"), @sets.thm("set_of_list"), @sets.thm("FINITE_SET_OF_LIST"), @lists.thm("LENGTH"), @sets.thm("CARD_CLAUSES"), @sets.thm("IN_SET_OF_LIST")]))), t122), @class.cond_cases_tac), t123), t124), @int.arith_tac)
  thm_store.set("LIST_UNIQ_CARD_LENGTH", @tactics.prove(@term_syntax.parse_term("∀ l : List[A], LIST_UNIQ(l) == (CARD(set_of_list(l)) == LENGTH(l))"), t125))
}

///|
/// LIST_UNIQ_LIST_OF_SET
fn step_34() -> Unit raise {
  let t126 = @simp.simp_tac(@list.List([thm_store.get("LIST_UNIQ_CARD_LENGTH"), @sets.thm("SET_OF_LIST_OF_SET"), @sets.thm("LENGTH_LIST_OF_SET")]))
  thm_store.set("LIST_UNIQ_LIST_OF_SET", @tactics.prove(@term_syntax.parse_term("∀ s : (_) -> Bool, FINITE(s) → LIST_UNIQ(list_of_set(s))"), t126))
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
}
