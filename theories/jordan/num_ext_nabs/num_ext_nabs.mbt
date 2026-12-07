// Translated from upstream Jordan/num_ext_nabs.ml; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Jordan/num_ext_nabs")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// Jordan/num_ext_nabs.ml:1
fn step_1() -> Unit raise {
  @parse_ext_override_interface.unambiguous_interface(())
}

///|
/// INT_NUM
fn step_2() -> Unit raise {
  let t2 = @meson.meson_tac(@list.List([]))
  let t1 = @tactics.exists_tac(@term_syntax.parse_term("(u : Num)"))
  let t3 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("is_int")])), @tactics.gen_tac), t1), t2)
  thm_store.set("INT_NUM", @tactics_refine.prove(@term_syntax.parse_term("∀ u : Num, integer(real_of_num(u))"), t3))
}

///|
/// INT_NUM_REAL
fn step_3() -> Unit raise {
  let t4 = @meson.meson_tac(@list.List([thm_store.get("INT_NUM"), @int.thm("int_rep")]))
  let t5 = @tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("int_of_num")])), @tactics.gen_tac), t4)
  thm_store.set("INT_NUM_REAL", @tactics_refine.prove(@term_syntax.parse_term("∀ u : Num, real_of_int(int_of_num(u)) == real_of_num(u)"), t5))
}

///|
/// INT_IS_INT
fn step_4() -> Unit raise {
  let t6 = @simp.rewrite_tac(@list.List([@int.thm("int_rep"), @int.thm("int_abstr")]))
  thm_store.set("INT_IS_INT", @tactics_refine.prove(@term_syntax.parse_term("∀ a : Int, integer(real_of_int(a))"), t6))
}

///|
/// INT_OF_NUM_DEST
fn step_5() -> Unit raise {
  let t11 = @simp.simp_tac(@list.List([@int.thm("int_rep")]))
  let t9 = @tactics.assume_tac(@bool.spec(@term_syntax.parse_term("(n : Num)"), thm_store.get("INT_NUM")))
  let t8 = @simp.rewrite_tac(@list.List([@int.thm("int_of_num")]))
  let t7 = @tactics.repeat_tac(@tactics.gen_tac)
  let t12 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("int_eq")])), t7), t8), t9), (x10 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @tactics_ext.undisch_el_tac(0L, x10)), t11)
  thm_store.set("INT_OF_NUM_DEST", @tactics_refine.prove(@term_syntax.parse_term("∀ a : Int, ∀ n : Num, (real_of_int(a) == real_of_num(n)) == (a == int_of_num(n))"), t12))
}

///|
/// INT_REP
fn step_6() -> Unit raise {
  let t20 = @equal.gsym(thm_store.get("INT_OF_NUM_DEST"))
  let t21 = @equal.gsym(@int.thm("int_neg_th"))
  let t22 = @equal.gsym(@int.thm("INT_NEG_EQ"))
  let t23 = @simp.rewrite_tac(@list.List([@equal.gsym(@analysis.thm("REAL_NEG_EQ")), t22, t21, t20]))
  let t18 = @simp.rewrite_tac(@list.List([@int.thm("INT_SUB_LZERO")]))
  let t17 = @tactics.exists_tac(@term_syntax.parse_term("(n : Num)"))
  let t24 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("0")), t17), t18), (x19 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @tactics_ext.undisch_el_tac(0L, x19)), t23)
  let t16 = @simp.asm_rewrite_tac(@list.List([@int.thm("INT_SUB_RZERO"), @equal.gsym(thm_store.get("INT_OF_NUM_DEST"))]))
  let t15 = @tactics.exists_tac(@term_syntax.parse_term("0"))
  let t25 = @list.List([@tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t15), t16), t24])
  let t14 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t13 = @bool.spec(@term_syntax.parse_term("(a : Int)"), thm_store.get("INT_IS_INT"))
  let tt = @simp.rewrite_rule(@list.List([@int.thm("is_int")]))(t13)
  let t26 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.choose_tac(tt)), t14), t25)
  thm_store.set("INT_REP", @tactics_refine.prove(@term_syntax.parse_term("∀ a : Int, ∃ n : Num, ∃ m : Num, a == int_of_num(n) - int_of_num(m)"), t26))
}

///|
/// INT_REP2
fn step_7() -> Unit raise {
  let t36 = @equal.gsym(thm_store.get("INT_OF_NUM_DEST"))
  let t37 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(@int.thm("INT_NEG_EQ")), t36]))
  let t32 = @equal.gsym(@int.thm("int_neg_th"))
  let t30 = @equal.gsym(@analysis.thm("REAL_NEG_EQ"))
  let t35 = @tactics_ext.h_rewrite_rule(@list.List([(x31 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @tactics_ext.thm(t30, x31), (x33 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @tactics_ext.thm(t32, x33)]), (x34 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) => @tactics_ext.hyp_int(0L, x34))
  let t38 = @tactics.then_tac(@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t35), t37)
  let t29 = @simp.asm_rewrite_tac(@list.List([@equal.gsym(thm_store.get("INT_OF_NUM_DEST"))]))
  let t39 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("(n : Num)")), t29), t38])
  let t28 = @tactics.pop_assum(@tactics.disj_cases_tac)
  let t27 = @bool.spec(@term_syntax.parse_term("(a : Int)"), thm_store.get("INT_IS_INT"))
  let tt = @simp.rewrite_rule(@list.List([@int.thm("is_int")]))(t27)
  let t40 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @tactics.choose_tac(tt)), t28), t39)
  thm_store.set("INT_REP2", @tactics_refine.prove(@term_syntax.parse_term("∀ a : Int, ∃ n : Num, a == int_of_num(n) || a == -int_of_num(n)"), t40))
}

///|
/// nabs
fn step_8() -> Unit raise {
  thm_store.set("nabs", @pair.new_definition(@term_syntax.parse_term("(nabs : (Int) -> Num)((n : Int)) == select((u : Num) => n == int_of_num(u) || n == -int_of_num(u))")))
}

///|
/// NABS_POS
fn step_9() -> Unit raise {
  let t50 = @meson.meson_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))
  let t49 = @simp.rewrite_tac(@list.List([thm_store.get("INT_NUM_REAL")]))
  let t47 = @meson.meson_tac(@list.List([@arith.thm("ADD_EQ_0")]))
  let t46 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t45 = @simp.rewrite_tac(@list.List([@tactics_refine.prove(@term_syntax.parse_term("∀ u : Num, ∀ y : Num, (real_of_num(u) == -real_of_num(y)) == (real_of_num(u) + real_of_num(y) == real_of_num(0))"), @calc_rat.real_arith_tac)]))
  let branch2 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("int_eq"), @int.thm("int_neg_th"), thm_store.get("INT_NUM_REAL")])), t45), t46), t47)
  let t48 = @list.List([@simp.rewrite_tac(@list.List([@int.thm("int_eq"), thm_store.get("INT_NUM_REAL")])), branch2])
  let t43 = @meson.meson_tac(@list.List([]))
  let t44 = @list.List([@tactics_ext.taut_tac(@term_syntax.parse_term("((A : Bool) → (C : Bool)) && ((B : Bool) → C) → A || B → C")), t43])
  let t42 = @tactics.then_tac(@tactics.gen_tac, @tactics.beta_tac)
  let t41 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t51 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("nabs")]))), t41), t42), @tactics.eq_tac), t44), @tactics.conj_tac), t48), t49), t50)
  thm_store.set("NABS_POS", @tactics_refine.prove(@term_syntax.parse_term("∀ u : Num, nabs(int_of_num(u)) == u"), t51))
}

///|
/// NABS_NEG
fn step_10() -> Unit raise {
  let t61 = @meson.meson_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ")]))
  let t60 = @simp.rewrite_tac(@list.List([thm_store.get("INT_NUM_REAL"), @int.thm("int_neg_th"), @analysis.thm("REAL_NEG_EQ"), @analysis.thm("REAL_NEG_NEG")]))
  let t58 = @meson.meson_tac(@list.List([@arith.thm("ADD_EQ_0")]))
  let t57 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_ADD"), @realax.thm("REAL_OF_NUM_EQ")]))
  let t56 = @simp.rewrite_tac(@list.List([@tactics_refine.prove(@term_syntax.parse_term("∀ u : Num, ∀ y : Num, (-real_of_num(u) == real_of_num(y)) == (real_of_num(u) + real_of_num(y) == real_of_num(0))"), @calc_rat.real_arith_tac)]))
  let branch1 : ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@int.thm("int_eq"), @int.thm("int_neg_th"), thm_store.get("INT_NUM_REAL")])), t56), t57), t58)
  let t59 = @list.List([branch1, @simp.rewrite_tac(@list.List([@int.thm("int_eq"), thm_store.get("INT_NUM_REAL")]))])
  let t54 = @meson.meson_tac(@list.List([]))
  let t55 = @list.List([@tactics_ext.taut_tac(@term_syntax.parse_term("((A : Bool) → (C : Bool)) && ((B : Bool) → C) → A || B → C")), t54])
  let t53 = @tactics.then_tac(@tactics.gen_tac, @tactics.beta_tac)
  let t52 = @tactics.match_mp_tac(@class.thm("SELECT_UNIQUE"))
  let t62 = @tactics.then_tac(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.gen_tac, @simp.rewrite_tac(@list.List([thm_store.get("nabs")]))), t52), t53), @tactics.eq_tac), t55), @tactics.conj_tac), t59), t60), t61)
  thm_store.set("NABS_NEG", @tactics_refine.prove(@term_syntax.parse_term("∀ n : Num, nabs(-int_of_num(n)) == n"), t62))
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
}
