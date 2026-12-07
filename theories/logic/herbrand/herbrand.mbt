// Translated from upstream Logic/herbrand.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Logic/herbrand")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// herbase_RULES, herbase_INDUCT, herbase_CASES
fn step_1() -> Unit raise {
  let (herbase_rules, herbase_induct, herbase_cases) = @ind_defs.new_inductive_definition(@term_syntax.parse_term("(!(∃ c : Num, IN((c, 0), (fns : ((Num, Num)) -> Bool))) → (herbase : (((Num, Num)) -> Bool, Term) -> Bool)(fns, V(0))) && (∀ f : Num, ∀ l : List[Term], IN((f, LENGTH(l)), fns) && ALL(herbase(fns), l) → herbase(fns, Fn(f, l)))"))
  thm_store.set("herbase_RULES", herbase_rules)
  thm_store.set("herbase_INDUCT", herbase_induct)
  thm_store.set("herbase_CASES", herbase_cases)
}

///|
/// herbrand
fn step_2() -> Unit raise {
  thm_store.set("herbrand", @pair.new_definition(@term_syntax.parse_term("(herbrand : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)) -> Bool)((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))) == (Dom(M) == herbase(FST(L)) && (∀ f : Num, Fun(M, f) == Fn(f)))")))
}

///|
/// HERBRAND_INTERPRETATION
fn step_3() -> Unit raise {
  let t14 = @simp.asm_simp_tac(@list.List([thm_store.get("herbase_RULES")]))
  let t13 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t12 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t11 = @tactics.disch_then(@tactics.conjuncts_then2(fn(x5 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s6 = @tactics.assume_tac(x5)
    fn(x7 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s6(x7)
    }
  }, fn(x8 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s9 = @tactics.mp_tac(x8)
    fn(x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s9(x10)
    }
  }))
  let t4 = @tactics.repeat_tac(@tactics.gen_tac)
  let t3 = @tactics.repeat_tac(@tactics.gen_tac)
  let t2 = @simp.simp_tac(@list.List([thm_store.get("herbrand"), @fol.thm("interpretation")]))
  let t15 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.gen_rewrite_tac(fn(x1 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    x1
  }, @list.List([@pair.thm("FORALL_PAIR_THM")])), t2), t3), @tactics.strip_tac), t4), t11), t12), t13), t14)
  thm_store.set("HERBRAND_INTERPRETATION", @tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), herbrand(L, M) → interpretation(L, M)"), t15))
}

///|
/// HERBASE_FUNCTIONS
fn step_4() -> Unit raise {
  let t20 = @meson.meson_tac(@list.List([]))
  let t18 = @equal.gsym(@lists.thm("EX_MEM"))
  let t19 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_INSERT"), @fol.thm("IN_LIST_UNION"), @equal.gsym(@lists.thm("ALL_MEM")), t18, @lists.thm("MEM_MAP")]))
  let t17 = @simp.rewrite_tac(@list.List([@fol.thm("functions_term"), @sets.thm("EMPTY_SUBSET")]))
  let t16 = @tactics.match_mp_tac(thm_store.get("herbase_INDUCT"))
  let t21 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN")]))), t16), t17), t19), t20)
  thm_store.set("HERBASE_FUNCTIONS", @tactics.prove(@term_syntax.parse_term("∀ fns : ((Num, Num)) -> Bool, ∀ t : Term, IN(t, herbase(fns)) → SUBSET(functions_term(t), fns)"), t21))
}

///|
/// HERBASE_NONEMPTY
fn step_5() -> Unit raise {
  let t23 = @meson.meson_tac(@list.List([@lists.thm("ALL"), @lists.thm("LENGTH")]))
  let t22 = @simp.once_rewrite_tac(@list.List([thm_store.get("herbase_CASES")]))
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([@sets.thm("IN")]))), t22), t23)
  thm_store.set("HERBASE_NONEMPTY", @tactics.prove(@term_syntax.parse_term("∀ fns : ((Num, Num)) -> Bool, ∃ t : Term, IN(t, herbase(fns))"), t24))
}

///|
/// HERBRAND_NONEMPTY
fn step_6() -> Unit raise {
  let t25 = @simp.rewrite_tac(@list.List([@class.thm("NOT_FORALL_THM"), thm_store.get("HERBASE_NONEMPTY")]))
  let t26 = @tactics.then_tac(@simp.simp_tac(@list.List([thm_store.get("herbrand"), @fol.thm("Dom_DEF"), @sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY")])), t25)
  thm_store.set("HERBRAND_NONEMPTY", @tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), herbrand(L, M) → !(Dom(M) == {})"), t26))
}

///|
/// herbrand_of_prop
fn step_7() -> Unit raise {
  thm_store.set("herbrand_of_prop", @pair.new_definition(@term_syntax.parse_term("(herbrand_of_prop : ((((Num, Num)) -> Bool, ((Num, Num)) -> Bool), (Form) -> Bool) -> ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool))((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)) == (herbase(FST(L)), Fn, (p : Num) => (l : List[Term]) => d(Atom(p, l)))")))
}

///|
/// PROP_OF_HERBRAND_OF_PROP
fn step_8() -> Unit raise {
  let t39 = @simp.asm_rewrite_tac(@list.List([]))
  let t38 = @tactics.match_mp_tac(@lists.thm("MAP_EQ_DEGEN"))
  let t37 = @tactics.repeat_tac(@tactics.strip_tac)
  let t36 = @simp.rewrite_tac(@list.List([@fol.thm("termval"), @fol.thm("Fun_DEF")]))
  let t35 = @tactics.match_mp_tac(@fol.thm("term_INDUCT"))
  let t33 = @term_syntax.parse_term("(t : Term)")
  let t34 = @tactics.spec_tac(@term_syntax.parse_term("(h : Term)"), t33)
  let t32 = @simp.asm_rewrite_tac(@list.List([@lists.thm("ALL")]))
  let t30 = @term_syntax.parse_term("(l : List[Term])")
  let t31 = @tactics.spec_tac(@term_syntax.parse_term("(l : List[Term])"), t30)
  let t29 = @tactics.match_mp_tac(@lists.thm("MAP_EQ_DEGEN"))
  let t28 = @tactics.repeat_tac(@tactics.ap_term_tac)
  let t27 = @tactics.repeat_tac(@tactics.gen_tac)
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@logic_canon.thm("prop_of_model"), thm_store.get("herbrand_of_prop"), @fol.thm("holds"), @fol.thm("Pred_DEF")])), t27), t28), t29), t31), @lists.list_induct_tac), t32), t34), t35), t36), t37), @tactics.ap_term_tac), t38), t39)
  thm_store.set("PROP_OF_HERBRAND_OF_PROP", @tactics.prove(@term_syntax.parse_term("∀ p : Num, ∀ l : List[Term], prop_of_model(herbrand_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, Atom(p, l)) == d(Atom(p, l))"), t40))
}

///|
/// HOLDS_HERBRAND_OF_PROP
fn step_9() -> Unit raise {
  let t52 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.ante_res_then(fn(x49 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s50 = @tactics.subst1_tac(x49)
    fn(x51 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s50(x51)
    }
  })))
  let t48 = @tactics.repeat_tac(@tactics.gen_tac)
  let t47 = @simp.rewrite_tac(@list.List([@fol_prop.thm("pholds"), @prenex.thm("qfree"), thm_store.get("PROP_OF_HERBRAND_OF_PROP")]))
  let t46 = @tactics.match_mp_tac(@fol.thm("form_INDUCTION"))
  let t44 = @term_syntax.parse_term("(p : Form)")
  let t45 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t44)
  let t53 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_then(fn(x41 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x41
    let t43 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@logic_canon.thm("PHOLDS_PROP_OF_MODEL"))(th))]))
    @tactics.then_tac(@tactics.mp_tac(th), t43)
  })), t45), t46), t47), t48), @tactics.strip_tac), t52), @tactics.refl_tac)
  thm_store.set("HOLDS_HERBRAND_OF_PROP", @tactics.prove(@term_syntax.parse_term("∀ p : Form, qfree(p) → holds(herbrand_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, p) == pholds(d, p)"), t53))
}

///|
/// HOLDS_HERBRAND_OF_PROP_GENERAL
fn step_10() -> Unit raise {
  let t71 = @simp.simp_tac(@list.List([@equal.gsym(@fol.thm("TERMSUBST_TERMVAL")), @fol.thm("Fun_DEF")]))
  let t70 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM")]))
  let t69 = @simp.rewrite_tac(@list.List([@fol.thm("Pred_DEF")]))
  let t68 = @simp.rewrite_tac(@list.List([@logic_canon.thm("prop_of_model"), thm_store.get("herbrand_of_prop"), @fol.thm("holds")]))
  let t67 = @tactics.repeat_tac(@tactics.gen_tac)
  let t65 = @tactics.disch_then(@tactics.conjuncts_then(@tactics.ante_res_then(fn(x62 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s63 = @tactics.subst1_tac(x62)
    fn(x64 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s63(x64)
    }
  })))
  let t66 = @list.List([@tactics.all_tac, @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), @tactics.strip_tac), t65), @tactics.refl_tac)])
  let t61 = @tactics.repeat_tac(@tactics.gen_tac)
  let t60 = @simp.rewrite_tac(@list.List([@fol.thm("formsubst"), @fol_prop.thm("pholds"), @prenex.thm("qfree"), thm_store.get("PROP_OF_HERBRAND_OF_PROP")]))
  let t59 = @tactics.match_mp_tac(@fol.thm("form_INDUCTION"))
  let t57 = @term_syntax.parse_term("(p : Form)")
  let t58 = @tactics.spec_tac(@term_syntax.parse_term("(p : Form)"), t57)
  let t72 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_then(fn(x54 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    let th = x54
    let t56 = @simp.rewrite_tac(@list.List([@equal.gsym(@drule.match_mp(@logic_canon.thm("PHOLDS_PROP_OF_MODEL"))(th))]))
    @tactics.then_tac(@tactics.mp_tac(th), t56)
  }), t58), t59), t60), t61), @tactics.strip_tac), t66), t67), t68), t69), @tactics.ap_term_tac), @tactics.ap_term_tac), @tactics.ap_thm_tac), @tactics.ap_term_tac), t70), t71)
  thm_store.set("HOLDS_HERBRAND_OF_PROP_GENERAL", @tactics.prove(@term_syntax.parse_term("qfree((p : Form)) → holds(herbrand_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), (v : (Num) -> Term), p) == pholds(d, formsubst(v, p))"), t72))
}

///|
/// HERBRAND_HERBRAND_OF_PROP
fn step_11() -> Unit raise {
  let t73 = @simp.rewrite_tac(@list.List([thm_store.get("herbrand"), thm_store.get("herbrand_of_prop"), @fol.thm("Dom_DEF"), @fol.thm("Fun_DEF"), @class.thm("FUN_EQ_THM")]))
  thm_store.set("HERBRAND_HERBRAND_OF_PROP", @tactics.prove(@term_syntax.parse_term("∀ d : (Form) -> Bool, herbrand((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), herbrand_of_prop(L, d))"), t73))
}

///|
/// INTERPRETATION_HERBRAND_OF_PROP
fn step_12() -> Unit raise {
  let t74 = @meson.meson_tac(@list.List([thm_store.get("herbase_RULES"), @sets.thm("IN")]))
  let t75 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@pair.thm("FORALL_PAIR_THM"), @fol.thm("interpretation"), thm_store.get("herbrand_of_prop"), @fol.thm("Fun_DEF"), @fol.thm("Dom_DEF"), @sets.thm("IN"), @class.thm("ETA_AX")])), t74)
  thm_store.set("INTERPRETATION_HERBRAND_OF_PROP", @tactics.prove(@term_syntax.parse_term("∀ L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool), ∀ d : (Form) -> Bool, interpretation(L, herbrand_of_prop(L, d))"), t75))
}

///|
/// PSATISFIES_HERBRAND_INSTANCES
fn step_13() -> Unit raise {
  let t109 = @simp.rewrite_tac(@list.List([thm_store.get("herbrand_of_prop"), @fol.thm("Fun_DEF")]))
  let t108 = @tactics.match_mp_tac(@fol.thm("TERMVAL_TRIV"))
  let t106 = @term_syntax.parse_term("(t : Term)")
  let t107 = @tactics.spec_tac(@term_syntax.parse_term("(v : (Num) -> Term)((x : Num))"), t106)
  let t105 = @simp.rewrite_tac(@list.List([@class.thm("FUN_EQ_THM"), @trivia.thm("o_THM")]))
  let t110 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.match_mp_tac(@theorems.thm("EQ_IMP")), @tactics.ap_thm_tac), @tactics.ap_term_tac), t105), @tactics.gen_tac), t107), t108), t109)
  let t104 = @meson.asm_meson_tac(@list.List([@sets.thm("INTER_EMPTY"), @prenex.thm("QFREE_BV_EMPTY")]))
  let t111 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("HOLDS_FORMSUBST")])), t104), t110])
  let t103 = @tactics.subgoal_then(@term_syntax.parse_term("holds(herbrand_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, formsubst((v : (Num) -> Term), (p : Form))) == holds(herbrand_of_prop(L, d), o(termval(herbrand_of_prop(L, d), V), v), p)"), fn(x100 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s101 = @tactics.subst1_tac(x100)
    fn(x102 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s101(x102)
    }
  })
  let t99 = @list.List([@meson.asm_meson_tac(@list.List([thm_store.get("HOLDS_HERBRAND_OF_PROP"), @prenex.thm("QFREE_FORMSUBST")])), @tactics.all_tac])
  let t98 = @tactics.subgoal_then(@term_syntax.parse_term("holds(herbrand_of_prop((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)), (d : (Form) -> Bool)), V, formsubst((v : (Num) -> Term), (p : Form)))"), fn(x95 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s96 = @tactics.mp_tac(x95)
    fn(x97 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s96(x97)
    }
  })
  let t94 = @simp.asm_rewrite_tac(@list.List([]))
  let t88 = @term_syntax.parse_term("(p : Form)")
  let t89 = @term_syntax.parse_term("(v : (Num) -> Term)")
  let t90 = @list.List([@term_syntax.parse_term("formsubst((v : (Num) -> Term), (p : Form))"), t89, t88])
  let t93 = @tactics.first_x_assum(fn(x92 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x85 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s86 = @tactics.mp_tac(x85)
      fn(x87 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s86(x87)
      }
    })(((x91 : @kernel.Thm) => @bool.specl(t90, x91))(x92))
  })
  let t84 = @simp.gen_rewrite_tac(fn(x83 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
    (fn(x77 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s78 = @equal.land_conv(x77)
      fn(x79 : @kernel.Term) -> @kernel.Thm raise {
        s78(x79)
      }
    })((fn(x80 : (@kernel.Term) -> @kernel.Thm raise) -> ((@kernel.Term) -> @kernel.Thm raise) {
      let s81 = @equal.top_depth_conv(x80)
      fn(x82 : @kernel.Term) -> @kernel.Thm raise {
        s81(x82)
      }
    })(x83))
  }, @list.List([thm_store.get("herbrand_of_prop"), @fol.thm("Dom_DEF"), @fol.thm("valuation")]))
  let t76 = @tactics.repeat_tac(@tactics.gen_tac)
  let t112 = @tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("satisfies"), @fol_prop.thm("psatisfies"), @sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM")])), @tactics.strip_tac), t76), t84), @tactics.strip_tac), t93), t94), @tactics.disch_tac), t98), t99), t103), t111)
  thm_store.set("PSATISFIES_HERBRAND_INSTANCES", @tactics.prove(@term_syntax.parse_term("(∀ p : Form, IN(p, (s : (Form) -> Bool)) → qfree(p)) && psatisfies((d : (Form) -> Bool), {formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), herbase(FST((L : (((Num, Num)) -> Bool, ((Num, Num)) -> Bool)))))) && IN(p, s)}) → satisfies(herbrand_of_prop(L, d), s)"), t112))
}

///|
/// SATISFIES_SUBSET
fn step_14() -> Unit raise {
  let t113 = @meson.meson_tac(@list.List([]))
  let t114 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@fol.thm("satisfies"), @sets.thm("SUBSET")])), t113)
  thm_store.set("SATISFIES_SUBSET", @tactics.prove(@term_syntax.parse_term("∀ M : ((_) -> Bool, (Num, List[_]) -> _, (Num, List[_]) -> Bool), ∀ s : (Form) -> Bool, ∀ t : (Form) -> Bool, SUBSET(s, t) && satisfies(M, t) → satisfies(M, s)"), t114))
}

///|
/// HERBASE_SUBSET_TERMS
fn step_15() -> Unit raise {
  let t117 = @simp.rewrite_tac(@list.List([@logic_canon.thm("terms_RULES")]))
  let t116 = @tactics.conv_tac(@equal.once_depth_conv(@class.eta_conv))
  let t115 = @tactics.match_mp_tac(thm_store.get("herbase_INDUCT"))
  let t118 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@sets.thm("IN")])), t115), t116), t117)
  thm_store.set("HERBASE_SUBSET_TERMS", @tactics.prove(@term_syntax.parse_term("∀ t : Term, IN(t, herbase((fns : ((Num, Num)) -> Bool))) → IN(t, terms(fns))"), t118))
}

///|
/// HERBRAND_THEOREM
fn step_16() -> Unit raise {
  let t147 = @simp.asm_simp_tac(@list.List([thm_store.get("PSATISFIES_HERBRAND_INSTANCES"), @fol.thm("language")]))
  let t146 = @meson.meson_tac(@list.List([thm_store.get("herbase_RULES"), @lists.thm("ALL"), @lists.thm("LENGTH")]))
  let t145 = @simp.rewrite_tac(@list.List([@sets.thm("IN")]))
  let t148 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("herbrand_of_prop"), @fol.thm("Dom_DEF"), @fol.thm("language"), @sets.thm("EXTENSION"), @sets.thm("NOT_IN_EMPTY")])), t145), t146)
  let t149 = @list.List([@simp.rewrite_tac(@list.List([thm_store.get("INTERPRETATION_HERBRAND_OF_PROP")])), t148, t147])
  let t144 = @tactics.repeat_tac(@tactics.conj_tac)
  let t150 = @tactics.thenl(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("herbrand_of_prop(language((s : (Form) -> Bool)), (d : (Form) -> Bool))")), t144), t149)
  let t141 = @meson.meson_tac(@list.List([thm_store.get("HERBASE_SUBSET_TERMS"), @sets.thm("SUBSET")]))
  let t140 = @simp.rewrite_tac(@list.List([@sets.thm("SUBSET"), @sets.thm("IN_ELIM_THM"), @fol.thm("language")]))
  let t139 = @tactics.match_mp_tac(@simp.rewrite_rule(@list.List([@theorems.thm("IMP_CONJ")]))(thm_store.get("SATISFIES_SUBSET")))
  let t138 = @simp.asm_rewrite_tac(@list.List([]))
  let t134 = @term_syntax.parse_term("(s : (Form) -> Bool)")
  let t137 = @tactics.disch_then(fn(x136 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x131 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s132 = @tactics.mp_tac(x131)
      fn(x133 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s132(x133)
      }
    })(((x135 : @kernel.Thm) => @bool.spec(t134, x135))(x136))
  })
  let t129 = @drule.match_mp(@logic_canon.thm("SATISFIES_INSTANCES"))
  let t142 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x130 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    (fn(x126 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
      let s127 = @tactics.mp_tac(x126)
      fn(x128 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
        s127(x128)
      }
    })(t129(x130))
  }), t137), t138), t139), t140), t141)
  let t143 = @list.List([@simp.asm_simp_tac(@list.List([@sets.thm("IN_ELIM_THM"), @theorems.thm("LEFT_IMP_EXISTS_THM"), @prenex.thm("QFREE_FORMSUBST")])), t142])
  let t125 = @simp.asm_rewrite_tac(@list.List([]))
  let t124 = @tactics.match_mp_tac(@logic_canon.thm("SATISFIES_PSATISFIES"))
  let t123 = @tactics.exists_tac(@term_syntax.parse_term("prop_of_model((M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool)), (v : (Num) -> Term))"))
  let t121 = @drule.match_mp(@logic_canon.thm("VALUATION_EXISTS"))
  let t119 = @term_syntax.parse_term("(v : (Num) -> Term)")
  let t151 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.first_assum(fn(x122 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) raise {
    ((x120 : @kernel.Thm) => @tactics.x_choose_tac(t119, x120))(t121(x122))
  }), t123), t124), t125), @tactics.conj_tac), t143), t150])
  let t152 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.disch_tac), @tactics.eq_tac), @tactics.strip_tac), t151)
  thm_store.set("HERBRAND_THEOREM", @tactics.prove(@term_syntax.parse_term("∀ s : (Form) -> Bool, (∀ p : Form, IN(p, s) → qfree(p)) → (∃ M : ((Term) -> Bool, (Num, List[Term]) -> Term, (Num, List[Term]) -> Bool), interpretation(language(s), M) && !(Dom(M) == {}) && satisfies(M, s)) == (∃ d : (Form) -> Bool, psatisfies(d, {formsubst((v : (Num) -> Term), (p : Form)) | (∀ x : Num, IN(v(x), herbase(functions(s)))) && IN(p, s)}))"), t152))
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
}
