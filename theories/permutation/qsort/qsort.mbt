// Translated from upstream Permutation/qsort.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/qsort")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// ORDERED_RULES, ORDERED_INDUCT, ORDERED_CASES
fn step_1() -> Unit raise {
  let (ordered_rules, ordered_induct, ordered_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(∀ le : (_, _) -> Bool, (ORDERED : ((_, _) -> Bool, List[_]) -> Bool)(le, NIL)) && (∀ le : (_, _) -> Bool, ∀ h : _, ∀ t : List[_], ORDERED(le, t) && ALL(le(h), t) → ORDERED(le, CONS(h, t)))"))
  thm_store.set("ORDERED_RULES", ordered_rules)
  thm_store.set("ORDERED_INDUCT", ordered_induct)
  thm_store.set("ORDERED_CASES", ordered_cases)
}

///|
/// ORDERED_CONS
fn step_2() -> Unit raise {
  let t11 = @meson.meson_tac(@list.List([]))
  let t10 = @simp.rewrite_tac(@list.List([@lists.thm("NOT_CONS_NIL"), @lists.thm("CONS_11")]))
  let t7 = @simp.once_rewrite_rule(@list.List([thm_store.get("ORDERED_CASES")]))
  let t9 = @tactics.disch_then(fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x4 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s5 = @tactics.mp_tac(x4)
      fn(x6 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s5(x6)
      }
    })(t7(x8))
  })
  let t3 = @tactics.repeat_tac(@tactics.gen_tac)
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ h : A, ∀ t : List[A], ORDERED(le, CONS(h, t)) → ORDERED(le, t) && ALL(le(h), t)"), fn(x1 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x1
    @meson.meson_tac(@list.List([th, thm_store.get("ORDERED_RULES")]))
  }), t3), t9), t10), t11)
  thm_store.set("ORDERED_CONS", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ h : A, ∀ t : List[A], ORDERED(le, CONS(h, t)) == (ORDERED(le, t) && ALL(le(h), t))"), t12))
}

///|
/// ORDERED_APPEND
fn step_3() -> Unit raise {
  let t17 = @meson.asm_meson_tac(@list.List([@lists.thm("ALL_APPEND")]))
  let t16 = @simp.asm_simp_tac(@list.List([thm_store.get("ORDERED_CONS"), @lists.thm("ALL_APPEND")]))
  let t15 = @simp.rewrite_tac(@list.List([@lists.thm("APPEND"), @lists.thm("ALL"), thm_store.get("ORDERED_RULES"), thm_store.get("ORDERED_CONS")]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(∀ l1 : List[A], ∀ l2 : List[A], ORDERED((le : (A, A) -> Bool), APPEND(l1, l2)) → ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1)) && (∀ l1 : List[A], ∀ l2 : List[A], ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1) → ORDERED(le, APPEND(l1, l2)))"), fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x13
    @meson.meson_tac(@list.List([th]))
  }), @tactics.conj_tac), @lists.list_induct_tac), t15), t16), t17)
  thm_store.set("ORDERED_APPEND", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], ORDERED((le : (A, A) -> Bool), APPEND(l1, l2)) == (ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1))"), t18))
}

///|
/// ORDERED_PAIRWISE
fn step_4() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([]))
  let t21 = @simp.simp_tac(@list.List([thm_store.get("ORDERED_CONS")]))
  let t20 = @simp.rewrite_tac(@list.List([@lists.thm("PAIRWISE"), thm_store.get("ORDERED_RULES")]))
  let t19 = @tactics.match_mp_tac(@ind_types.thm("list_INDUCT"))
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")])), @tactics.gen_tac), t19), t20), t21), t22)
  thm_store.set("ORDERED_PAIRWISE", @tactics.prove(@term_syntax.parse_term("(ORDERED : ((_, _) -> Bool, List[_]) -> Bool) == (PAIRWISE : ((_, _) -> Bool, List[_]) -> Bool)"), t23))
}

///|
/// QSORT
fn step_5() -> Unit raise {
  let prove_recursive_function_exists_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let g = x24
    let th = @define.pure_prove_recursive_function_exists(g.1)
    @tactics.match_mp_tac(@bool.disch_all(th))(g)
  }
  let t27 = @simp.rewrite_tac(@list.List([@arith.thm("LT_SUC_LE"), @morelist.thm("LENGTH_FILTER_LE")]))
  let t26 = @simp.rewrite_tac(@list.List([@wf.thm("WF_MEASURE"), @wf.thm("MEASURE"), @lists.thm("LENGTH"), @lists.thm("FILTER")]))
  let t25 = @tactics.exists_tac(@term_syntax.parse_term("(MEASURE : ((List[A]) -> Num, List[A], List[A]) -> Bool)((LENGTH : (List[A]) -> Num))"))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.thm("SKOLEM_THM")), @theorems.thm("AND_FORALL_THM")])), @tactics.gen_tac), prove_recursive_function_exists_tac), t25), t26), t27)
  let t29 = @tactics.prove(@term_syntax.parse_term("∃ f : ((A, A) -> Bool, List[A]) -> List[A], (∀ le : (A, A) -> Bool, f(le, NIL) == NIL) && (∀ le : (A, A) -> Bool, ∀ h : A, ∀ t : List[A], f(le, CONS(h, t)) == APPEND(f(le, FILTER((x : A) => !le(h, x), t)), CONS(h, f(le, FILTER((x : A) => le(h, x), t)))))"), t28)
  thm_store.set("QSORT", @nums.new_specification(@list.List(["QSORT"]))(t29))
}

///|
/// COUNT_QSORT
fn step_6() -> Unit raise {
  let t35 = @meson.asm_meson_tac(@list.List([@arith.thm("ADD_SUC")]))
  let t34 = @tactics.repeat_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.thm("ADD"), @arith.thm("ADD_SUC"), @arith.thm("ADD_0")])), @class.cond_cases_tac))
  let t33 = @simp.rewrite_tac(@list.List([@morelist.thm("COUNT_FILTER")]))
  let t32 = @simp.asm_simp_tac(@list.List([@morelist.thm("COUNT"), @morelist.thm("LENGTH_FILTER_LE")]))
  let t31 = @simp.rewrite_tac(@list.List([thm_store.get("QSORT"), @morelist.thm("COUNT"), @lists.thm("LENGTH"), @arith.thm("LT_SUC_LE"), @morelist.thm("COUNT_APPEND")]))
  let t30 = @tactics.match_mp_tac(@morelist.thm("list_WF"))
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t30), @lists.list_induct_tac), t31), @tactics.disch_tac), t32), t33), t34), t35)
  thm_store.set("COUNT_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ x : _, ∀ l : List[_], COUNT(x, QSORT(le, l)) == COUNT(x, l)"), t36))
}

///|
/// QSORT_PERMUTED
fn step_7() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@permuted.thm("PERMUTED_COUNT"), thm_store.get("COUNT_QSORT")]))
  thm_store.set("QSORT_PERMUTED", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ l : List[A], PERMUTED(QSORT(le, l), l)"), t37))
}

///|
/// ALL_QSORT
fn step_8() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([thm_store.get("QSORT_PERMUTED"), @permuted.thm("PERMUTED_ALL")]))
  thm_store.set("ALL_QSORT", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ le : (_, _) -> Bool, ∀ l : List[_], ALL(P, QSORT(le, l)) == ALL(P, l)"), t38))
}

///|
/// LENGTH_QSORT
fn step_9() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([thm_store.get("QSORT_PERMUTED"), @permuted.thm("PERMUTED_LENGTH")]))
  thm_store.set("LENGTH_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ l : List[_], LENGTH(QSORT(le, l)) == LENGTH(l)"), t39))
}

///|
/// MEM_QSORT
fn step_10() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([thm_store.get("QSORT_PERMUTED"), @permuted.thm("PERMUTED_MEM")]))
  thm_store.set("MEM_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ l : List[_], ∀ x : _, MEM(x, QSORT(le, l)) == MEM(x, l)"), t40))
}

///|
/// ORDERED_QSORT
fn step_11() -> Unit raise {
  let t46 = @meson.asm_meson_tac(@list.List([]))
  let t45 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.thm("ALL_MEM"))]))
  let t44 = @simp.asm_simp_tac(@list.List([@morelist.thm("LENGTH_FILTER_LE")]))
  let t43 = @simp.rewrite_tac(@list.List([thm_store.get("ORDERED_APPEND"), thm_store.get("ORDERED_CONS"), @lists.thm("ALL"), thm_store.get("ALL_QSORT"), @lists.thm("ALL_T")]))
  let t42 = @simp.rewrite_tac(@list.List([thm_store.get("QSORT"), @lists.thm("LENGTH"), thm_store.get("ORDERED_RULES"), @arith.thm("LT_SUC_LE")]))
  let t41 = @tactics.match_mp_tac(@morelist.thm("list_WF"))
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@theorems.thm("RIGHT_IMP_FORALL_THM"))])), @tactics.gen_tac), @tactics.strip_tac), t41), @morelist.list_cases_tac), t42), @tactics.disch_tac), t43), t44), t45), t46)
  thm_store.set("ORDERED_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ l : List[A], (∀ x : A, ∀ y : A, le(x, y) || le(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, le(x, y) || le(y, z) → le(x, z)) → ORDERED(le, QSORT(le, l))"), t47))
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
}
