// Translated from upstream Permutation/qsort.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Permutation/qsort")

///|
/// `ORDERED_RULES`
pub fn ordered_rules() -> @kernel.Thm {
  thm_store.get("ORDERED_RULES")
}

///|
/// `ORDERED_INDUCT`
pub fn ordered_induct() -> @kernel.Thm {
  thm_store.get("ORDERED_INDUCT")
}

///|
/// `ORDERED_CASES`
pub fn ordered_cases() -> @kernel.Thm {
  thm_store.get("ORDERED_CASES")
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
  let t10 = @simp.rewrite_tac(@list.List([@lists.not_cons_nil(), @lists.cons_11()]))
  let t7 = @simp.once_rewrite_rule(@list.List([ordered_cases()]))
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
    @meson.meson_tac(@list.List([th, ordered_rules()]))
  }), t3), t9), t10), t11)
  thm_store.set("ORDERED_CONS", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ h : A, ∀ t : List[A], ORDERED(le, CONS(h, t)) == (ORDERED(le, t) && ALL(le(h), t))"), t12))
}

///|
/// `ORDERED_CONS`
pub fn ordered_cons() -> @kernel.Thm {
  thm_store.get("ORDERED_CONS")
}

///|
/// ORDERED_APPEND
fn step_3() -> Unit raise {
  let t17 = @meson.asm_meson_tac(@list.List([@lists.all_append()]))
  let t16 = @simp.asm_simp_tac(@list.List([ordered_cons(), @lists.all_append()]))
  let t15 = @simp.rewrite_tac(@list.List([@lists.append(), @lists.all(), ordered_rules(), ordered_cons()]))
  let t18 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.subgoal_then(@term_syntax.parse_term("(∀ l1 : List[A], ∀ l2 : List[A], ORDERED((le : (A, A) -> Bool), APPEND(l1, l2)) → ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1)) && (∀ l1 : List[A], ∀ l2 : List[A], ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1) → ORDERED(le, APPEND(l1, l2)))"), fn(x13 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x13
    @meson.meson_tac(@list.List([th]))
  }), @tactics.conj_tac), @lists.list_induct_tac), t15), t16), t17)
  thm_store.set("ORDERED_APPEND", @tactics.prove(@term_syntax.parse_term("∀ l1 : List[A], ∀ l2 : List[A], ORDERED((le : (A, A) -> Bool), APPEND(l1, l2)) == (ORDERED(le, l1) && ORDERED(le, l2) && ALL((x : A) => ALL(le(x), l2), l1))"), t18))
}

///|
/// `ORDERED_APPEND`
pub fn ordered_append() -> @kernel.Thm {
  thm_store.get("ORDERED_APPEND")
}

///|
/// ORDERED_PAIRWISE
fn step_4() -> Unit raise {
  let t22 = @meson.meson_tac(@list.List([]))
  let t21 = @simp.simp_tac(@list.List([ordered_cons()]))
  let t20 = @simp.rewrite_tac(@list.List([@lists.pairwise(), ordered_rules()]))
  let t19 = @tactics.match_mp_tac(@ind_types.list_induct())
  let t23 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@class.fun_eq_thm()])), @tactics.gen_tac), t19), t20), t21), t22)
  thm_store.set("ORDERED_PAIRWISE", @tactics.prove(@term_syntax.parse_term("(ORDERED : ((_, _) -> Bool, List[_]) -> Bool) == (PAIRWISE : ((_, _) -> Bool, List[_]) -> Bool)"), t23))
}

///|
/// `ORDERED_PAIRWISE`
pub fn ordered_pairwise() -> @kernel.Thm {
  thm_store.get("ORDERED_PAIRWISE")
}

///|
/// QSORT
fn step_5() -> Unit raise {
  let prove_recursive_function_exists_tac : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = fn(x24 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
    let g = x24
    let th = @define.pure_prove_recursive_function_exists(g.1)
    @tactics.match_mp_tac(@bool.disch_all(th))(g)
  }
  let t27 = @simp.rewrite_tac(@list.List([@arith.lt_suc_le(), @morelist.length_filter_le()]))
  let t26 = @simp.rewrite_tac(@list.List([@wf.wf_measure(), @wf.measure(), @lists.length(), @lists.filter()]))
  let t25 = @tactics.exists_tac(@term_syntax.parse_term("(MEASURE : ((List[A]) -> Num, List[A], List[A]) -> Bool)((LENGTH : (List[A]) -> Num))"))
  let t28 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@class.skolem_thm()), @theorems.and_forall_thm()])), @tactics.gen_tac), prove_recursive_function_exists_tac), t25), t26), t27)
  let t29 = @tactics.prove(@term_syntax.parse_term("∃ f : ((A, A) -> Bool, List[A]) -> List[A], (∀ le : (A, A) -> Bool, f(le, NIL) == NIL) && (∀ le : (A, A) -> Bool, ∀ h : A, ∀ t : List[A], f(le, CONS(h, t)) == APPEND(f(le, FILTER((x : A) => !le(h, x), t)), CONS(h, f(le, FILTER((x : A) => le(h, x), t)))))"), t28)
  thm_store.set("QSORT", @nums.new_specification(@list.List(["QSORT"]))(t29))
}

///|
/// `QSORT`
pub fn qsort() -> @kernel.Thm {
  thm_store.get("QSORT")
}

///|
/// COUNT_QSORT
fn step_6() -> Unit raise {
  let t35 = @meson.asm_meson_tac(@list.List([@arith.add_suc()]))
  let t34 = @tactics.repeat_tac(@tactics.then_tac(@simp.asm_rewrite_tac(@list.List([@arith.add(), @arith.add_suc(), @arith.add_0()])), @class.cond_cases_tac))
  let t33 = @simp.rewrite_tac(@list.List([@morelist.count_filter()]))
  let t32 = @simp.asm_simp_tac(@list.List([@morelist.count(), @morelist.length_filter_le()]))
  let t31 = @simp.rewrite_tac(@list.List([qsort(), @morelist.count(), @lists.length(), @arith.lt_suc_le(), @morelist.count_append()]))
  let t30 = @tactics.match_mp_tac(@morelist.list_wf())
  let t36 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.gen_tac), t30), @lists.list_induct_tac), t31), @tactics.disch_tac), t32), t33), t34), t35)
  thm_store.set("COUNT_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ x : _, ∀ l : List[_], COUNT(x, QSORT(le, l)) == COUNT(x, l)"), t36))
}

///|
/// `COUNT_QSORT`
pub fn count_qsort() -> @kernel.Thm {
  thm_store.get("COUNT_QSORT")
}

///|
/// QSORT_PERMUTED
fn step_7() -> Unit raise {
  let t37 = @simp.rewrite_tac(@list.List([@permuted.permuted_count(), count_qsort()]))
  thm_store.set("QSORT_PERMUTED", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ l : List[A], PERMUTED(QSORT(le, l), l)"), t37))
}

///|
/// `QSORT_PERMUTED`
pub fn qsort_permuted() -> @kernel.Thm {
  thm_store.get("QSORT_PERMUTED")
}

///|
/// ALL_QSORT
fn step_8() -> Unit raise {
  let t38 = @meson.meson_tac(@list.List([qsort_permuted(), @permuted.permuted_all()]))
  thm_store.set("ALL_QSORT", @tactics.prove(@term_syntax.parse_term("∀ P : (_) -> Bool, ∀ le : (_, _) -> Bool, ∀ l : List[_], ALL(P, QSORT(le, l)) == ALL(P, l)"), t38))
}

///|
/// `ALL_QSORT`
pub fn all_qsort() -> @kernel.Thm {
  thm_store.get("ALL_QSORT")
}

///|
/// LENGTH_QSORT
fn step_9() -> Unit raise {
  let t39 = @meson.meson_tac(@list.List([qsort_permuted(), @permuted.permuted_length()]))
  thm_store.set("LENGTH_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ l : List[_], LENGTH(QSORT(le, l)) == LENGTH(l)"), t39))
}

///|
/// `LENGTH_QSORT`
pub fn length_qsort() -> @kernel.Thm {
  thm_store.get("LENGTH_QSORT")
}

///|
/// MEM_QSORT
fn step_10() -> Unit raise {
  let t40 = @meson.meson_tac(@list.List([qsort_permuted(), @permuted.permuted_mem()]))
  thm_store.set("MEM_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (_, _) -> Bool, ∀ l : List[_], ∀ x : _, MEM(x, QSORT(le, l)) == MEM(x, l)"), t40))
}

///|
/// `MEM_QSORT`
pub fn mem_qsort() -> @kernel.Thm {
  thm_store.get("MEM_QSORT")
}

///|
/// ORDERED_QSORT
fn step_11() -> Unit raise {
  let t46 = @meson.asm_meson_tac(@list.List([]))
  let t45 = @simp.rewrite_tac(@list.List([@equal.gsym(@lists.all_mem())]))
  let t44 = @simp.asm_simp_tac(@list.List([@morelist.length_filter_le()]))
  let t43 = @simp.rewrite_tac(@list.List([ordered_append(), ordered_cons(), @lists.all(), all_qsort(), @lists.all_t()]))
  let t42 = @simp.rewrite_tac(@list.List([qsort(), @lists.length(), ordered_rules(), @arith.lt_suc_le()]))
  let t41 = @tactics.match_mp_tac(@morelist.list_wf())
  let t47 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@equal.gsym(@theorems.right_imp_forall_thm())])), @tactics.gen_tac), @tactics.strip_tac), t41), @morelist.list_cases_tac), t42), @tactics.disch_tac), t43), t44), t45), t46)
  thm_store.set("ORDERED_QSORT", @tactics.prove(@term_syntax.parse_term("∀ le : (A, A) -> Bool, ∀ l : List[A], (∀ x : A, ∀ y : A, le(x, y) || le(y, x)) && (∀ x : A, ∀ y : A, ∀ z : A, le(x, y) || le(y, z) → le(x, z)) → ORDERED(le, QSORT(le, l))"), t47))
}

///|
/// `ORDERED_QSORT`
pub fn ordered_qsort() -> @kernel.Thm {
  thm_store.get("ORDERED_QSORT")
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
