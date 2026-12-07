// Translated from upstream Formal_ineqs/arith/float_theory.hl; edit this file directly.

///|
let thm_store : @theory.Store = @theory.store("Formal_ineqs/arith/float_theory")

///|
/// Look up a proved theorem in this theory by name.
pub fn thm(name : String) -> @kernel.Thm {
  thm_store.get(name)
}

///|
/// min_exp
fn step_1() -> Unit {
  min_exp_c.set(@arith_options.min_exp().val)
}

///|
let min_exp_c : @lib.Cell[Int64] = @lib.Cell::new("min_exp")

///|
/// `Float_theory.min_exp`
pub fn min_exp() -> Int64 {
  min_exp_c.get()
}

///|
/// min_exp_num_const
fn step_2() -> Unit raise {
  min_exp_num_const_c.set(@kernel.rand(@arith_nat.mk_small_numeral_array(min_exp())))
}

///|
let min_exp_num_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("min_exp_num_const")

///|
/// `Float_theory.min_exp_num_const`
pub fn min_exp_num_const() -> @kernel.Term {
  min_exp_num_const_c.get()
}

///|
/// min_exp_const
fn step_3() -> Unit raise {
  min_exp_const_c.set(@nums.mk_small_numeral(min_exp()))
}

///|
let min_exp_const_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("min_exp_const")

///|
/// `Float_theory.min_exp_const`
pub fn min_exp_const() -> @kernel.Term {
  min_exp_const_c.get()
}

///|
/// min_exp_def
fn step_4() -> Unit raise {
  thm_store.set("min_exp_def", @pair.new_definition(@basics.mk_eq(@term_syntax.parse_term("(min_exp : Num)"), min_exp_const())))
}

///|
/// float_tm
fn step_5() -> Unit raise {
  float_tm_c.set(@term_syntax.parse_term("(float_num : (Bool, Num, Num) -> Real)((s : Bool), (n : Num), (e : Num)) == (if s { -real_of_num(1) } else { real_of_num(1) }) * (real_of_num(num_exp(n, e)) / real_of_num(num_exp(1, min_exp)))"))
}

///|
let float_tm_c : @lib.Cell[@kernel.Term] = @lib.Cell::new("float_tm")

///|
/// `Float_theory.float_tm`
pub fn float_tm() -> @kernel.Term {
  float_tm_c.get()
}

///|
/// float
fn step_6() -> Unit raise {
  thm_store.set("float", @pair.new_definition(float_tm()))
}

///|
/// arith_base_def
fn step_7() -> Unit raise {
  let t1 = @nums.mk_small_numeral(@arith_num.arith_base())
  thm_store.set("arith_base_def", @pair.new_definition(@basics.mk_eq(@term_syntax.parse_term("(arith_base : Num)"), t1)))
}

///|
/// arith_base_neq0
fn step_8() -> Unit raise {
  let t2 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("arith_base_def")])), @int.arith_tac)
  thm_store.set("arith_base_neq0", @tactics.prove(@term_syntax.parse_term("!(arith_base == 0)"), t2))
}

///|
/// float_alt
fn step_9() -> Unit raise {
  let t7 = @simp.simp_tac(@list.List([thm_store.get("arith_base_neq0"), @realax.thm("REAL_OF_NUM_EQ"), @real.thm("REAL_DIV_POW2")]))
  let t6 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("real_of_num((n : Num)) * (b : Real) / (c : Real) == real_of_num(n) * (b / c)"))]))
  let t4 = @equal.gsym(@calc_int.thm("REAL_OF_NUM_POW"))
  let t5 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), t4, @realax.thm("REAL_MUL_LID")]))
  let t3 = @simp.rewrite_tac(@list.List([thm_store.get("float"), @num_exp_theory.thm("num_exp"), @equal.gsym(thm_store.get("arith_base_def"))]))
  let t8 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t3), t5), t6), t7)
  thm_store.set("float_alt", @tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, float_num(s, n, e) == (if s { -real_of_num(1) } else { real_of_num(1) }) * (real_of_num(n) * (if min_exp <= e { pow(real_of_num(arith_base), e - min_exp) } else { inv(pow(real_of_num(arith_base), min_exp - e)) }))"), t8))
}

///|
/// FLOAT_OF_NUM
fn step_10() -> Unit raise {
  let t20 = @simp.asm_simp_tac(@list.List([@equal.gsym(@realax.thm("REAL_MUL_ASSOC")), @real.thm("REAL_MUL_RINV"), @realarith.thm("REAL_MUL_RID")]))
  let t19 = @list.List([@tactics.then_tac(@simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @arith.thm("EXP_EQ_0")])), @int.arith_tac), @tactics.all_tac])
  let t13 = @term_syntax.parse_term("real_of_num(0)")
  let t11 = @term_syntax.parse_term("min_exp")
  let t12 = @basics.mk_binop(@term_syntax.parse_term("EXP"), @num_exp_theory.base_const(), t11)
  let t14 = @basics.mk_eq(@kernel.mk_comb(@term_syntax.parse_term("real_of_num"), t12), t13)
  let t18 = @tactics.subgoal_then(@kernel.mk_comb(@term_syntax.parse_term("op_tilde"), t14), fn(x15 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s16 = @tactics.assume_tac(x15)
    fn(x17 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s16(x17)
    }
  })
  let t10 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_OF_NUM_MUL")), @realax.thm("REAL_MUL_LID"), @realax.thm("real_div")]))
  let t21 = @tactics.then_tac(@tactics.thenl(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("float"), @num_exp_theory.thm("num_exp"), @realax.thm("REAL_MUL_LID")])), t10), t18), t19), t20)
  let t22 = (@term_syntax.parse_term("real_of_num((n : Num)) == float_num(false, n, min_exp)"), t21)
  thm_store.set("FLOAT_OF_NUM", @bool.gen_all((fn(x9 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x9.0, x9.1)
  })(t22)))
}

///|
/// FLOAT_NEG
fn step_11() -> Unit raise {
  let t23 = @tactics.then_tac(@simp.rewrite_tac(@list.List([thm_store.get("float")])), @calc_rat.real_arith_tac)
  thm_store.set("FLOAT_NEG", @tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, -float_num(s, n, e) == float_num(!s, n, e)"), t23))
}

///|
/// FLOAT_NEG_F
fn step_12() -> Unit raise {
  let t26 = @term_syntax.parse_term("true")
  let t24 = @simp.rewrite_rule(@list.List([]))
  thm_store.set("FLOAT_NEG_F", (fn(x25 : @kernel.Thm) -> @kernel.Thm raise {
    @equal.gsym(t24(x25))
  })(((x27 : @kernel.Thm) => @bool.spec(t26, x27))(thm_store.get("FLOAT_NEG"))))
}

///|
/// FLOAT_NEG_T
fn step_13() -> Unit raise {
  let t30 = @term_syntax.parse_term("false")
  let t28 = @simp.rewrite_rule(@list.List([]))
  thm_store.set("FLOAT_NEG_T", (fn(x29 : @kernel.Thm) -> @kernel.Thm raise {
    @equal.gsym(t28(x29))
  })(((x31 : @kernel.Thm) => @bool.spec(t30, x31))(thm_store.get("FLOAT_NEG"))))
}

///|
/// FLOAT_F_POS
fn step_14() -> Unit raise {
  let t34 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_LE_INV_EQ")]))
  let t33 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t32 = @simp.rewrite_tac(@list.List([thm_store.get("float"), @realax.thm("REAL_MUL_LID"), @realax.thm("real_div")]))
  let t35 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t32), t33), t34)
  thm_store.set("FLOAT_F_POS", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e : Num, real_of_num(0) <= float_num(false, n, e)"), t35))
}

///|
/// FLOAT_T_NEG
fn step_15() -> Unit raise {
  let t39 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_POS"), @real.thm("REAL_LE_INV_EQ")]))
  let t38 = @tactics.match_mp_tac(@realax.thm("REAL_LE_MUL"))
  let t37 = @simp.rewrite_tac(@list.List([@calc_rat.real_arith(@term_syntax.parse_term("(-real_of_num(1) * ((a : Real) * (b : Real)) <= real_of_num(0)) == (real_of_num(0) <= a * b)"))]))
  let t36 = @simp.rewrite_tac(@list.List([thm_store.get("float"), @realax.thm("real_div")]))
  let t40 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t36), t37), t38), t39)
  thm_store.set("FLOAT_T_NEG", @tactics.prove(@term_syntax.parse_term("∀ n : Num, ∀ e : Num, float_num(true, n, e) <= real_of_num(0)"), t40))
}

///|
/// FLOAT_EQ_0
fn step_16() -> Unit raise {
  let t49 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @num_exp_theory.thm("NUM_EXP_EQ_0")]))
  let t50 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @tactics.disj2_tac), @tactics.disj1_tac), t49)
  let t46 = @tactics.then_tac(@simp.rewrite_tac(@list.List([@real.thm("REAL_INV_EQ_0"), @realax.thm("REAL_OF_NUM_EQ"), @num_exp_theory.thm("NUM_EXP_EQ_0")])), @int.arith_tac)
  let t47 = @simp.rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_EQ"), @num_exp_theory.thm("NUM_EXP_EQ_0")]))
  let t48 = @list.List([@tactics.then_tac(@class.cond_cases_tac, @calc_rat.real_arith_tac), t47, t46])
  let t51 = @list.List([@tactics.thenl(@tactics.then_tac(@tactics.strip_tac, @tactics.pop_assum(fn(x43 : @kernel.Thm) -> (((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise) {
    let s44 = @tactics.mp_tac(x43)
    fn(x45 : (@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise {
      s44(x45)
    }
  })), t48), t50])
  let t42 = @simp.rewrite_tac(@list.List([@realarith.thm("REAL_ENTIRE")]))
  let t41 = @simp.rewrite_tac(@list.List([thm_store.get("float"), @realax.thm("real_div")]))
  let t52 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.repeat_tac(@tactics.gen_tac), t41), t42), @tactics.eq_tac), t51)
  thm_store.set("FLOAT_EQ_0", @tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ n : Num, ∀ e : Num, (float_num(s, n, e) == real_of_num(0)) == (n == 0)"), t52))
}

///|
/// FLOAT_F_bound
fn step_17() -> Unit raise {
  let t55 = @simp.asm_rewrite_tac(@list.List([@realax.thm("REAL_OF_NUM_LE"), @real.thm("REAL_LE_INV_EQ"), @realarith.thm("REAL_POS")]))
  let t54 = @tactics.match_mp_tac(@real.thm("REAL_LE_RMUL"))
  let t56 = @tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.disch_tac, @simp.rewrite_tac(@list.List([thm_store.get("float"), @realax.thm("REAL_MUL_LID"), @realax.thm("real_div")]))), t54), t55)
  let t57 = (@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → float_num(false, n1, e1) <= float_num(false, n2, e2)"), t56)
  thm_store.set("FLOAT_F_bound", @bool.gen_all((fn(x53 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x53.0, x53.1)
  })(t57)))
}

///|
/// FLOAT_T_bound
fn step_18() -> Unit raise {
  let t59 = @simp.rewrite_tac(@list.List([thm_store.get("FLOAT_NEG_T"), @calc_int.thm("REAL_LE_NEG2"), thm_store.get("FLOAT_F_bound")]))
  let t60 = (@term_syntax.parse_term("num_exp((n1 : Num), (e1 : Num)) <= num_exp((n2 : Num), (e2 : Num)) → float_num(true, n2, e2) <= float_num(true, n1, e1)"), t59)
  thm_store.set("FLOAT_T_bound", @bool.gen_all((fn(x58 : (@kernel.Term, ((@list.List[(String, @kernel.Thm)], @kernel.Term)) -> ((@list.List[@kernel.Term], (@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)])), @list.List[(@list.List[(String, @kernel.Thm)], @kernel.Term)], ((@list.List[(Int64, @kernel.Term)], @list.List[(@kernel.Term, @kernel.Term)], @list.List[(@kernel.HolType, @kernel.HolType)]), @list.List[@kernel.Thm]) -> @kernel.Thm raise) raise)) -> @kernel.Thm raise {
    @tactics.prove(x58.0, x58.1)
  })(t60)))
}

///|
/// FLOAT_INTERVAL_FT_IMP_0
fn step_19() -> Unit raise {
  let t64 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FLOAT_F_POS")]))
  let t65 = @tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("float_num(false, (n1 : Num), (e1 : Num))")), t64)
  let t63 = @simp.asm_rewrite_tac(@list.List([thm_store.get("FLOAT_T_NEG")]))
  let t66 = @list.List([@tactics.then_tac(@tactics.exists_tac(@term_syntax.parse_term("float_num(true, (n2 : Num), (e2 : Num))")), t63), t65])
  let t62 = @tactics.match_mp_tac(@realax.thm("REAL_LE_TRANS"))
  let t61 = @simp.rewrite_tac(@list.List([@equal.gsym(@realax.thm("REAL_LE_ANTISYM"))]))
  let t67 = @tactics.thenl(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@tactics.then_tac(@simp.rewrite_tac(@list.List([@interval_arith.thm("interval_arith")])), @tactics.strip_tac), t61), @tactics.conj_tac), t62), t66)
  thm_store.set("FLOAT_INTERVAL_FT_IMP_0", @tactics.prove(@term_syntax.parse_term("interval_arith((x : Real), (float_num(false, (n1 : Num), (e1 : Num)), float_num(true, (n2 : Num), (e2 : Num)))) → x == real_of_num(0)"), t67))
}

///|
/// FLOAT_0
fn step_20() -> Unit raise {
  let t68 = @simp.rewrite_tac(@list.List([thm_store.get("FLOAT_EQ_0")]))
  thm_store.set("FLOAT_0", @tactics.prove(@term_syntax.parse_term("∀ s : Bool, ∀ e : Num, float_num(s, 0, e) == real_of_num(0)"), t68))
}

///|
/// FLOAT_ABS
fn step_21() -> Unit raise {
  let t69 = @simp.rewrite_tac(@list.List([thm_store.get("FLOAT_NEG_T"), @calc_int.thm("REAL_ABS_NEG"), @real.thm("REAL_ABS_REFL"), thm_store.get("FLOAT_F_POS")]))
  let t70 = @tactics.then_tac(@class.bool_cases_tac(@term_syntax.parse_term("(s : Bool)")), t69)
  thm_store.set("FLOAT_ABS", @tactics.prove(@term_syntax.parse_term("abs(float_num((s : Bool), (n : Num), (e : Num))) == float_num(false, n, e)"), t70))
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
}
